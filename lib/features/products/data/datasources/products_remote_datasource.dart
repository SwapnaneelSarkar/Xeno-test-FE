import 'package:flutter/foundation.dart';
import 'package:xeno_flutter_frontend/core/network/api_service.dart';
import 'package:xeno_flutter_frontend/features/products/data/models/product_model.dart';

abstract class ProductsRemoteDataSource {
  Future<ProductsResponseModel> getProducts({int page = 1, int limit = 20});
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final ApiService apiService;
  
  ProductsRemoteDataSourceImpl(this.apiService);
  
  @override
  Future<ProductsResponseModel> getProducts({int page = 1, int limit = 20}) async {
    debugPrint('🛍️ PRODUCTS: Fetching products');
    debugPrint('   Page: $page');
    debugPrint('   Limit: $limit');
    
    final response = await apiService.get(
      '/api/shopify/products',
      requiresAuth: true,
      queryParams: {
        'page': page.toString(),
        'limit': limit.toString(),
      },
    );
    
    debugPrint('🛍️ PRODUCTS: Products response received');
    debugPrint('   Response keys: ${response.keys.toList()}');
    
    // Extract data from nested structure
    final data = response['data'] ?? {};
    final products = data['products'] ?? <dynamic>[];
    
    debugPrint('   Products count: ${products.length}');
    
    // Map products to match ProductModel structure
    final mappedProducts = products.map<Map<String, dynamic>>((product) {
      return {
        'id': product['id'] ?? '',
        'title': product['title'] ?? '',
        'vendor': product['vendor'] ?? '',
        'status': product['status'] ?? 'unknown',
        'price': (product['price'] ?? 0.0).toDouble(),
        'createdAt': product['createdAt'] ?? DateTime.now().toIso8601String(),
      };
    }).toList();
    
    // Ensure required fields exist with defaults
    final safeResponse = {
      'products': mappedProducts,
      'totalCount': data['totalCount'] ?? products.length,
      'currentPage': data['currentPage'] ?? page,
      'totalPages': data['totalPages'] ?? 1,
    };
    
    return ProductsResponseModel.fromJson(safeResponse);
  }
}
