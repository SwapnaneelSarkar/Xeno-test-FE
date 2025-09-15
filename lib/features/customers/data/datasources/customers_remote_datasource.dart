import 'package:flutter/foundation.dart';
import 'package:xeno_flutter_frontend/core/network/api_service.dart';
import 'package:xeno_flutter_frontend/features/customers/data/models/customer_model.dart';

abstract class CustomersRemoteDataSource {
  Future<CustomersResponseModel> getCustomers({int page = 1, int limit = 20});
}

class CustomersRemoteDataSourceImpl implements CustomersRemoteDataSource {
  final ApiService apiService;
  
  CustomersRemoteDataSourceImpl(this.apiService);
  
  @override
  Future<CustomersResponseModel> getCustomers({int page = 1, int limit = 20}) async {
    debugPrint('👥 CUSTOMERS: Fetching customers');
    debugPrint('   Page: $page');
    debugPrint('   Limit: $limit');
    
    final response = await apiService.get(
      '/api/shopify/customers',
      requiresAuth: true,
      queryParams: {
        'page': page.toString(),
        'limit': limit.toString(),
      },
    );
    
    debugPrint('👥 CUSTOMERS: Customers response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    // Extract data from nested structure
    final data = response['data'] ?? {};
    final customers = data['customers'] ?? <dynamic>[];
    
    debugPrint('   Customers count: ${customers.length}');
    
    // Map customers to match CustomerModel structure
    final mappedCustomers = customers.map<Map<String, dynamic>>((customer) {
      return {
        'id': customer['id'] ?? '',
        'name': '${customer['firstName'] ?? ''} ${customer['lastName'] ?? ''}'.trim(),
        'email': customer['email'] ?? '',
        'phone': customer['phone'] ?? '',
        'createdAt': customer['createdAt'] ?? DateTime.now().toIso8601String(),
      };
    }).toList();
    
    // Ensure required fields exist with defaults
    final safeResponse = {
      'customers': mappedCustomers,
      'totalCount': data['totalCount'] ?? customers.length,
      'currentPage': data['currentPage'] ?? page,
      'totalPages': data['totalPages'] ?? 1,
    };
    
    return CustomersResponseModel.fromJson(safeResponse);
  }
}
