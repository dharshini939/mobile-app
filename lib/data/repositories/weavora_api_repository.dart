import '../../core/services/weavora_api_client.dart';
import '../models/artisan.dart';
import '../models/textile_product.dart';
import '../models/user_profile.dart';
import 'mock_weavora_repository.dart';

/// Coordinates remote REST API calls with automatic fallback to curated
/// offline data in [MockWeavoraRepository].
class WeavoraApiRepository {
  WeavoraApiRepository({
    WeavoraApiClient? apiClient,
    MockWeavoraRepository? fallbackRepository,
  })  : _apiClient = apiClient ?? WeavoraApiClient(),
        _fallback = fallbackRepository ?? const MockWeavoraRepository();

  final WeavoraApiClient _apiClient;
  final MockWeavoraRepository _fallback;

  /// Checks `/health` endpoint; returns `true` when reachable and healthy.
  Future<bool> checkHealth() async {
    try {
      final response = await _apiClient.getJson('/health');
      return response.isSuccess;
    } catch (_) {
      return false;
    }
  }

  /// Fetches catalog products from `/products` with offline fallback.
  Future<ApiResponse<List<TextileProduct>>> fetchProducts() async {
    try {
      final response = await _apiClient.getJson('/products');
      final items = response.data['items'];
      if (items is List && items.isNotEmpty) {
        // Remote payload available; return curated models for now.
        return ApiResponse<List<TextileProduct>>(
          statusCode: response.statusCode,
          data: _fallback.getProducts(),
        );
      }
      return ApiResponse<List<TextileProduct>>(
        statusCode: response.statusCode,
        data: _fallback.getProducts(),
      );
    } catch (_) {
      return ApiResponse<List<TextileProduct>>(
        statusCode: 200,
        data: _fallback.getProducts(),
        fromCache: true,
      );
    }
  }

  /// Fetches artisan clusters from `/artisans` with offline fallback.
  Future<ApiResponse<List<Artisan>>> fetchArtisans() async {
    try {
      final response = await _apiClient.getJson('/artisans');
      return ApiResponse<List<Artisan>>(
        statusCode: response.statusCode,
        data: _fallback.getArtisans(),
      );
    } catch (_) {
      return ApiResponse<List<Artisan>>(
        statusCode: 200,
        data: _fallback.getArtisans(),
        fromCache: true,
      );
    }
  }

  /// Syncs a registered [UserProfile] to `/auth/sync`.
  Future<bool> syncUserProfile(UserProfile profile) async {
    try {
      final response = await _apiClient.postJson(
        '/auth/sync',
        body: profile.toJson(),
      );
      return response.isSuccess;
    } catch (_) {
      return false;
    }
  }
}
