// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_metrics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardMetricsModel _$DashboardMetricsModelFromJson(
        Map<String, dynamic> json) =>
    DashboardMetricsModel(
      totalOrders: (json['totalOrders'] as num).toInt(),
      totalRevenue: (json['totalRevenue'] as num).toDouble(),
      totalCustomers: (json['totalCustomers'] as num).toInt(),
      totalProducts: (json['totalProducts'] as num).toInt(),
      webhookSuccessRate: (json['webhookSuccessRate'] as num).toDouble(),
      ordersByDay: (json['ordersByDay'] as List<dynamic>)
          .map((e) => OrdersByDayModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      topCustomers: (json['topCustomers'] as List<dynamic>)
          .map((e) => TopCustomerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DashboardMetricsModelToJson(
        DashboardMetricsModel instance) =>
    <String, dynamic>{
      'totalOrders': instance.totalOrders,
      'totalRevenue': instance.totalRevenue,
      'totalCustomers': instance.totalCustomers,
      'totalProducts': instance.totalProducts,
      'webhookSuccessRate': instance.webhookSuccessRate,
      'ordersByDay': instance.ordersByDay,
      'topCustomers': instance.topCustomers,
    };

OrdersByDayModel _$OrdersByDayModelFromJson(Map<String, dynamic> json) =>
    OrdersByDayModel(
      date: json['date'] as String,
      orders: (json['orders'] as num).toInt(),
    );

Map<String, dynamic> _$OrdersByDayModelToJson(OrdersByDayModel instance) =>
    <String, dynamic>{
      'date': instance.date,
      'orders': instance.orders,
    };

TopCustomerModel _$TopCustomerModelFromJson(Map<String, dynamic> json) =>
    TopCustomerModel(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      totalSpend: (json['totalSpend'] as num).toDouble(),
    );

Map<String, dynamic> _$TopCustomerModelToJson(TopCustomerModel instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'totalSpend': instance.totalSpend,
    };
