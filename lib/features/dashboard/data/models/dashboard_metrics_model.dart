import 'package:json_annotation/json_annotation.dart';

part 'dashboard_metrics_model.g.dart';

@JsonSerializable()
class DashboardMetricsModel {
  final int totalOrders;
  final double totalRevenue;
  final int totalCustomers;
  final int totalProducts;
  final double webhookSuccessRate;
  final List<OrdersByDayModel> ordersByDay;
  final List<TopCustomerModel> topCustomers;
  
  const DashboardMetricsModel({
    required this.totalOrders,
    required this.totalRevenue,
    required this.totalCustomers,
    required this.totalProducts,
    required this.webhookSuccessRate,
    required this.ordersByDay,
    required this.topCustomers,
  });
  
  factory DashboardMetricsModel.fromJson(Map<String, dynamic> json) => _$DashboardMetricsModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$DashboardMetricsModelToJson(this);
}

@JsonSerializable()
class OrdersByDayModel {
  final String date;
  final int orders;
  
  const OrdersByDayModel({
    required this.date,
    required this.orders,
  });
  
  factory OrdersByDayModel.fromJson(Map<String, dynamic> json) => _$OrdersByDayModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$OrdersByDayModelToJson(this);
}

@JsonSerializable()
class TopCustomerModel {
  final String firstName;
  final String lastName;
  final String email;
  final double totalSpend;
  
  const TopCustomerModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.totalSpend,
  });
  
  factory TopCustomerModel.fromJson(Map<String, dynamic> json) => _$TopCustomerModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$TopCustomerModelToJson(this);
}
