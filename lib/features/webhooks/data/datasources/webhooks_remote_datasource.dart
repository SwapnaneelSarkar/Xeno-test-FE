import 'package:flutter/foundation.dart';
import 'package:xeno_flutter_frontend/core/network/api_service.dart';
import 'package:xeno_flutter_frontend/features/webhooks/data/models/webhook_event_model.dart';

abstract class WebhooksRemoteDataSource {
  Future<WebhookEventsResponseModel> getWebhookEvents({int page = 1, int limit = 20});
  Future<WebhookStatsModel> getWebhookStats(String tenantId);
  Future<void> retryWebhookEvent(String eventId);
  Future<void> markEventAsFailed(String eventId);
}

class WebhooksRemoteDataSourceImpl implements WebhooksRemoteDataSource {
  final ApiService apiService;
  
  WebhooksRemoteDataSourceImpl(this.apiService);
  
  @override
  Future<WebhookEventsResponseModel> getWebhookEvents({int page = 1, int limit = 20}) async {
    debugPrint('🔗 WEBHOOKS: Fetching webhook events');
    debugPrint('   Page: $page');
    debugPrint('   Limit: $limit');
    
    final response = await apiService.get(
      '/api/webhook-management/events',
      requiresAuth: true,
      queryParams: {
        'page': page.toString(),
        'limit': limit.toString(),
      },
    );
    
    debugPrint('🔗 WEBHOOKS: Events response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    // Webhooks API has different structure - events and pagination are at root level
    final events = response['events'] ?? <dynamic>[];
    final pagination = response['pagination'] ?? {};
    
    debugPrint('   Events count: ${events.length}');
    
    // Map events to match WebhookEventModel structure with null-safe defaults
    final mappedEvents = events.map<Map<String, dynamic>>((event) {
      final dynamic payloadRaw = event['payload'];
      return {
        'id': (event['id'] ?? '').toString(),
        // Prefer 'topic' but fall back to 'eventType' if provided by backend
        'topic': (event['topic'] ?? event['eventType'] ?? '').toString(),
        'status': (event['status'] ?? 'unknown').toString(),
        // Ensure createdAt is an ISO string
        'createdAt': (event['createdAt'] ?? DateTime.now().toIso8601String()).toString(),
        // Only pass a Map payload if it's a Map, else null
        'payload': payloadRaw is Map<String, dynamic> ? payloadRaw : null,
        'errorMessage': (event['errorMessage'] ?? event['response'])?.toString(),
        'retryCount': (event['retryCount'] is num) ? (event['retryCount'] as num).toInt() : 0,
      };
    }).toList();
    
    // Ensure required fields exist with defaults
    final safeResponse = {
      'events': mappedEvents,
      'totalCount': pagination['totalItems'] ?? events.length,
      'currentPage': pagination['currentPage'] ?? page,
      'totalPages': pagination['totalPages'] ?? 1,
    };
    
    return WebhookEventsResponseModel.fromJson(safeResponse);
  }
  
  @override
  Future<WebhookStatsModel> getWebhookStats(String tenantId) async {
    debugPrint('📊 WEBHOOKS: Fetching webhook stats');
    debugPrint('   Tenant ID: $tenantId');
    
    final response = await apiService.get(
      '/api/webhook-management/stats/$tenantId',
      requiresAuth: true,
    );
    
    debugPrint('📊 WEBHOOKS: Stats response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    // Ensure required fields exist with correct keys and defaults
    final safeResponse = {
      'totalEvents': (response['totalEvents'] ?? 0) as int,
      // Some backends may return 'successfulEvents' instead of 'processedEvents'
      'processedEvents': (response['processedEvents'] ?? response['successfulEvents'] ?? 0) as int,
      'failedEvents': (response['failedEvents'] ?? 0) as int,
      // Some backends may return 'pending' instead of 'pendingEvents'
      'pendingEvents': (response['pendingEvents'] ?? response['pending'] ?? 0) as int,
      'successRate': (response['successRate'] is num) ? (response['successRate'] as num).toDouble() : 0.0,
    };
    
    return WebhookStatsModel.fromJson(safeResponse);
  }
  
  @override
  Future<void> retryWebhookEvent(String eventId) async {
    debugPrint('🔄 WEBHOOKS: Retrying webhook event');
    debugPrint('   Event ID: $eventId');
    
    await apiService.post(
      '/api/webhook-management/retry/$eventId',
      {},
      requiresAuth: true,
    );
    
    debugPrint('🔄 WEBHOOKS: Retry request completed');
  }
  
  @override
  Future<void> markEventAsFailed(String eventId) async {
    debugPrint('❌ WEBHOOKS: Marking webhook event as failed');
    debugPrint('   Event ID: $eventId');
    
    await apiService.post(
      '/api/webhook-management/mark-failed/$eventId',
      {},
      requiresAuth: true,
    );
    
    debugPrint('❌ WEBHOOKS: Mark as failed request completed');
  }
}
