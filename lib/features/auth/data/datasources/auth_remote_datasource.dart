import 'package:flutter/foundation.dart';
import 'package:xeno_flutter_frontend/core/network/api_service.dart';
import 'package:xeno_flutter_frontend/features/auth/data/models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(String email, String password);
  Future<AuthResponseModel> register(String email, String password, String name, String shopDomain);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService apiService;
  
  AuthRemoteDataSourceImpl(this.apiService);
  
  @override
  Future<AuthResponseModel> login(String email, String password) async {
    debugPrint('🔐 AUTH: Starting login request');
    debugPrint('   Email: $email');
    debugPrint('   Password: ${'*' * password.length}');
    
    final response = await apiService.post('/api/auth/login', {
      'email': email,
      'password': password,
    });
    
    debugPrint('🔐 AUTH: Login response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    return AuthResponseModel.fromJson(response);
  }
  
  @override
  Future<AuthResponseModel> register(String email, String password, String name, String shopDomain) async {
    debugPrint('📝 AUTH: Starting registration request');
    debugPrint('   Email: $email');
    debugPrint('   Password: ${'*' * password.length}');
    debugPrint('   Name: $name');
    debugPrint('   Shop Domain: $shopDomain');
    
    final body = {
      'email': email,
      'password': password,
      'name': name,
      'shopDomain': shopDomain,
    };
    
    debugPrint('📝 AUTH: Registration body prepared');
    debugPrint('   Body keys: ${body.keys.toList()}');
    
    final response = await apiService.post('/api/auth/register', body);
    
    debugPrint('📝 AUTH: Registration response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    return AuthResponseModel.fromJson(response);
  }
  
  @override
  Future<void> logout() async {
    debugPrint('🚪 AUTH: Logout requested (client-side only)');
    // Logout is handled client-side by clearing the token
    return;
  }
}
