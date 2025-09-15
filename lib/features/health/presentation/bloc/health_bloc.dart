import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:xeno_flutter_frontend/features/health/domain/entities/health_response.dart';
import 'package:xeno_flutter_frontend/features/health/data/datasources/health_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/health/data/models/health_response_model.dart';

// Events
abstract class HealthEvent extends Equatable {
  const HealthEvent();
  
  @override
  List<Object> get props => [];
}

class HealthCheckRequested extends HealthEvent {}

class ReadinessCheckRequested extends HealthEvent {}

class LivenessCheckRequested extends HealthEvent {}

class HealthRefreshRequested extends HealthEvent {}

// States
abstract class HealthState extends Equatable {
  const HealthState();
  
  @override
  List<Object> get props => [];
}

class HealthInitial extends HealthState {}

class HealthLoading extends HealthState {}

class HealthLoaded extends HealthState {
  final HealthResponse? health;
  final ReadinessResponse? readiness;
  final LivenessResponse? liveness;
  
  const HealthLoaded({
    this.health,
    this.readiness,
    this.liveness,
  });
  
  @override
  List<Object> get props => [health ?? '', readiness ?? '', liveness ?? ''];
}

class HealthError extends HealthState {
  final String message;
  
  const HealthError(this.message);
  
  @override
  List<Object> get props => [message];
}

// Bloc
class HealthBloc extends Bloc<HealthEvent, HealthState> {
  final HealthRemoteDataSource dataSource;
  
  HealthBloc({required this.dataSource}) : super(HealthInitial()) {
    on<HealthCheckRequested>(_onHealthCheckRequested);
    on<ReadinessCheckRequested>(_onReadinessCheckRequested);
    on<LivenessCheckRequested>(_onLivenessCheckRequested);
    on<HealthRefreshRequested>(_onHealthRefreshRequested);
  }
  
  Future<void> _onHealthCheckRequested(
    HealthCheckRequested event,
    Emitter<HealthState> emit,
  ) async {
    emit(HealthLoading());
    
    try {
      final healthModel = await dataSource.getHealth();
      final health = _convertHealthModelToEntity(healthModel);
      emit(HealthLoaded(health: health));
    } catch (e) {
      emit(HealthError(e.toString()));
    }
  }
  
  Future<void> _onReadinessCheckRequested(
    ReadinessCheckRequested event,
    Emitter<HealthState> emit,
  ) async {
    try {
      final readinessModel = await dataSource.getReadiness();
      final readiness = _convertReadinessModelToEntity(readinessModel);
      if (state is HealthLoaded) {
        final currentState = state as HealthLoaded;
        emit(HealthLoaded(
          health: currentState.health,
          readiness: readiness,
          liveness: currentState.liveness,
        ));
      } else {
        emit(HealthLoaded(readiness: readiness));
      }
    } catch (e) {
      emit(HealthError(e.toString()));
    }
  }
  
  Future<void> _onLivenessCheckRequested(
    LivenessCheckRequested event,
    Emitter<HealthState> emit,
  ) async {
    try {
      final livenessModel = await dataSource.getLiveness();
      final liveness = _convertLivenessModelToEntity(livenessModel);
      if (state is HealthLoaded) {
        final currentState = state as HealthLoaded;
        emit(HealthLoaded(
          health: currentState.health,
          readiness: currentState.readiness,
          liveness: liveness,
        ));
      } else {
        emit(HealthLoaded(liveness: liveness));
      }
    } catch (e) {
      emit(HealthError(e.toString()));
    }
  }
  
  Future<void> _onHealthRefreshRequested(
    HealthRefreshRequested event,
    Emitter<HealthState> emit,
  ) async {
    emit(HealthLoading());
    
    try {
      final healthModel = await dataSource.getHealth();
      final readinessModel = await dataSource.getReadiness();
      final livenessModel = await dataSource.getLiveness();
      
      final health = _convertHealthModelToEntity(healthModel);
      final readiness = _convertReadinessModelToEntity(readinessModel);
      final liveness = _convertLivenessModelToEntity(livenessModel);
      
      emit(HealthLoaded(
        health: health,
        readiness: readiness,
        liveness: liveness,
      ));
    } catch (e) {
      emit(HealthError(e.toString()));
    }
  }
  
  HealthResponse _convertHealthModelToEntity(HealthResponseModel model) {
    return HealthResponse(
      status: model.status,
      uptime: model.uptime,
      database: SystemHealth(
        status: model.database.status,
        message: model.database.message,
        details: model.database.details,
      ),
      memory: SystemHealth(
        status: model.memory.status,
        message: model.memory.message,
        details: model.memory.details,
      ),
      cpu: SystemHealth(
        status: model.cpu.status,
        message: model.cpu.message,
        details: model.cpu.details,
      ),
      redis: SystemHealth(
        status: model.redis.status,
        message: model.redis.message,
        details: model.redis.details,
      ),
      circuitBreaker: SystemHealth(
        status: model.circuitBreaker.status,
        message: model.circuitBreaker.message,
        details: model.circuitBreaker.details,
      ),
      timestamp: model.timestamp,
    );
  }
  
  ReadinessResponse _convertReadinessModelToEntity(ReadinessResponseModel model) {
    return ReadinessResponse(
      status: model.status,
      services: model.services.map((e) => ServiceCheck(
        name: e.name,
        status: e.status,
        message: e.message,
        responseTime: e.responseTime,
      )).toList(),
      timestamp: model.timestamp,
    );
  }
  
  LivenessResponse _convertLivenessModelToEntity(LivenessResponseModel model) {
    return LivenessResponse(
      status: model.status,
      uptime: model.uptime,
      timestamp: model.timestamp,
    );
  }
}
