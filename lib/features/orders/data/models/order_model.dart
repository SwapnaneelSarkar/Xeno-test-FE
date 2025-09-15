import 'package:json_annotation/json_annotation.dart';
import 'package:xeno_flutter_frontend/features/orders/domain/entities/order.dart';

part 'order_model.g.dart';

@JsonSerializable()
class OrderModel extends Order {
  @JsonKey(name: 'shopifyId')
  final String shopifyId;
  @JsonKey(name: 'totalPrice')
  final double totalPrice;
  @JsonKey(name: 'subtotalPrice')
  final double subtotalPrice;
  @JsonKey(name: 'taxPrice')
  final double taxPrice;
  @JsonKey(name: 'currency')
  final String currency;
  @JsonKey(name: 'financialStatus')
  final String financialStatus;
  @JsonKey(name: 'fulfillmentStatus')
  final String fulfillmentStatus;
  @JsonKey(name: 'customer')
  final Map<String, dynamic> customer;

  const OrderModel({
    required super.id,
    required super.orderNumber,
    required super.customerName,
    required super.customerEmail,
    required super.total,
    required super.status,
    required super.createdAt,
    required this.shopifyId,
    required this.totalPrice,
    required this.subtotalPrice,
    required this.taxPrice,
    required this.currency,
    required this.financialStatus,
    required this.fulfillmentStatus,
    required this.customer,
  });
  
  factory OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
}

@JsonSerializable()
class OrdersResponseModel {
  final List<OrderModel> orders;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  
  const OrdersResponseModel({
    required this.orders,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
  });
  
  factory OrdersResponseModel.fromJson(Map<String, dynamic> json) => _$OrdersResponseModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$OrdersResponseModelToJson(this);
}
