# 🔍 Debug Logging Implementation Guide

## Overview
Comprehensive debug logging has been added to every API call throughout the Flutter application. This guide explains what logging is available and how to use it.

## 🚀 What's Been Added

### 1. Core API Service Logging (`lib/core/network/api_service.dart`)
- **Request Logging**: Every HTTP request logs URL, method, headers, and body
- **Response Logging**: Status codes, response times, response sizes, and response bodies
- **Error Logging**: Detailed error information with context
- **Performance Metrics**: Response time tracking for all API calls

### 2. Data Source Logging
All remote data sources now include comprehensive logging:

#### Auth Data Source (`lib/features/auth/data/datasources/auth_remote_datasource.dart`)
- Login requests with email (password masked)
- Registration requests with user details
- Logout operations

#### Dashboard Data Source (`lib/features/dashboard/data/datasources/dashboard_remote_datasource.dart`)
- Dashboard metrics fetching
- Response data structure logging

#### Orders Data Source (`lib/features/orders/data/datasources/orders_remote_datasource.dart`)
- Order fetching with pagination parameters
- Order count in responses

#### Products Data Source (`lib/features/products/data/datasources/products_remote_datasource.dart`)
- Product fetching with pagination parameters
- Product count in responses

#### Customers Data Source (`lib/features/customers/data/datasources/customers_remote_datasource.dart`)
- Customer fetching with pagination parameters
- Customer count in responses

#### Webhooks Data Source (`lib/features/webhooks/data/datasources/webhooks_remote_datasource.dart`)
- Webhook events fetching
- Webhook stats retrieval
- Webhook retry operations
- Webhook mark as failed operations

#### Health Data Source (`lib/features/health/data/datasources/health_remote_datasource.dart`)
- System health checks
- Readiness status checks
- Liveness status checks

### 3. BLoC State Management Logging
#### Auth BLoC (`lib/features/auth/presentation/bloc/auth_bloc.dart`)
- Authentication state changes
- Login/register/logout operations
- Token management operations
- Success and error states

### 4. Debug Logger Utility (`lib/core/debug/debug_logger.dart`)
A centralized logging utility with methods for:
- API request/response logging
- BLoC event/state logging
- Data source operation logging
- Navigation logging
- Error logging
- Performance logging
- User action logging
- General info/warning/success logging

## 📊 Log Format Examples

### API Request Logging
```
🌐 API GET Request:
   URL: https://superb-success-production-7bf1.up.railway.app/api/shopify/orders
   Auth Required: true
   Query Params: {page: 1, limit: 20}
📋 API Headers: {Content-Type: application/json, Accept: application/json, Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...}
```

### API Response Logging
```
📡 API GET Response:
   Status Code: 200
   Response Time: 245ms
   Response Size: 1024 bytes
   Response Body: {"orders":[...],"total":50}
✅ API Success: 200
📊 Decoded Response Keys: [orders, total, page, limit]
```

### BLoC State Logging
```
🔐 AUTH BLOC: Login requested
   Email: user@example.com
✅ AUTH BLOC: Login successful
   User: user@example.com
   Token: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### Data Source Logging
```
🛒 ORDERS: Fetching orders
   Page: 1
   Limit: 20
🛒 ORDERS: Orders response received
   Response keys: [orders, total, page, limit]
   Orders count: 20
```

## 🎯 How to Use

### 1. Enable Debug Logging
Debug logging is automatically enabled in debug mode (`kDebugMode`). In production builds, all debug logs are automatically disabled.

### 2. View Logs
- **Flutter Console**: All logs appear in the Flutter console during development
- **VS Code/Android Studio**: Logs appear in the Debug Console
- **Command Line**: Use `flutter logs` to view logs from a running device

### 3. Filter Logs
You can filter logs by emoji prefixes:
- `🌐` - API requests
- `📡` - API responses
- `❌` - API errors
- `🎯` - BLoC events
- `📊` - BLoC states
- `💾` - Data source operations
- `🔐` - Authentication operations
- `🛒` - Orders operations
- `🛍️` - Products operations
- `👥` - Customers operations
- `🔗` - Webhooks operations
- `🏥` - Health operations

### 4. Performance Monitoring
All API calls include response time tracking:
```
📡 API GET Response:
   Response Time: 245ms
```

## 🔧 Customization

### Adding New Logging
Use the `DebugLogger` utility for consistent logging:

```dart
import 'package:xeno_flutter_frontend/core/debug/debug_logger.dart';

// API logging
DebugLogger.apiRequest('POST', '/api/endpoint', body: requestBody);

// BLoC logging
DebugLogger.blocEvent('MyBloc', 'MyEvent', data: {'param': 'value'});

// Error logging
DebugLogger.error('MyClass', 'Something went wrong', stackTrace: stackTrace);
```

### Disabling Specific Logging
To disable logging for specific operations, modify the `_enableLogging` constant in `DebugLogger` or add conditional checks.

## 📈 Benefits

1. **Complete API Visibility**: Every API call is logged with full context
2. **Performance Monitoring**: Response times for all API calls
3. **Error Tracking**: Detailed error information with context
4. **State Management Debugging**: BLoC state changes and events
5. **Data Flow Tracking**: Complete data flow from API to UI
6. **Production Safety**: All logging automatically disabled in production
7. **Consistent Format**: Standardized logging format across the app
8. **Easy Filtering**: Emoji-based prefixes for easy log filtering

## 🚨 Security Notes

- **Sensitive Data**: Passwords are masked in logs (`****`)
- **Tokens**: Only first 10 characters of tokens are logged
- **Production**: All debug logging is automatically disabled in production builds
- **Headers**: Authorization headers are logged but tokens are truncated

## 📝 Next Steps

1. **Monitor Performance**: Use response time logs to identify slow API calls
2. **Debug Issues**: Use detailed error logs to troubleshoot problems
3. **Track User Actions**: Monitor user interactions through action logs
4. **Optimize API Calls**: Use pagination and count logs to optimize data fetching
5. **State Management**: Use BLoC logs to debug state management issues

The debug logging system is now fully implemented and ready to help you monitor and debug your Flutter application! 🎉
