import 'package:equatable/equatable.dart';

class WebhookEvent extends Equatable {
  final String id;
  final String topic;
  final String status;
  final DateTime createdAt;
  final Map<String, dynamic>? payload;
  final String? errorMessage;
  final int retryCount;
  
  const WebhookEvent({
    required this.id,
    required this.topic,
    required this.status,
    required this.createdAt,
    this.payload,
    this.errorMessage,
    required this.retryCount,
  });
  
  @override
  List<Object?> get props => [id, topic, status, createdAt, payload, errorMessage, retryCount];
}

class WebhookEventsResponse extends Equatable {
  final List<WebhookEvent> events;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  
  const WebhookEventsResponse({
    required this.events,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
  });
  
  @override
  List<Object> get props => [events, totalCount, currentPage, totalPages];
}

class WebhookStats extends Equatable {
  final int totalEvents;
  final int processedEvents;
  final int failedEvents;
  final int pendingEvents;
  final double successRate;
  
  const WebhookStats({
    required this.totalEvents,
    required this.processedEvents,
    required this.failedEvents,
    required this.pendingEvents,
    required this.successRate,
  });
  
  @override
  List<Object> get props => [totalEvents, processedEvents, failedEvents, pendingEvents, successRate];
}
