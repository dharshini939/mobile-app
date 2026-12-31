import 'dart:convert';
import 'dart:io';

import '../../data/models/user_profile.dart';
import '../../data/models/weave_pattern.dart';

/// Persisted credential record stored inside [AppDatabase].
class StoredAccountRecord {
  const StoredAccountRecord({
    required this.profile,
    required this.saltHex,
    required this.hashHex,
  });

  final UserProfile profile;
  final String saltHex;
  final String hashHex;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'profile': profile.toJson(),
        'saltHex': saltHex,
        'hashHex': hashHex,
      };

  factory StoredAccountRecord.fromJson(Map<String, dynamic> json) {
    return StoredAccountRecord(
      profile: UserProfile.fromJson(
        Map<String, dynamic>.from(json['profile'] as Map? ?? const {}),
      ),
      saltHex: json['saltHex'] as String? ?? '',
      hashHex: json['hashHex'] as String? ?? '',
    );
  }
}

/// Local JSON-backed database managing Weavora user accounts, saved textile
/// creations, studio weave blueprints, and theme preferences.
class AppDatabase {
  AppDatabase({
    String? storagePath,
    Set<String>? initialSavedProductIds,
    List<WeavePattern>? initialBlueprints,
    bool initialDarkMode = false,
  })  : _storagePath = storagePath,
        _savedProductIds = initialSavedProductIds ?? <String>{'prd-01'},
        _savedBlueprints = initialBlueprints ?? <WeavePattern>[],
        _isDarkMode = initialDarkMode {
    _loadFromDisk();
  }

  final String? _storagePath;
  final Map<String, StoredAccountRecord> _accounts =
      <String, StoredAccountRecord>{};
  final Set<String> _savedProductIds;
  final List<WeavePattern> _savedBlueprints;
  bool _isDarkMode;

  Map<String, StoredAccountRecord> get accounts =>
      Map<String, StoredAccountRecord>.unmodifiable(_accounts);

  Set<String> get savedProductIds => Set<String>.unmodifiable(_savedProductIds);

  List<WeavePattern> get savedBlueprints =>
      List<WeavePattern>.unmodifiable(_savedBlueprints);

  bool get isDarkMode => _isDarkMode;

  StoredAccountRecord? findAccount(String email) {
    return _accounts[email.trim().toLowerCase()];
  }

  void upsertAccount(StoredAccountRecord record) {
    _accounts[record.profile.email.trim().toLowerCase()] = record;
    _saveToDisk();
  }

  void removeAccount(String email) {
    _accounts.remove(email.trim().toLowerCase());
    _saveToDisk();
  }

  bool toggleSavedProduct(String productId) {
    final added = _savedProductIds.add(productId);
    if (!added) {
      _savedProductIds.remove(productId);
    }
    _saveToDisk();
    return added;
  }

  void addBlueprint(WeavePattern blueprint) {
    _savedBlueprints.insert(0, blueprint);
    _saveToDisk();
  }

  void setDarkMode(bool value) {
    _isDarkMode = value;
    _saveToDisk();
  }

  void clearAll() {
    _accounts.clear();
    _savedProductIds.clear();
    _savedBlueprints.clear();
    _isDarkMode = false;
    _saveToDisk();
  }

  void _loadFromDisk() {
    final path = _storagePath;
    if (path == null || path.isEmpty) return;

    try {
      final file = File(path);
      if (!file.existsSync()) return;

      final decoded = jsonDecode(file.readAsStringSync());
      if (decoded is! Map<String, dynamic>) return;

      final rawAccounts = decoded['accounts'] as Map<String, dynamic>?;
      if (rawAccounts != null) {
        _accounts.clear();
        rawAccounts.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            _accounts[key] = StoredAccountRecord.fromJson(value);
          } else if (value is Map) {
            _accounts[key] = StoredAccountRecord.fromJson(
              Map<String, dynamic>.from(value),
            );
          }
        });
      }

      final rawSaved = decoded['savedProductIds'] as List<dynamic>?;
      if (rawSaved != null) {
        _savedProductIds
          ..clear()
          ..addAll(rawSaved.whereType<String>());
      }

      final rawBlueprints = decoded['savedBlueprints'] as List<dynamic>?;
      if (rawBlueprints != null) {
        _savedBlueprints
          ..clear()
          ..addAll(
            rawBlueprints.whereType<Map>().map(
                  (item) =>
                      WeavePattern.fromJson(Map<String, dynamic>.from(item)),
                ),
          );
      }

      if (decoded['isDarkMode'] is bool) {
        _isDarkMode = decoded['isDarkMode'] as bool;
      }
    } catch (_) {
      // Keep safe in-memory defaults if local storage cannot be read.
    }
  }

  void _saveToDisk() {
    final path = _storagePath;
    if (path == null || path.isEmpty) return;

    try {
      final file = File(path);
      file.parent.createSync(recursive: true);
      final payload = <String, dynamic>{
        'accounts': _accounts.map(
          (key, value) => MapEntry<String, dynamic>(key, value.toJson()),
        ),
        'savedProductIds': _savedProductIds.toList(),
        'savedBlueprints': _savedBlueprints.map((b) => b.toJson()).toList(),
        'isDarkMode': _isDarkMode,
      };
      file.writeAsStringSync(jsonEncode(payload));
    } catch (_) {
      // Ignore write failures in restricted sandboxes.
    }
  }
}
