import 'package:equatable/equatable.dart';

class HealthResponse extends Equatable {
  final String status;
  final int uptime;
  final SystemHealth database;
  final SystemHealth memory;
  final SystemHealth cpu;
  final SystemHealth redis;
  final SystemHealth circuitBreaker;
  final DateTime timestamp;
  
  const HealthResponse({
    required this.status,
    required this.uptime,
    required this.database,
    required this.memory,
    required this.cpu,
    required this.redis,
    required this.circuitBreaker,
    required this.timestamp,
  });
  
  @override
  List<Object> get props => [status, uptime, database, memory, cpu, redis, circuitBreaker, timestamp];
}

class SystemHealth extends Equatable {
  final String status;
  final String? message;
  final Map<String, dynamic>? details;
  
  const SystemHealth({
    required this.status,
    this.message,
    this.details,
  });
  
  @override
  List<Object?> get props => [status, message, details];
}

class ReadinessResponse extends Equatable {
  final String status;
  final List<ServiceCheck> services;
  final DateTime timestamp;
  
  const ReadinessResponse({
    required this.status,
    required this.services,
    required this.timestamp,
  });
  
  @override
  List<Object> get props => [status, services, timestamp];
}

class ServiceCheck extends Equatable {
  final String name;
  final String status;
  final String? message;
  final int responseTime;
  
  const ServiceCheck({
    required this.name,
    required this.status,
    this.message,
    required this.responseTime,
  });
  
  @override
  List<Object?> get props => [name, status, message, responseTime];
}

class LivenessResponse extends Equatable {
  final String status;
  final int uptime;
  final DateTime timestamp;
  
  const LivenessResponse({
    required this.status,
    required this.uptime,
    required this.timestamp,
  });
  
  @override
  List<Object> get props => [status, uptime, timestamp];
}
