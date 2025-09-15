import 'package:json_annotation/json_annotation.dart';
import 'package:xeno_flutter_frontend/features/webhooks/domain/entities/webhook_event.dart';

part 'webhook_event_model.g.dart';

@JsonSerializable()
class WebhookEventModel extends WebhookEvent {
  const WebhookEventModel({
    required super.id,
    required super.topic,
    required super.status,
    required super.createdAt,
    super.payload,
    super.errorMessage,
    required super.retryCount,
  });
  
  factory WebhookEventModel.fromJson(Map<String, dynamic> json) => _$WebhookEventModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$WebhookEventModelToJson(this);
}

@JsonSerializable()
class WebhookEventsResponseModel {
  final List<WebhookEventModel> events;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  
  const WebhookEventsResponseModel({
    required this.events,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
  });
  
  factory WebhookEventsResponseModel.fromJson(Map<String, dynamic> json) => _$WebhookEventsResponseModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$WebhookEventsResponseModelToJson(this);
}

@JsonSerializable()
class WebhookStatsModel {
  final int totalEvents;
  final int processedEvents;
  final int failedEvents;
  final int pendingEvents;
  final double successRate;
  
  const WebhookStatsModel({
    required this.totalEvents,
    required this.processedEvents,
    required this.failedEvents,
    required this.pendingEvents,
    required this.successRate,
  });
  
  factory WebhookStatsModel.fromJson(Map<String, dynamic> json) => _$WebhookStatsModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$WebhookStatsModelToJson(this);
}
