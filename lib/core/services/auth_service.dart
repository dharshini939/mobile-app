import 'dart:convert';
import 'dart:math';

import '../../data/models/user_profile.dart';
import 'app_database.dart';

/// Authenticated user session metadata with expiry tracking.
class AuthSession {
  const AuthSession({
    required this.profile,
    required this.token,
    required this.expiresAt,
    required this.rememberMe,
  });

  final UserProfile profile;
  final String token;
  final DateTime expiresAt;
  final bool rememberMe;

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}

/// Outcome returned by [AuthService.login].
class AuthResult {
  const AuthResult({
    required this.success,
    this.session,
    this.errorMessage,
    this.lockedOut = false,
  });

  final bool success;
  final AuthSession? session;
  final String? errorMessage;
  final bool lockedOut;
}

class _StoredCredential {
  const _StoredCredential({
    required this.profile,
    required this.saltHex,
    required this.hashHex,
  });

  final UserProfile profile;
  final String saltHex;
  final String hashHex;
}

/// Authentication service backed by [AppDatabase] using random salts,
/// iterated SHA-256 key derivation, constant-time verification, and lockout.
class AuthService {
  AuthService({AppDatabase? database, DateTime Function()? clock})
      : _database = database ?? AppDatabase(),
        _clock = clock ?? DateTime.now {
    if (_database.findAccount(demoEmail) == null) {
      _seedDemoAccount();
    }
  }

  static const int maxFailedAttempts = 5;
  static const Duration lockoutDuration = Duration(seconds: 60);
  static const int _iterations = 1000;

  static const String demoEmail = 'aarav.collector@weavora.app';
  static const String demoPasscode = 'Weavora2026';

  final AppDatabase _database;
  final DateTime Function() _clock;
  final Random _secureRandom = Random.secure();

  int _failedAttempts = 0;
  DateTime? _lockedUntil;
  AuthSession? _currentSession;

  AuthSession? get currentSession {
    final session = _currentSession;
    if (session == null) return null;
    if (_clock().isAfter(session.expiresAt)) {
      _currentSession = null;
      return null;
    }
    return session;
  }

  bool get isSessionActive => currentSession != null;

  Duration get remainingSessionTime {
    final session = currentSession;
    if (session == null) return Duration.zero;
    final diff = session.expiresAt.difference(_clock());
    return diff.isNegative ? Duration.zero : diff;
  }

  int get failedAttempts => _failedAttempts;

  bool get isLockedOut {
    final until = _lockedUntil;
    if (until == null) return false;
    if (_clock().isAfter(until)) {
      _lockedUntil = null;
      _failedAttempts = 0;
      return false;
    }
    return true;
  }

  int get remainingLockSeconds {
    if (!isLockedOut) return 0;
    return _lockedUntil!.difference(_clock()).inSeconds.clamp(1, 60);
  }

  void _seedDemoAccount() {
    registerUser(
      profile: UserProfile(
        fullName: 'Aarav Mehta',
        email: demoEmail,
        phone: '9876543210',
        role: 'Collector',
        preferredCraft: 'Handloom Sarees',
        registeredAt: _clock(),
      ),
      password: demoPasscode,
      autoSignIn: false,
    );
  }

  /// Registers or updates an account with a freshly generated 16-byte salt.
  AuthSession registerUser({
    required UserProfile profile,
    required String password,
    bool autoSignIn = true,
  }) {
    final normalizedEmail = profile.email.trim().toLowerCase();
    final saltBytes = List<int>.generate(16, (_) => _secureRandom.nextInt(256));
    final saltHex = _toHex(saltBytes);
    final hashHex = _deriveKey(password, saltBytes);

    _database.upsertAccount(
      StoredAccountRecord(
        profile: profile,
        saltHex: saltHex,
        hashHex: hashHex,
      ),
    );

    final session = _issueSession(profile, rememberMe: false);
    if (autoSignIn) {
      _currentSession = session;
      _failedAttempts = 0;
      _lockedUntil = null;
    }
    return session;
  }

