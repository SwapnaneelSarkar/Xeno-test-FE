import 'package:json_annotation/json_annotation.dart';
import 'package:xeno_flutter_frontend/features/customers/domain/entities/customer.dart';

part 'customer_model.g.dart';

@JsonSerializable()
class CustomerModel extends Customer {
  const CustomerModel({
    required super.id,
    required super.name,
    required super.email,
    super.phone,
    required super.createdAt,
  });
  
  factory CustomerModel.fromJson(Map<String, dynamic> json) => _$CustomerModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$CustomerModelToJson(this);
}

@JsonSerializable()
class CustomersResponseModel {
  final List<CustomerModel> customers;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  
  const CustomersResponseModel({
    required this.customers,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
  });
  
  factory CustomersResponseModel.fromJson(Map<String, dynamic> json) => _$CustomersResponseModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$CustomersResponseModelToJson(this);
}
