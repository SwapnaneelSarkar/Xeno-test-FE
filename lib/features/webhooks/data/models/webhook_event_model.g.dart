// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WebhookEventModel _$WebhookEventModelFromJson(Map<String, dynamic> json) =>
    WebhookEventModel(
      id: json['id'] as String,
      topic: json['topic'] as String,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      payload: json['payload'] as Map<String, dynamic>?,
      errorMessage: json['errorMessage'] as String?,
      retryCount: (json['retryCount'] as num).toInt(),
    );

Map<String, dynamic> _$WebhookEventModelToJson(WebhookEventModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'topic': instance.topic,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'payload': instance.payload,
      'errorMessage': instance.errorMessage,
      'retryCount': instance.retryCount,
    };

WebhookEventsResponseModel _$WebhookEventsResponseModelFromJson(
        Map<String, dynamic> json) =>
    WebhookEventsResponseModel(
      events: (json['events'] as List<dynamic>)
          .map((e) => WebhookEventModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCount: (json['totalCount'] as num).toInt(),
      currentPage: (json['currentPage'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$WebhookEventsResponseModelToJson(
        WebhookEventsResponseModel instance) =>
    <String, dynamic>{
      'events': instance.events,
      'totalCount': instance.totalCount,
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
    };

WebhookStatsModel _$WebhookStatsModelFromJson(Map<String, dynamic> json) =>
    WebhookStatsModel(
      totalEvents: (json['totalEvents'] as num).toInt(),
      processedEvents: (json['processedEvents'] as num).toInt(),
      failedEvents: (json['failedEvents'] as num).toInt(),
      pendingEvents: (json['pendingEvents'] as num).toInt(),
      successRate: (json['successRate'] as num).toDouble(),
    );

Map<String, dynamic> _$WebhookStatsModelToJson(WebhookStatsModel instance) =>
    <String, dynamic>{
      'totalEvents': instance.totalEvents,
      'processedEvents': instance.processedEvents,
      'failedEvents': instance.failedEvents,
      'pendingEvents': instance.pendingEvents,
      'successRate': instance.successRate,
    };
