import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:xeno_flutter_frontend/core/storage/token_storage.dart';
import 'package:xeno_flutter_frontend/core/error/exceptions.dart';
import 'package:xeno_flutter_frontend/core/error/api_exceptions.dart';
import 'package:xeno_flutter_frontend/core/models/api_responses.dart';
import 'package:xeno_flutter_frontend/core/models/health_response.dart';

class ApiService {
  static const String baseUrl = 'https://superb-success-production-7bf1.up.railway.app';
  final TokenStorage tokenStorage;
  
  ApiService({required this.tokenStorage});
  
  Future<Map<String, String>> _getHeaders({bool requiresAuth = false}) async {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    
    if (requiresAuth) {
      final token = await tokenStorage.getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
        debugPrint('🔐 API: Added Authorization header with token: ${token.substring(0, 10)}...');
      } else {
        debugPrint('⚠️ API: No token found for authenticated request');
      }
    }
    
    debugPrint('📋 API Headers: $headers');
    return headers;
  }
  
  Future<Map<String, dynamic>> get(
    String endpoint, {
    bool requiresAuth = false,
    Map<String, String>? queryParams,
  }) async {
    try {
      var uri = Uri.parse('$baseUrl$endpoint');
      if (queryParams != null) {
        uri = uri.replace(queryParameters: queryParams);
      }
      
      debugPrint('🌐 API GET Request:');
      debugPrint('   URL: $uri');
      debugPrint('   Auth Required: $requiresAuth');
      debugPrint('   Query Params: $queryParams');
      
      final stopwatch = Stopwatch()..start();
      final response = await http.get(
        uri,
        headers: await _getHeaders(requiresAuth: requiresAuth),
      );
      stopwatch.stop();
      
      debugPrint('📡 API GET Response:');
      debugPrint('   Status Code: ${response.statusCode}');
      debugPrint('   Response Time: ${stopwatch.elapsedMilliseconds}ms');
      debugPrint('   Response Size: ${response.body.length} bytes');
      debugPrint('   Response Body: ${response.body.length > 500 ? '${response.body.substring(0, 500)}...' : response.body}');
      
      return _handleResponse(response);
    } catch (e) {
      debugPrint('❌ API GET Error: $e');
      throw ServerException(e.toString());
    }
  }
  
  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> body, {
    bool requiresAuth = false,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final encodedBody = json.encode(body);
      
      debugPrint('🌐 API POST Request:');
      debugPrint('   URL: $uri');
      debugPrint('   Auth Required: $requiresAuth');
      debugPrint('   Request Body: $body');
      debugPrint('   Encoded Body Size: ${encodedBody.length} bytes');
      
      final stopwatch = Stopwatch()..start();
      final response = await http.post(
        uri,
        headers: await _getHeaders(requiresAuth: requiresAuth),
        body: encodedBody,
      );
      stopwatch.stop();
      
      debugPrint('📡 API POST Response:');
      debugPrint('   Status Code: ${response.statusCode}');
      debugPrint('   Response Time: ${stopwatch.elapsedMilliseconds}ms');
      debugPrint('   Response Size: ${response.body.length} bytes');
      debugPrint('   Response Body: ${response.body.length > 500 ? '${response.body.substring(0, 500)}...' : response.body}');
      
      return _handleResponse(response);
    } catch (e) {
      debugPrint('❌ API POST Error: $e');
      throw ServerException(e.toString());
    }
  }
  
  Future<Map<String, dynamic>> put(
    String endpoint,
    Map<String, dynamic> body, {
    bool requiresAuth = false,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final encodedBody = json.encode(body);
      
      debugPrint('🌐 API PUT Request:');
      debugPrint('   URL: $uri');
      debugPrint('   Auth Required: $requiresAuth');
      debugPrint('   Request Body: $body');
      debugPrint('   Encoded Body Size: ${encodedBody.length} bytes');
      
      final stopwatch = Stopwatch()..start();
      final response = await http.put(
        uri,
        headers: await _getHeaders(requiresAuth: requiresAuth),
        body: encodedBody,
      );
      stopwatch.stop();
      
      debugPrint('📡 API PUT Response:');
      debugPrint('   Status Code: ${response.statusCode}');
      debugPrint('   Response Time: ${stopwatch.elapsedMilliseconds}ms');
      debugPrint('   Response Size: ${response.body.length} bytes');
      debugPrint('   Response Body: ${response.body.length > 500 ? '${response.body.substring(0, 500)}...' : response.body}');
      
      return _handleResponse(response);
    } catch (e) {
      debugPrint('❌ API PUT Error: $e');
      throw ServerException(e.toString());
    }
  }
  
  Map<String, dynamic> _handleResponse(http.Response response) {
    debugPrint('🔍 API Response Handler:');
    debugPrint('   Status Code: ${response.statusCode}');
    debugPrint('   Headers: ${response.headers}');
    
    switch (response.statusCode) {
      case 200:
      case 201:
        debugPrint('✅ API Success: ${response.statusCode}');
        try {
          final decodedResponse = json.decode(response.body);
          debugPrint('📊 Decoded Response Keys: ${decodedResponse.keys.toList()}');
          return decodedResponse;
        } catch (e) {
          debugPrint('❌ JSON Decode Error: $e');
          throw ServerException('Failed to decode response: $e');
        }
      case 401:
        debugPrint('🔒 API Unauthorized: 401');
        throw UnauthorizedException('Unauthorized access - please login again');
      case 429:
        debugPrint('⏰ API Rate Limited: 429');
        throw RateLimitException('Rate limit exceeded - please try again later');
      case 500:
        debugPrint('💥 API Server Error: 500');
        throw ServerException('Internal server error - please try again');
      default:
        debugPrint('❌ API Error: ${response.statusCode}');
        throw ServerException('Request failed with status ${response.statusCode}: ${response.body}');
    }
  }

  // Health Check
  Future<HealthResponse> getHealth() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/health'),
        headers: {'Content-Type': 'application/json'},
      );
      
      if (response.statusCode == 200) {
        return HealthResponse.fromJson(jsonDecode(response.body));
      } else {
        throw ServerException('Health check failed: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Health check error: $e');
      throw ServerException('Health check failed: $e');
    }
  }

  // Authentication
  Future<LoginResponse> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/login'),
        headers: await _getHeaders(requiresAuth: false),
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );
      
      final responseData = jsonDecode(response.body);
      
      if (response.statusCode == 200) {
        return LoginResponse.fromJson(responseData);
      } else {
        throw ServerException('Login failed: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Login error: $e');
      throw ServerException('Login failed: $e');
    }
  }

  Future<RegisterResponse> register(String name, String email, String password, String shopDomain) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/register'),
        headers: await _getHeaders(requiresAuth: false),
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'shopDomain': shopDomain,
        }),
      );
      
      final responseData = jsonDecode(response.body);
      
      if (response.statusCode == 201) {
        return RegisterResponse.fromJson(responseData);
      } else if (response.statusCode == 400) {
        // Handle specific error cases
        if (responseData['success'] == false) {
          throw RegistrationException(responseData['message'] ?? 'Registration failed');
        } else {
          throw ValidationException(responseData['details'] ?? []);
        }
      } else {
        throw ServerException('Registration failed: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Registration error: $e');
      if (e is RegistrationException || e is ValidationException) {
        rethrow;
      }
      throw ServerException('Registration failed: $e');
    }
  }

  // Shopify Data
  Future<OrdersResponse> getOrders({
    int page = 1,
    int limit = 25,
    DateTime? from,
    DateTime? to,
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'limit': limit.toString(),
      };
      
      if (from != null) {
        queryParams['from'] = from.toIso8601String();
      }
      if (to != null) {
        queryParams['to'] = to.toIso8601String();
      }
      
      final uri = Uri.parse('$baseUrl/api/shopify/orders').replace(
        queryParameters: queryParams,
      );
      
      final response = await http.get(uri, headers: await _getHeaders(requiresAuth: true));
      
      if (response.statusCode == 200) {
        return OrdersResponse.fromJson(jsonDecode(response.body));
      } else {
        throw ServerException('Failed to fetch orders: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Get orders error: $e');
      throw ServerException('Failed to fetch orders: $e');
    }
  }

  Future<ProductsResponse> getProducts({
    int page = 1,
    int limit = 25,
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'limit': limit.toString(),
      };
      
      final uri = Uri.parse('$baseUrl/api/shopify/products').replace(
        queryParameters: queryParams,
      );
      
      final response = await http.get(uri, headers: await _getHeaders(requiresAuth: true));
      
      if (response.statusCode == 200) {
        return ProductsResponse.fromJson(jsonDecode(response.body));
      } else {
        throw ServerException('Failed to fetch products: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Get products error: $e');
      throw ServerException('Failed to fetch products: $e');
    }
  }

  Future<CustomersResponse> getCustomers({
    int page = 1,
    int limit = 25,
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'limit': limit.toString(),
      };
      
      final uri = Uri.parse('$baseUrl/api/shopify/customers').replace(
        queryParameters: queryParams,
      );
      
      final response = await http.get(uri, headers: await _getHeaders(requiresAuth: true));
      
      if (response.statusCode == 200) {
        return CustomersResponse.fromJson(jsonDecode(response.body));
      } else {
        throw ServerException('Failed to fetch customers: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Get customers error: $e');
      throw ServerException('Failed to fetch customers: $e');
    }
  }

  // Metrics
  Future<DashboardMetrics> getDashboardMetrics({
    DateTime? from,
    DateTime? to,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (from != null) queryParams['from'] = from.toIso8601String();
      if (to != null) queryParams['to'] = to.toIso8601String();
      
      final uri = Uri.parse('$baseUrl/api/metrics/dashboard').replace(
        queryParameters: queryParams,
      );
      
      final response = await http.get(uri, headers: await _getHeaders(requiresAuth: true));
      
      if (response.statusCode == 200) {
        return DashboardMetrics.fromJson(jsonDecode(response.body));
      } else {
        throw ServerException('Failed to fetch dashboard metrics: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Get dashboard metrics error: $e');
      throw ServerException('Failed to fetch dashboard metrics: $e');
    }
  }

  // Webhook Management
  Future<WebhookEventsResponse> getWebhookEvents({
    int page = 1,
    int limit = 25,
    String? status,
    String? topic,
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'limit': limit.toString(),
      };
      
      if (status != null) queryParams['status'] = status;
      if (topic != null) queryParams['topic'] = topic;
      
      final uri = Uri.parse('$baseUrl/api/webhook-management/events').replace(
        queryParameters: queryParams,
      );
      
      final response = await http.get(uri, headers: await _getHeaders(requiresAuth: true));
      
      if (response.statusCode == 200) {
        return WebhookEventsResponse.fromJson(jsonDecode(response.body));
      } else {
        throw ServerException('Failed to fetch webhook events: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Get webhook events error: $e');
      throw ServerException('Failed to fetch webhook events: $e');
    }
  }

  Future<RetryResponse> retryWebhookEvent(String eventId) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/webhook-management/retry/$eventId'),
        headers: await _getHeaders(requiresAuth: true),
      );
      
      if (response.statusCode == 200) {
        return RetryResponse.fromJson(jsonDecode(response.body));
      } else {
        throw ServerException('Failed to retry webhook event: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Retry webhook event error: $e');
      throw ServerException('Failed to retry webhook event: $e');
    }
  }

  Future<WebhookStats> getWebhookStats(String tenantId, {int days = 7}) async {
    try {
      final uri = Uri.parse('$baseUrl/api/webhook-management/stats/$tenantId').replace(
        queryParameters: {'days': days.toString()},
      );
      
      final response = await http.get(uri, headers: await _getHeaders(requiresAuth: true));
      
      if (response.statusCode == 200) {
        return WebhookStats.fromJson(jsonDecode(response.body));
      } else {
        throw ServerException('Failed to fetch webhook stats: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('❌ Get webhook stats error: $e');
      throw ServerException('Failed to fetch webhook stats: $e');
    }
  }
}
