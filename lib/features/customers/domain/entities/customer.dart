import 'package:equatable/equatable.dart';

class Customer extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final DateTime createdAt;
  
  const Customer({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.createdAt,
  });
  
  @override
  List<Object?> get props => [id, name, email, phone, createdAt];
}

class CustomersResponse extends Equatable {
  final List<Customer> customers;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  
  const CustomersResponse({
    required this.customers,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
  });
  
  @override
  List<Object> get props => [customers, totalCount, currentPage, totalPages];
}
