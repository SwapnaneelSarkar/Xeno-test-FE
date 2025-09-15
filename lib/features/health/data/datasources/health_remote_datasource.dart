import 'package:flutter/foundation.dart';
import 'package:xeno_flutter_frontend/core/network/api_service.dart';
import 'package:xeno_flutter_frontend/features/health/data/models/health_response_model.dart';

abstract class HealthRemoteDataSource {
  Future<HealthResponseModel> getHealth();
  Future<ReadinessResponseModel> getReadiness();
  Future<LivenessResponseModel> getLiveness();
}

class HealthRemoteDataSourceImpl implements HealthRemoteDataSource {
  final ApiService apiService;
  
  HealthRemoteDataSourceImpl(this.apiService);
  
  @override
  Future<HealthResponseModel> getHealth() async {
    debugPrint('🏥 HEALTH: Fetching system health');
    
    final response = await apiService.get('/health');
    
    debugPrint('🏥 HEALTH: Health response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    // Map API response to HealthResponseModel structure
    final checks = response['checks'] ?? {};
    final mappedResponse = {
      'status': response['message'] ?? 'UNKNOWN',
      'uptime': (response['uptime'] ?? 0).toInt(),
      'timestamp': response['timestamp'] ?? DateTime.now().toIso8601String(),
      'database': checks['database'] ?? {'status': 'UNKNOWN'},
      'memory': checks['memory'] ?? {'status': 'UNKNOWN'},
      'cpu': checks['cpu'] ?? {'status': 'UNKNOWN'},
      'redis': checks['redis'] ?? {'status': 'UNKNOWN'},
      'circuitBreaker': checks['circuitBreaker'] ?? {'status': 'UNKNOWN'},
    };
    
    return HealthResponseModel.fromJson(mappedResponse);
  }
  
  @override
  Future<ReadinessResponseModel> getReadiness() async {
    debugPrint('✅ HEALTH: Fetching readiness status');
    
    final response = await apiService.get('/ready');
    
    debugPrint('✅ HEALTH: Readiness response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    // Map API response to ReadinessResponseModel structure
    final mappedResponse = {
      'status': response['status'] ?? 'UNKNOWN',
      'timestamp': response['timestamp'] ?? DateTime.now().toIso8601String(),
      'services': <Map<String, dynamic>>[], // Empty services array for now
    };
    
    return ReadinessResponseModel.fromJson(mappedResponse);
  }
  
  @override
  Future<LivenessResponseModel> getLiveness() async {
    debugPrint('💓 HEALTH: Fetching liveness status');
    
    final response = await apiService.get('/live');
    
    debugPrint('💓 HEALTH: Liveness response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    // Map API response to LivenessResponseModel structure
    final mappedResponse = {
      'status': response['status'] ?? 'UNKNOWN',
      'uptime': (response['uptime'] ?? 0).toInt(),
      'timestamp': response['timestamp'] ?? DateTime.now().toIso8601String(),
    };
    
    return LivenessResponseModel.fromJson(mappedResponse);
  }
}