  /// Authenticates [email] and [password] using constant-time verification.
  AuthResult login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) {
    if (isLockedOut) {
      return AuthResult(
        success: false,
        lockedOut: true,
        errorMessage:
            'Too many failed attempts. Try again in ${remainingLockSeconds}s.',
      );
    }

    final normalizedEmail = email.trim().toLowerCase();
    final stored = _database.findAccount(normalizedEmail);

    var verified = false;
    if (stored != null) {
      final candidateHash = _deriveKey(password, _fromHex(stored.saltHex));
      verified = _constantTimeEquals(candidateHash, stored.hashHex);
    } else {
      // Perform equivalent derivation work to reduce timing variance.
      _deriveKey(password, List<int>.filled(16, 0));
    }

    if (!verified || stored == null) {
      _failedAttempts++;
      if (_failedAttempts >= maxFailedAttempts) {
        _lockedUntil = _clock().add(lockoutDuration);
        return AuthResult(
          success: false,
          lockedOut: true,
          errorMessage:
              'Account temporarily locked for 60s after $maxFailedAttempts failed attempts.',
        );
      }
      final remaining = maxFailedAttempts - _failedAttempts;
      return AuthResult(
        success: false,
        errorMessage:
            'Invalid email or password ($remaining attempts remaining).',
      );
    }

    _failedAttempts = 0;
    _lockedUntil = null;
    final session = _issueSession(stored.profile, rememberMe: rememberMe);
    _currentSession = session;
    return AuthResult(success: true, session: session);
  }

  /// Updates the active user's profile details while preserving credentials.
  AuthSession? updateProfile(UserProfile updatedProfile) {
    final session = currentSession;
    if (session == null) return null;

    final oldKey = session.profile.email.trim().toLowerCase();
    final existing = _database.findAccount(oldKey);
    if (existing != null) {
      if (oldKey != updatedProfile.email.trim().toLowerCase()) {
        _database.removeAccount(oldKey);
      }
      _database.upsertAccount(
        StoredAccountRecord(
          profile: updatedProfile,
          saltHex: existing.saltHex,
          hashHex: existing.hashHex,
        ),
      );
    }

    final updatedSession = AuthSession(
      profile: updatedProfile,
      token: session.token,
      expiresAt: session.expiresAt,
      rememberMe: session.rememberMe,
    );
    _currentSession = updatedSession;
    return updatedSession;
  }

  /// Extends the active session's expiration window.
  AuthSession? refreshSession() {
    final session = currentSession;
    if (session == null) return null;
    final refreshed = _issueSession(
      session.profile,
      rememberMe: session.rememberMe,
    );
    _currentSession = refreshed;
    return refreshed;
  }

  void logout() {
    _currentSession = null;
  }

  AuthSession _issueSession(UserProfile profile, {required bool rememberMe}) {
    final tokenBytes = List<int>.generate(24, (_) => _secureRandom.nextInt(256));
    final duration =
        rememberMe ? const Duration(days: 7) : const Duration(hours: 8);
    return AuthSession(
      profile: profile,
      token: _toHex(tokenBytes),
      expiresAt: _clock().add(duration),
      rememberMe: rememberMe,
    );
  }

  String _deriveKey(String password, List<int> salt) {
    var digest = _sha256(<int>[...salt, ...utf8.encode(password)]);
    for (var i = 1; i < _iterations; i++) {
      digest = _sha256(<int>[...digest, ...salt]);
    }
    return _toHex(digest);
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  String _toHex(List<int> bytes) {
    final buffer = StringBuffer();
    for (final b in bytes) {
      buffer.write(b.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }

  List<int> _fromHex(String hex) {
    final bytes = <int>[];
    for (var i = 0; i < hex.length; i += 2) {
      bytes.add(int.parse(hex.substring(i, i + 2), radix: 16));
    }
    return bytes;
  }

  /// Pure-Dart RFC 6234 SHA-256 implementation.
  List<int> _sha256(List<int> data) {
    const k = <int>[
      0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
      0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
      0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
      0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
      0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
      0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
      0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
      0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
    ];

    final h = <int>[
      0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
      0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
    ];

    final bitLen = data.length * 8;
    final padded = <int>[...data, 0x80];
    while ((padded.length % 64) != 56) {
      padded.add(0);
    }
    for (var shift = 56; shift >= 0; shift -= 8) {
      padded.add((bitLen >> shift) & 0xff);
    }

    int rotr(int x, int n) => ((x & 0xffffffff) >> n) | ((x << (32 - n)) & 0xffffffff);

    for (var offset = 0; offset < padded.length; offset += 64) {
      final w = List<int>.filled(64, 0);
      for (var i = 0; i < 16; i++) {
        final j = offset + i * 4;
        w[i] = ((padded[j] << 24) |
                (padded[j + 1] << 16) |
                (padded[j + 2] << 8) |
                padded[j + 3]) &
            0xffffffff;
      }
      for (var i = 16; i < 64; i++) {
        final s0 = rotr(w[i - 15], 7) ^ rotr(w[i - 15], 18) ^ ((w[i - 15] & 0xffffffff) >> 3);
        final s1 = rotr(w[i - 2], 17) ^ rotr(w[i - 2], 19) ^ ((w[i - 2] & 0xffffffff) >> 10);
        w[i] = (w[i - 16] + s0 + w[i - 7] + s1) & 0xffffffff;
      }

      var a = h[0], b = h[1], c = h[2], d = h[3];
      var e = h[4], f = h[5], g = h[6], hh = h[7];

      for (var i = 0; i < 64; i++) {
        final s1 = rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25);
        final ch = (e & f) ^ ((~e) & g);
        final temp1 = (hh + s1 + ch + k[i] + w[i]) & 0xffffffff;
        final s0 = rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22);
        final maj = (a & b) ^ (a & c) ^ (b & c);
        final temp2 = (s0 + maj) & 0xffffffff;

        hh = g;
        g = f;
        f = e;
        e = (d + temp1) & 0xffffffff;
        d = c;
        c = b;
        b = a;
        a = (temp1 + temp2) & 0xffffffff;
      }

      h[0] = (h[0] + a) & 0xffffffff;
      h[1] = (h[1] + b) & 0xffffffff;
      h[2] = (h[2] + c) & 0xffffffff;
      h[3] = (h[3] + d) & 0xffffffff;
      h[4] = (h[4] + e) & 0xffffffff;
      h[5] = (h[5] + f) & 0xffffffff;
      h[6] = (h[6] + g) & 0xffffffff;
      h[7] = (h[7] + hh) & 0xffffffff;
    }

    final out = <int>[];
    for (final word in h) {
      out.add((word >> 24) & 0xff);
      out.add((word >> 16) & 0xff);
      out.add((word >> 8) & 0xff);
      out.add(word & 0xff);
    }
    return out;
  }
}
