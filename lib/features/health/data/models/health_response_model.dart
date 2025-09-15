import 'package:json_annotation/json_annotation.dart';
import 'package:xeno_flutter_frontend/features/health/domain/entities/health_response.dart';

part 'health_response_model.g.dart';

@JsonSerializable()
class HealthResponseModel {
  final String status;
  final int uptime;
  final SystemHealthModel database;
  final SystemHealthModel memory;
  final SystemHealthModel cpu;
  final SystemHealthModel redis;
  final SystemHealthModel circuitBreaker;
  final DateTime timestamp;
  
  const HealthResponseModel({
    required this.status,
    required this.uptime,
    required this.database,
    required this.memory,
    required this.cpu,
    required this.redis,
    required this.circuitBreaker,
    required this.timestamp,
  });
  
  factory HealthResponseModel.fromJson(Map<String, dynamic> json) => _$HealthResponseModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$HealthResponseModelToJson(this);
}

@JsonSerializable()
class SystemHealthModel {
  final String status;
  final String? message;
  final Map<String, dynamic>? details;
  
  const SystemHealthModel({
    required this.status,
    this.message,
    this.details,
  });
  
  factory SystemHealthModel.fromJson(Map<String, dynamic> json) => _$SystemHealthModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$SystemHealthModelToJson(this);
}

@JsonSerializable()
class ReadinessResponseModel {
  final String status;
  final List<ServiceCheckModel> services;
  final DateTime timestamp;
  
  const ReadinessResponseModel({
    required this.status,
    required this.services,
    required this.timestamp,
  });
  
  factory ReadinessResponseModel.fromJson(Map<String, dynamic> json) => _$ReadinessResponseModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$ReadinessResponseModelToJson(this);
}

@JsonSerializable()
class ServiceCheckModel {
  final String name;
  final String status;
  final String? message;
  final int responseTime;
  
  const ServiceCheckModel({
    required this.name,
    required this.status,
    this.message,
    required this.responseTime,
  });
  
  factory ServiceCheckModel.fromJson(Map<String, dynamic> json) => _$ServiceCheckModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$ServiceCheckModelToJson(this);
}

@JsonSerializable()
class LivenessResponseModel {
  final String status;
  final int uptime;
  final DateTime timestamp;
  
  const LivenessResponseModel({
    required this.status,
    required this.uptime,
    required this.timestamp,
  });
  
  factory LivenessResponseModel.fromJson(Map<String, dynamic> json) => _$LivenessResponseModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$LivenessResponseModelToJson(this);
}
