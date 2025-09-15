import 'package:equatable/equatable.dart';

class Order extends Equatable {
  final String id;
  final String orderNumber;
  final String customerName;
  final String customerEmail;
  final double total;
  final String status;
  final DateTime createdAt;
  
  const Order({
    required this.id,
    required this.orderNumber,
    required this.customerName,
    required this.customerEmail,
    required this.total,
    required this.status,
    required this.createdAt,
  });
  
  @override
  List<Object> get props => [id, orderNumber, customerName, customerEmail, total, status, createdAt];
}

class OrdersResponse extends Equatable {
  final List<Order> orders;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  
  const OrdersResponse({
    required this.orders,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
  });
  
  @override
  List<Object> get props => [orders, totalCount, currentPage, totalPages];
}
