import 'package:flutter/foundation.dart';

import 'package:alp_mobile_app/core/services/api_exception.dart';
import '../../data/dashboard_repository.dart';
import '../../models/dashboard_data.dart';

enum DashboardLoadState { loading, success, error }

class DashboardController extends ChangeNotifier {
  DashboardController(this._repository);

  final DashboardRepository _repository;

  DashboardLoadState state = DashboardLoadState.loading;
  DashboardData? data;
  String? errorMessage;

  Future<void> load() async {
    state = DashboardLoadState.loading;
    errorMessage = null;
    notifyListeners();

    try {
      data = await _repository.getDashboard();
      state = DashboardLoadState.success;
    } on ApiException catch (e) {
      errorMessage = e.message;
      state = DashboardLoadState.error;
    } catch (_) {
      errorMessage = 'Gagal memuat beranda.';
      state = DashboardLoadState.error;
    }

    notifyListeners();
  }
}