// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthResponseModel _$HealthResponseModelFromJson(Map<String, dynamic> json) =>
    HealthResponseModel(
      status: json['status'] as String,
      uptime: (json['uptime'] as num).toInt(),
      database:
          SystemHealthModel.fromJson(json['database'] as Map<String, dynamic>),
      memory:
          SystemHealthModel.fromJson(json['memory'] as Map<String, dynamic>),
      cpu: SystemHealthModel.fromJson(json['cpu'] as Map<String, dynamic>),
      redis: SystemHealthModel.fromJson(json['redis'] as Map<String, dynamic>),
      circuitBreaker: SystemHealthModel.fromJson(
          json['circuitBreaker'] as Map<String, dynamic>),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$HealthResponseModelToJson(
        HealthResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'uptime': instance.uptime,
      'database': instance.database,
      'memory': instance.memory,
      'cpu': instance.cpu,
      'redis': instance.redis,
      'circuitBreaker': instance.circuitBreaker,
      'timestamp': instance.timestamp.toIso8601String(),
    };

SystemHealthModel _$SystemHealthModelFromJson(Map<String, dynamic> json) =>
    SystemHealthModel(
      status: json['status'] as String,
      message: json['message'] as String?,
      details: json['details'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$SystemHealthModelToJson(SystemHealthModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'details': instance.details,
    };

ReadinessResponseModel _$ReadinessResponseModelFromJson(
        Map<String, dynamic> json) =>
    ReadinessResponseModel(
      status: json['status'] as String,
      services: (json['services'] as List<dynamic>)
          .map((e) => ServiceCheckModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$ReadinessResponseModelToJson(
        ReadinessResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'services': instance.services,
      'timestamp': instance.timestamp.toIso8601String(),
    };

ServiceCheckModel _$ServiceCheckModelFromJson(Map<String, dynamic> json) =>
    ServiceCheckModel(
      name: json['name'] as String,
      status: json['status'] as String,
      message: json['message'] as String?,
      responseTime: (json['responseTime'] as num).toInt(),
    );

Map<String, dynamic> _$ServiceCheckModelToJson(ServiceCheckModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'status': instance.status,
      'message': instance.message,
      'responseTime': instance.responseTime,
    };

LivenessResponseModel _$LivenessResponseModelFromJson(
        Map<String, dynamic> json) =>
    LivenessResponseModel(
      status: json['status'] as String,
      uptime: (json['uptime'] as num).toInt(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$LivenessResponseModelToJson(
        LivenessResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'uptime': instance.uptime,
      'timestamp': instance.timestamp.toIso8601String(),
    };
