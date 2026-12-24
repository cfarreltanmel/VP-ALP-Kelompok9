import 'dart:convert';

import 'package:flutter/services.dart';

import '../config/app_config.dart';
import '../models/food_item.dart';
import 'api_client.dart';

/// Shared catalog untuk GET /donation-options (#3).
class CatalogService {
  CatalogService(this._api);

  final ApiClient _api;

  Future<List<FoodItem>> getItems() async {
    final json = AppConfig.useMockApi
        ? await _loadMock('assets/mock/donation_options.json')
        : await _api.get('/donation-options');

    return (json['items'] as List? ?? [])
        .map((e) => FoodItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<Map<String, dynamic>> _loadMock(String path) async {
    final raw = await rootBundle.loadString(path);
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  /// Alamat penerimaan dari GET /donation-options. Hanya ditampilkan, tidak bisa diubah donatur.
  Future<String> getDonationCenterAddress() async {
    final json = AppConfig.useMockApi
        ? await _loadMock('assets/mock/donation_options.json')
        : await _api.get('/donation-options');
    return json['donation_center_address'] as String? ?? '';
  }
}