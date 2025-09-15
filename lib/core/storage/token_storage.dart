import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/entities/user.dart';

class TokenStorage {
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';
  final FlutterSecureStorage _secureStorage;
  final SharedPreferences _sharedPreferences;
  
  TokenStorage(this._secureStorage, this._sharedPreferences);
  
  Future<void> saveToken(String token) async {
    debugPrint('💾 TOKEN STORAGE: Saving token (Web: $kIsWeb)');
    if (kIsWeb) {
      await _sharedPreferences.setString(_tokenKey, token);
      debugPrint('💾 TOKEN STORAGE: Token saved to SharedPreferences');
    } else {
      await _secureStorage.write(key: _tokenKey, value: token);
      debugPrint('💾 TOKEN STORAGE: Token saved to SecureStorage');
    }
  }
  
  Future<String?> getToken() async {
    debugPrint('💾 TOKEN STORAGE: Getting token (Web: $kIsWeb)');
    String? token;
    if (kIsWeb) {
      token = _sharedPreferences.getString(_tokenKey);
      debugPrint('💾 TOKEN STORAGE: Token from SharedPreferences: ${token != null ? "Found" : "Not found"}');
    } else {
      token = await _secureStorage.read(key: _tokenKey);
      debugPrint('💾 TOKEN STORAGE: Token from SecureStorage: ${token != null ? "Found" : "Not found"}');
    }
    return token;
  }
  
  Future<void> saveUser(User user) async {
    final userJson = jsonEncode({
      'id': user.id,
      'email': user.email,
      'name': user.name,
      'createdAt': user.createdAt?.toIso8601String(),
    });
    
    if (kIsWeb) {
      await _sharedPreferences.setString(_userKey, userJson);
    } else {
      await _secureStorage.write(key: _userKey, value: userJson);
    }
  }
  
  Future<User?> getUser() async {
    String? userJson;
    
    if (kIsWeb) {
      userJson = _sharedPreferences.getString(_userKey);
    } else {
      userJson = await _secureStorage.read(key: _userKey);
    }
    
    if (userJson != null) {
      try {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        return User(
          id: userMap['id'] as String,
          email: userMap['email'] as String,
          name: userMap['name'] as String?,
          createdAt: userMap['createdAt'] != null 
              ? DateTime.parse(userMap['createdAt'] as String)
              : null,
        );
      } catch (e) {
        debugPrint('Error parsing user data: $e');
        return null;
      }
    }
    return null;
  }
  
  Future<void> clearToken() async {
    if (kIsWeb) {
      await _sharedPreferences.remove(_tokenKey);
    } else {
      await _secureStorage.delete(key: _tokenKey);
    }
  }
  
  Future<void> clearUser() async {
    if (kIsWeb) {
      await _sharedPreferences.remove(_userKey);
    } else {
      await _secureStorage.delete(key: _userKey);
    }
  }
  
  Future<void> clearAll() async {
    if (kIsWeb) {
      await _sharedPreferences.clear();
    } else {
      await _secureStorage.deleteAll();
    }
  }
  
  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
