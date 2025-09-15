import 'package:flutter/foundation.dart';
import 'package:xeno_flutter_frontend/core/network/api_service.dart';
import 'package:xeno_flutter_frontend/features/dashboard/data/models/dashboard_metrics_model.dart';

abstract class DashboardRemoteDataSource {
  Future<DashboardMetricsModel> getDashboardMetrics();
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final ApiService apiService;
  
  DashboardRemoteDataSourceImpl(this.apiService);
  
  @override
  Future<DashboardMetricsModel> getDashboardMetrics() async {
    debugPrint('📊 DASHBOARD: Fetching dashboard metrics');
    
    final response = await apiService.get('/api/metrics/dashboard', requiresAuth: true);
    
    debugPrint('📊 DASHBOARD: Metrics response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    return DashboardMetricsModel.fromJson(response);
  }
}
