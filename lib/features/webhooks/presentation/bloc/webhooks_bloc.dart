import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:xeno_flutter_frontend/features/webhooks/domain/entities/webhook_event.dart';
import 'package:xeno_flutter_frontend/features/webhooks/data/datasources/webhooks_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/webhooks/data/models/webhook_event_model.dart';

// Events
abstract class WebhooksEvent extends Equatable {
  const WebhooksEvent();
  
  @override
  List<Object> get props => [];
}

class WebhookEventsRequested extends WebhooksEvent {
  final int page;
  final int limit;
  
  const WebhookEventsRequested({this.page = 1, this.limit = 20});
  
  @override
  List<Object> get props => [page, limit];
}

class WebhookStatsRequested extends WebhooksEvent {
  final String tenantId;
  
  const WebhookStatsRequested(this.tenantId);
  
  @override
  List<Object> get props => [tenantId];
}

class WebhookEventRetryRequested extends WebhooksEvent {
  final String eventId;
  
  const WebhookEventRetryRequested(this.eventId);
  
  @override
  List<Object> get props => [eventId];
}

class WebhookEventMarkFailedRequested extends WebhooksEvent {
  final String eventId;
  
  const WebhookEventMarkFailedRequested(this.eventId);
  
  @override
  List<Object> get props => [eventId];
}

class WebhooksRefreshRequested extends WebhooksEvent {}

// States
abstract class WebhooksState extends Equatable {
  const WebhooksState();
  
  @override
  List<Object> get props => [];
}

class WebhooksInitial extends WebhooksState {}

class WebhooksLoading extends WebhooksState {}

class WebhooksLoaded extends WebhooksState {
  final WebhookEventsResponse eventsResponse;
  final WebhookStats? stats;
  
  const WebhooksLoaded(this.eventsResponse, {this.stats});
  
  @override
  List<Object> get props => [eventsResponse, stats ?? ''];
}

class WebhooksError extends WebhooksState {
  final String message;
  
  const WebhooksError(this.message);
  
  @override
  List<Object> get props => [message];
}

class WebhookActionSuccess extends WebhooksState {
  final String message;
  
  const WebhookActionSuccess(this.message);
  
  @override
  List<Object> get props => [message];
}

// Bloc
class WebhooksBloc extends Bloc<WebhooksEvent, WebhooksState> {
  final WebhooksRemoteDataSource dataSource;
  
  WebhooksBloc({required this.dataSource}) : super(WebhooksInitial()) {
    on<WebhookEventsRequested>(_onWebhookEventsRequested);
    on<WebhookStatsRequested>(_onWebhookStatsRequested);
    on<WebhookEventRetryRequested>(_onWebhookEventRetryRequested);
    on<WebhookEventMarkFailedRequested>(_onWebhookEventMarkFailedRequested);
    on<WebhooksRefreshRequested>(_onWebhooksRefreshRequested);
  }
  
  Future<void> _onWebhookEventsRequested(
    WebhookEventsRequested event,
    Emitter<WebhooksState> emit,
  ) async {
    emit(WebhooksLoading());
    
    try {
      final eventsResponseModel = await dataSource.getWebhookEvents(
        page: event.page,
        limit: event.limit,
      );
      final eventsResponse = _convertEventsModelToEntity(eventsResponseModel);
      emit(WebhooksLoaded(eventsResponse));
    } catch (e) {
      emit(WebhooksError(e.toString()));
    }
  }
  
  Future<void> _onWebhookStatsRequested(
    WebhookStatsRequested event,
    Emitter<WebhooksState> emit,
  ) async {
    try {
      final statsModel = await dataSource.getWebhookStats(event.tenantId);
      final stats = _convertStatsModelToEntity(statsModel);
      if (state is WebhooksLoaded) {
        final currentState = state as WebhooksLoaded;
        emit(WebhooksLoaded(currentState.eventsResponse, stats: stats));
      }
    } catch (e) {
      emit(WebhooksError(e.toString()));
    }
  }
  
  Future<void> _onWebhookEventRetryRequested(
    WebhookEventRetryRequested event,
    Emitter<WebhooksState> emit,
  ) async {
    try {
      await dataSource.retryWebhookEvent(event.eventId);
      emit(const WebhookActionSuccess('Event retry initiated successfully'));
      
      // Refresh the events list
      add(const WebhookEventsRequested());
    } catch (e) {
      emit(WebhooksError(e.toString()));
    }
  }
  
  Future<void> _onWebhookEventMarkFailedRequested(
    WebhookEventMarkFailedRequested event,
    Emitter<WebhooksState> emit,
  ) async {
    try {
      await dataSource.markEventAsFailed(event.eventId);
      emit(const WebhookActionSuccess('Event marked as failed successfully'));
      
      // Refresh the events list
      add(const WebhookEventsRequested());
    } catch (e) {
      emit(WebhooksError(e.toString()));
    }
  }
  
  Future<void> _onWebhooksRefreshRequested(
    WebhooksRefreshRequested event,
    Emitter<WebhooksState> emit,
  ) async {
    try {
      final eventsResponseModel = await dataSource.getWebhookEvents();
      final eventsResponse = _convertEventsModelToEntity(eventsResponseModel);
      emit(WebhooksLoaded(eventsResponse));
    } catch (e) {
      emit(WebhooksError(e.toString()));
    }
  }
  
  WebhookEventsResponse _convertEventsModelToEntity(WebhookEventsResponseModel model) {
    return WebhookEventsResponse(
      events: model.events.map((e) => WebhookEvent(
        id: e.id,
        topic: e.topic,
        status: e.status,
        createdAt: e.createdAt,
        payload: e.payload,
        errorMessage: e.errorMessage,
        retryCount: e.retryCount,
      )).toList(),
      totalCount: model.totalCount,
      currentPage: model.currentPage,
      totalPages: model.totalPages,
    );
  }
  
  WebhookStats _convertStatsModelToEntity(WebhookStatsModel model) {
    return WebhookStats(
      totalEvents: model.totalEvents,
      processedEvents: model.processedEvents,
      failedEvents: model.failedEvents,
      pendingEvents: model.pendingEvents,
      successRate: model.successRate,
    );
  }
}
