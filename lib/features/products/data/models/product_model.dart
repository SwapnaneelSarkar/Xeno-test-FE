import 'package:json_annotation/json_annotation.dart';
import 'package:xeno_flutter_frontend/features/products/domain/entities/product.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.title,
    required super.vendor,
    required super.status,
    required super.price,
    required super.createdAt,
  });
  
  factory ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}

@JsonSerializable()
class ProductsResponseModel {
  final List<ProductModel> products;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  
  const ProductsResponseModel({
    required this.products,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
  });
  
  factory ProductsResponseModel.fromJson(Map<String, dynamic> json) => _$ProductsResponseModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$ProductsResponseModelToJson(this);
}
