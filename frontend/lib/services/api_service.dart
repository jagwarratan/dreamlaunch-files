import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../core/constants/app_constants.dart';

/// MandiMitra — API service
/// Handles communication with the FastAPI backend.
/// Falls back gracefully to demo data if the backend is unreachable
/// (important for SIH demo reliability — PRD §28).
class ApiService {
  ApiService._();

  static final String _base = AppConstants.apiBaseUrl;

  static const Duration _timeout = Duration(seconds: 8);

  // ── Health ──────────────────────────────────────────────────────────────

  /// Returns true if the backend is reachable.
  static Future<bool> isBackendHealthy() async {
    try {
      final response = await http
          .get(Uri.parse('$_base/api/health'))
          .timeout(_timeout);
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  // ── Generic GET ──────────────────────────────────────────────────────────

  /// Performs a GET request. Returns the decoded JSON body or null on failure.
  static Future<dynamic> _get(String path) async {
    try {
      final response = await http
          .get(Uri.parse('$_base$path'))
          .timeout(_timeout);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      debugPrint('[ApiService] GET $path → ${response.statusCode}');
      return null;
    } catch (e) {
      debugPrint('[ApiService] GET $path error: $e');
      return null;
    }
  }

  // ── Endpoints — to be wired in Phase 3 ─────────────────────────────────

  static Future<dynamic> getCrops() => _get('/api/crops');
  static Future<dynamic> getMandis() => _get('/api/mandis');
  static Future<dynamic> getPrices({String? cropId, String? mandiId}) {
    final params = <String>[];
    if (cropId != null) params.add('cropId=$cropId');
    if (mandiId != null) params.add('mandiId=$mandiId');
    final query = params.isNotEmpty ? '?${params.join('&')}' : '';
    return _get('/api/prices$query');
  }

  static Future<dynamic> getNearbyMandis({
    required double lat,
    required double lng,
    String? cropId,
  }) =>
      _get('/api/mandis/nearby?lat=$lat&lng=$lng${cropId != null ? '&cropId=$cropId' : ''}');

  static Future<dynamic> compare(List<String> mandiIds, String cropId) =>
      _get('/api/compare?mandiIds=${mandiIds.join(',')}&cropId=$cropId');

  static Future<dynamic> getTransport({
    required double distanceKm,
    required double quantityQtl,
    required double modalPrice,
  }) =>
      _get(
        '/api/transport?distanceKm=$distanceKm&quantityQtl=$quantityQtl&modalPrice=$modalPrice',
      );
}
