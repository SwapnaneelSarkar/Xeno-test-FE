import 'package:flutter/foundation.dart';

/// Centralized debug logging utility for the application
/// Provides consistent logging format and easy filtering
class DebugLogger {
  static const bool _enableLogging = kDebugMode;
  
  // API Logging
  static void apiRequest(String method, String url, {Map<String, dynamic>? body, Map<String, String>? headers}) {
    if (!_enableLogging) return;
    debugPrint('🌐 API $method Request:');
    debugPrint('   URL: $url');
    if (body != null) debugPrint('   Body: $body');
    if (headers != null) debugPrint('   Headers: $headers');
  }
  
  static void apiResponse(String method, int statusCode, String responseBody, int responseTime) {
    if (!_enableLogging) return;
    debugPrint('📡 API $method Response:');
    debugPrint('   Status: $statusCode');
    debugPrint('   Time: ${responseTime}ms');
    debugPrint('   Size: ${responseBody.length} bytes');
    debugPrint('   Body: ${responseBody.length > 500 ? '${responseBody.substring(0, 500)}...' : responseBody}');
  }
  
  static void apiError(String method, String error) {
    if (!_enableLogging) return;
    debugPrint('❌ API $method Error: $error');
  }
  
  // BLoC Logging
  static void blocEvent(String blocName, String eventName, {Map<String, dynamic>? data}) {
    if (!_enableLogging) return;
    debugPrint('🎯 $blocName BLOC: $eventName');
    if (data != null) {
      data.forEach((key, value) {
        debugPrint('   $key: $value');
      });
    }
  }
  
  static void blocState(String blocName, String stateName, {Map<String, dynamic>? data}) {
    if (!_enableLogging) return;
    debugPrint('📊 $blocName BLOC: State changed to $stateName');
    if (data != null) {
      data.forEach((key, value) {
        debugPrint('   $key: $value');
      });
    }
  }
  
  // Data Source Logging
  static void dataSourceCall(String dataSource, String method, {Map<String, dynamic>? params}) {
    if (!_enableLogging) return;
    debugPrint('💾 $dataSource: $method');
    if (params != null) {
      params.forEach((key, value) {
        debugPrint('   $key: $value');
      });
    }
  }
  
  static void dataSourceResponse(String dataSource, String method, {Map<String, dynamic>? data}) {
    if (!_enableLogging) return;
    debugPrint('💾 $dataSource: $method response received');
    if (data != null) {
      debugPrint('   Response keys: ${data.keys.toList()}');
    }
  }
  
  // Navigation Logging
  static void navigation(String from, String to, {Map<String, dynamic>? params}) {
    if (!_enableLogging) return;
    debugPrint('🧭 NAVIGATION: $from → $to');
    if (params != null) {
      debugPrint('   Params: $params');
    }
  }
  
  // Error Logging
  static void error(String context, String error, {StackTrace? stackTrace}) {
    if (!_enableLogging) return;
    debugPrint('💥 ERROR in $context: $error');
    if (stackTrace != null) {
      debugPrint('   Stack trace: $stackTrace');
    }
  }
  
  // Performance Logging
  static void performance(String operation, int durationMs, {Map<String, dynamic>? metrics}) {
    if (!_enableLogging) return;
    debugPrint('⚡ PERFORMANCE: $operation took ${durationMs}ms');
    if (metrics != null) {
      metrics.forEach((key, value) {
        debugPrint('   $key: $value');
      });
    }
  }
  
  // User Action Logging
  static void userAction(String action, {Map<String, dynamic>? data}) {
    if (!_enableLogging) return;
    debugPrint('👤 USER ACTION: $action');
    if (data != null) {
      data.forEach((key, value) {
        debugPrint('   $key: $value');
      });
    }
  }
  
  // General Info Logging
  static void info(String message, {Map<String, dynamic>? data}) {
    if (!_enableLogging) return;
    debugPrint('ℹ️ INFO: $message');
    if (data != null) {
      data.forEach((key, value) {
        debugPrint('   $key: $value');
      });
    }
  }
  
  // Warning Logging
  static void warning(String message, {Map<String, dynamic>? data}) {
    if (!_enableLogging) return;
    debugPrint('⚠️ WARNING: $message');
    if (data != null) {
      data.forEach((key, value) {
        debugPrint('   $key: $value');
      });
    }
  }
  
  // Success Logging
  static void success(String message, {Map<String, dynamic>? data}) {
    if (!_enableLogging) return;
    debugPrint('✅ SUCCESS: $message');
    if (data != null) {
      data.forEach((key, value) {
        debugPrint('   $key: $value');
      });
    }
  }
}
