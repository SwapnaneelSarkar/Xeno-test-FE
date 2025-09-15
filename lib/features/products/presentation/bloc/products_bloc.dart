import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:xeno_flutter_frontend/features/products/domain/entities/product.dart';
import 'package:xeno_flutter_frontend/features/products/data/datasources/products_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/products/data/models/product_model.dart';

// Events
abstract class ProductsEvent extends Equatable {
  const ProductsEvent();
  
  @override
  List<Object> get props => [];
}

class ProductsRequested extends ProductsEvent {
  final int page;
  final int limit;
  
  const ProductsRequested({this.page = 1, this.limit = 20});
  
  @override
  List<Object> get props => [page, limit];
}

class ProductsRefreshRequested extends ProductsEvent {}

// States
abstract class ProductsState extends Equatable {
  const ProductsState();
  
  @override
  List<Object> get props => [];
}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final ProductsResponse productsResponse;
  
  const ProductsLoaded(this.productsResponse);
  
  @override
  List<Object> get props => [productsResponse];
}

class ProductsError extends ProductsState {
  final String message;
  
  const ProductsError(this.message);
  
  @override
  List<Object> get props => [message];
}

// Bloc
class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final ProductsRemoteDataSource dataSource;
  
  ProductsBloc({required this.dataSource}) : super(ProductsInitial()) {
    on<ProductsRequested>(_onProductsRequested);
    on<ProductsRefreshRequested>(_onProductsRefreshRequested);
  }
  
  Future<void> _onProductsRequested(
    ProductsRequested event,
    Emitter<ProductsState> emit,
  ) async {
    emit(ProductsLoading());
    
    try {
      final productsResponseModel = await dataSource.getProducts(
        page: event.page,
        limit: event.limit,
      );
      final productsResponse = _convertModelToEntity(productsResponseModel);
      emit(ProductsLoaded(productsResponse));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
  
  Future<void> _onProductsRefreshRequested(
    ProductsRefreshRequested event,
    Emitter<ProductsState> emit,
  ) async {
    try {
      final productsResponseModel = await dataSource.getProducts();
      final productsResponse = _convertModelToEntity(productsResponseModel);
      emit(ProductsLoaded(productsResponse));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
  
  ProductsResponse _convertModelToEntity(ProductsResponseModel model) {
    return ProductsResponse(
      products: model.products.map((e) => Product(
        id: e.id,
        title: e.title,
        vendor: e.vendor,
        status: e.status,
        price: e.price,
        createdAt: e.createdAt,
      )).toList(),
      totalCount: model.totalCount,
      currentPage: model.currentPage,
      totalPages: model.totalPages,
    );
  }
}
