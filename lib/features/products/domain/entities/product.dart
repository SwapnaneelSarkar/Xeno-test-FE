import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String title;
  final String vendor;
  final String status;
  final double price;
  final DateTime createdAt;
  
  const Product({
    required this.id,
    required this.title,
    required this.vendor,
    required this.status,
    required this.price,
    required this.createdAt,
  });
  
  @override
  List<Object> get props => [id, title, vendor, status, price, createdAt];
}

class ProductsResponse extends Equatable {
  final List<Product> products;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  
  const ProductsResponse({
    required this.products,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
  });
  
  @override
  List<Object> get props => [products, totalCount, currentPage, totalPages];
}
