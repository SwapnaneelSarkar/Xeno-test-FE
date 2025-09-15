import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:xeno_flutter_frontend/core/error/exceptions.dart';

class ApiError {
  final String error;
  final String? message;
  final int? statusCode;
  final Map<String, dynamic>? details;
  
  ApiError({
    required this.error,
    this.message,
    this.statusCode,
    this.details,
  });
  
  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      error: json['error'] ?? 'Unknown error',
      message: json['message'],
      statusCode: json['statusCode'],
      details: json['details'],
    );
  }
}

class RegistrationException implements Exception {
  final String message;
  RegistrationException(this.message);
}

class ValidationException implements Exception {
  final List<dynamic> details;
  ValidationException(this.details);
}

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
}

class ErrorHandler {
  static Future<T> handleApiCall<T>(Future<http.Response> Function() apiCall) async {
    try {
      final response = await apiCall();
      
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else if (response.statusCode == 401) {
        throw UnauthorizedException('Please log in again');
      } else if (response.statusCode == 429) {
        throw RateLimitException('Too many requests. Please try again later.');
      } else {
        final error = ApiError.fromJson(jsonDecode(response.body));
        throw ApiException(error.message ?? 'An error occurred');
      }
    } catch (e) {
      if (e is SocketException) {
        throw NetworkException('No internet connection');
      }
      rethrow;
    }
  }
}
