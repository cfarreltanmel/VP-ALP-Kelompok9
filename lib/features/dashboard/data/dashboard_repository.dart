import 'dart:convert';

import 'package:flutter/services.dart';

import 'package:alp_mobile_app/core/config/app_config.dart';
import 'package:alp_mobile_app/core/services/api_client.dart';
import '../models/dashboard_data.dart';

class DashboardRepository {
  DashboardRepository(this._api);

  final ApiClient _api;

  Future<DashboardData> getDashboard() async {
    // X-Donor-Token dikirim otomatis oleh ApiClient untuk /dashboard.
    final json = AppConfig.useMockApi
        ? await _loadMock('assets/mock/dashboard.json')
        : await _api.get('/dashboard');
    return DashboardData.fromJson(json);
  }

  Future<Map<String, dynamic>> _loadMock(String path) async {
    final raw = await rootBundle.loadString(path);
    return jsonDecode(raw) as Map<String, dynamic>;
  }
}