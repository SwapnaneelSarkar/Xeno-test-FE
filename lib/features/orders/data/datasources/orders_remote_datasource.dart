import 'package:flutter/foundation.dart';
import 'package:xeno_flutter_frontend/core/network/api_service.dart';
import 'package:xeno_flutter_frontend/features/orders/data/models/order_model.dart';

abstract class OrdersRemoteDataSource {
  Future<OrdersResponseModel> getOrders({int page = 1, int limit = 20});
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final ApiService apiService;
  
  OrdersRemoteDataSourceImpl(this.apiService);
  
  @override
  Future<OrdersResponseModel> getOrders({int page = 1, int limit = 20}) async {
    debugPrint('🛒 ORDERS: Fetching orders');
    debugPrint('   Page: $page');
    debugPrint('   Limit: $limit');
    
    final response = await apiService.get(
      '/api/shopify/orders',
      requiresAuth: true,
      queryParams: {
        'page': page.toString(),
        'limit': limit.toString(),
      },
    );
    
    debugPrint('🛒 ORDERS: Orders response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    // Extract data from possible response shapes
    // Supported:
    // 1) { data: { orders: [...], totalCount, currentPage, totalPages }, pagination?: {...} }
    // 2) { data: [...], pagination: {...} }
    // 3) { orders: [...], pagination: {...} }
    // 4) { data: { data: [...], pagination: {...} } }
    final rawData = response['data'];
    List<dynamic> rawOrdersList = const [];
    Map<String, dynamic> paginationLike = {};
    int? totalCount;
    int? currentPageVal;
    int? totalPagesVal;

    if (rawData is Map<String, dynamic>) {
      // data object may contain orders array or nested data
      if (rawData['orders'] is List) {
        rawOrdersList = List<dynamic>.from(rawData['orders'] as List);
      } else if (rawData['data'] is List) {
        rawOrdersList = List<dynamic>.from(rawData['data'] as List);
      }
      // counts possibly present on data
      totalCount = (rawData['totalCount'] as num?)?.toInt();
      currentPageVal = (rawData['currentPage'] as num?)?.toInt();
      totalPagesVal = (rawData['totalPages'] as num?)?.toInt();
    } else if (rawData is List) {
      rawOrdersList = List<dynamic>.from(rawData);
    }

    // Also consider top-level keys
    if (rawOrdersList.isEmpty && response['orders'] is List) {
      rawOrdersList = List<dynamic>.from(response['orders'] as List);
    }
    if (response['pagination'] is Map<String, dynamic>) {
      paginationLike = Map<String, dynamic>.from(response['pagination']);
      totalCount ??= (paginationLike['totalItems'] as num?)?.toInt();
      currentPageVal ??= (paginationLike['currentPage'] as num?)?.toInt();
      totalPagesVal ??= (paginationLike['totalPages'] as num?)?.toInt();
    }

    debugPrint('   Orders count: ${rawOrdersList.length}');

    double _toDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    String _string(dynamic value) => value?.toString() ?? '';

    // Map orders to match OrderModel structure
    final mappedOrders = rawOrdersList.map<Map<String, dynamic>>((order) {
      final Map<String, dynamic> orderMap = Map<String, dynamic>.from(order as Map);
      final customer = (orderMap['customer'] is Map<String, dynamic>)
          ? orderMap['customer'] as Map<String, dynamic>
          : <String, dynamic>{};
      final firstName = _string(customer['firstName']);
      final lastName = _string(customer['lastName']);
      final createdAtIso = _string(orderMap['createdAt']).isNotEmpty
          ? _string(orderMap['createdAt'])
          : DateTime.now().toIso8601String();

      return {
        'id': _string(orderMap['id']),
        'orderNumber': _string(orderMap['orderNumber']),
        'customerName': (('$firstName $lastName').trim()).isNotEmpty
            ? ('$firstName $lastName').trim()
            : _string(orderMap['customerName']),
        'customerEmail': _string(customer['email'].toString().isNotEmpty ? customer['email'] : orderMap['email']),
        'total': _toDouble(orderMap['totalPrice'] ?? orderMap['total'] ?? orderMap['total_price']),
        'status': _string(orderMap['financialStatus'] ?? orderMap['status'] ?? 'unknown'),
        'createdAt': createdAtIso,
        'shopifyId': _string(orderMap['shopifyId']),
        'totalPrice': _toDouble(orderMap['totalPrice'] ?? orderMap['total']),
        'subtotalPrice': _toDouble(orderMap['subtotalPrice'] ?? orderMap['subtotal']),
        'taxPrice': _toDouble(orderMap['taxPrice'] ?? orderMap['tax']),
        'currency': _string(orderMap['currency'].toString().isNotEmpty ? orderMap['currency'] : 'USD'),
        'financialStatus': _string(orderMap['financialStatus'] ?? orderMap['status']),
        'fulfillmentStatus': _string(orderMap['fulfillmentStatus'] ?? orderMap['fulfillment_status'] ?? 'unknown'),
        'customer': customer,
      };
    }).toList();

    // Build a response compatible with OrdersResponseModel
    final safeResponse = {
      'orders': mappedOrders,
      'totalCount': totalCount ?? mappedOrders.length,
      'currentPage': currentPageVal ?? page,
      'totalPages': totalPagesVal ?? (paginationLike['totalPages'] ?? 1),
    };

    return OrdersResponseModel.fromJson(safeResponse);
  }
}
