import 'dart:convert';
import 'dart:io';

/// Standardized response wrapper returned by [WeavoraApiClient].
class ApiResponse<T> {
  const ApiResponse({
    required this.statusCode,
    required this.data,
    this.fromCache = false,
  });

  final int statusCode;
  final T data;
  final bool fromCache;

  bool get isSuccess => statusCode >= 200 && statusCode < 300;
}

/// Exception thrown when an API request fails or returns a non-2xx status.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() =>
      'ApiException(${statusCode ?? 'network'}): $message';
}

/// Lightweight HTTP/JSON client built on `dart:io` [HttpClient] for
/// connecting Weavora to backend REST endpoints.
class WeavoraApiClient {
  WeavoraApiClient({
    this.baseUrl = 'https://api.weavora.app/v1',
    this.timeout = const Duration(seconds: 6),
    HttpClient? httpClient,
  }) : _httpClient = httpClient ?? HttpClient();

  final String baseUrl;
  final Duration timeout;
  final HttpClient _httpClient;

  Future<ApiResponse<Map<String, dynamic>>> getJson(String path) async {
    return _requestJson('GET', path);
  }

  Future<ApiResponse<Map<String, dynamic>>> postJson(
    String path, {
    required Map<String, dynamic> body,
  }) async {
    return _requestJson('POST', path, body: body);
  }

  Future<ApiResponse<Map<String, dynamic>>> _requestJson(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    final uri = Uri.parse('$baseUrl$normalizedPath');

    try {
      final request = await _httpClient.openUrl(method, uri).timeout(timeout);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      if (body != null) {
        request.headers.contentType = ContentType.json;
        request.write(jsonEncode(body));
      }

      final response = await request.close().timeout(timeout);
      final rawBody = await response.transform(utf8.decoder).join();

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException(
          'HTTP ${response.statusCode}: $rawBody',
          statusCode: response.statusCode,
        );
      }

      if (rawBody.trim().isEmpty) {
        return ApiResponse<Map<String, dynamic>>(
          statusCode: response.statusCode,
          data: const <String, dynamic>{},
        );
      }

      final decoded = jsonDecode(rawBody);
      if (decoded is Map<String, dynamic>) {
        return ApiResponse<Map<String, dynamic>>(
          statusCode: response.statusCode,
          data: decoded,
        );
      }
      if (decoded is Map) {
        return ApiResponse<Map<String, dynamic>>(
          statusCode: response.statusCode,
          data: Map<String, dynamic>.from(decoded),
        );
      }
      return ApiResponse<Map<String, dynamic>>(
        statusCode: response.statusCode,
        data: <String, dynamic>{'items': decoded},
      );
    } on ApiException {
      rethrow;
    } catch (error) {
      throw ApiException(error.toString());
    }
  }

  void close({bool force = false}) {
    _httpClient.close(force: force);
  }
}
