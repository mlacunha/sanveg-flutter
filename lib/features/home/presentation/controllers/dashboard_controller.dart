import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/dashboard_models.dart';
import '../../data/repositories/dashboard_repository.dart';

/// Provider para a gerência de estado (ViewModel) da tela primária
final dashboardControllerProvider = AsyncNotifierProvider<DashboardController, DashboardResponse>(() {
  return DashboardController();
});

class DashboardController extends AsyncNotifier<DashboardResponse> {
  late DashboardRepository _repository;

  @override
  FutureOr<DashboardResponse> build() async {
    _repository = ref.watch(dashboardRepositoryProvider);
    return await _fetchData();
  }

  Future<DashboardResponse> _fetchData() async {
    return await _repository.getDashboardData();
  }

  /// Método para refetching (retry em caso de erro ou pull to refresh)
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchData());
  }
}
