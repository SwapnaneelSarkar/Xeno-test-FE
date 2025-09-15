// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => OrderModel(
      id: json['id'] as String,
      orderNumber: json['orderNumber'] as String,
      customerName: json['customerName'] as String,
      customerEmail: json['customerEmail'] as String,
      total: (json['total'] as num).toDouble(),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      shopifyId: json['shopifyId'] as String,
      totalPrice: (json['totalPrice'] as num).toDouble(),
      subtotalPrice: (json['subtotalPrice'] as num).toDouble(),
      taxPrice: (json['taxPrice'] as num).toDouble(),
      currency: json['currency'] as String,
      financialStatus: json['financialStatus'] as String,
      fulfillmentStatus: json['fulfillmentStatus'] as String,
      customer: json['customer'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$OrderModelToJson(OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderNumber': instance.orderNumber,
      'customerName': instance.customerName,
      'customerEmail': instance.customerEmail,
      'total': instance.total,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'shopifyId': instance.shopifyId,
      'totalPrice': instance.totalPrice,
      'subtotalPrice': instance.subtotalPrice,
      'taxPrice': instance.taxPrice,
      'currency': instance.currency,
      'financialStatus': instance.financialStatus,
      'fulfillmentStatus': instance.fulfillmentStatus,
      'customer': instance.customer,
    };

OrdersResponseModel _$OrdersResponseModelFromJson(Map<String, dynamic> json) =>
    OrdersResponseModel(
      orders: (json['orders'] as List<dynamic>)
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCount: (json['totalCount'] as num).toInt(),
      currentPage: (json['currentPage'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$OrdersResponseModelToJson(
        OrdersResponseModel instance) =>
    <String, dynamic>{
      'orders': instance.orders,
      'totalCount': instance.totalCount,
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
    };
