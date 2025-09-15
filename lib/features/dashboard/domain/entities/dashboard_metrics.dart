import 'package:equatable/equatable.dart';

class DashboardMetrics extends Equatable {
  final int totalOrders;
  final double totalRevenue;
  final int totalCustomers;
  final int totalProducts;
  final double webhookSuccessRate;
  final List<OrdersByDay> ordersByDay;
  final List<TopCustomer> topCustomers;
  
  const DashboardMetrics({
    required this.totalOrders,
    required this.totalRevenue,
    required this.totalCustomers,
    required this.totalProducts,
    required this.webhookSuccessRate,
    required this.ordersByDay,
    required this.topCustomers,
  });
  
  @override
  List<Object> get props => [
    totalOrders,
    totalRevenue,
    totalCustomers,
    totalProducts,
    webhookSuccessRate,
    ordersByDay,
    topCustomers,
  ];
}

class OrdersByDay extends Equatable {
  final String date;
  final int orders;
  
  const OrdersByDay({
    required this.date,
    required this.orders,
  });
  
  @override
  List<Object> get props => [date, orders];
}

class TopCustomer extends Equatable {
  final String name;
  final String email;
  final double totalSpent;
  
  const TopCustomer({
    required this.name,
    required this.email,
    required this.totalSpent,
  });
  
  @override
  List<Object> get props => [name, email, totalSpent];
}
