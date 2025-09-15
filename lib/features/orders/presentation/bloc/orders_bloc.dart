import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:xeno_flutter_frontend/features/orders/domain/entities/order.dart';
import 'package:xeno_flutter_frontend/features/orders/data/datasources/orders_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/orders/data/models/order_model.dart';

// Events
abstract class OrdersEvent extends Equatable {
  const OrdersEvent();
  
  @override
  List<Object> get props => [];
}

class OrdersRequested extends OrdersEvent {
  final int page;
  final int limit;
  
  const OrdersRequested({this.page = 1, this.limit = 20});
  
  @override
  List<Object> get props => [page, limit];
}

class OrdersRefreshRequested extends OrdersEvent {}

// States
abstract class OrdersState extends Equatable {
  const OrdersState();
  
  @override
  List<Object> get props => [];
}

class OrdersInitial extends OrdersState {}

class OrdersLoading extends OrdersState {}

class OrdersLoaded extends OrdersState {
  final OrdersResponse ordersResponse;
  
  const OrdersLoaded(this.ordersResponse);
  
  @override
  List<Object> get props => [ordersResponse];
}

class OrdersError extends OrdersState {
  final String message;
  
  const OrdersError(this.message);
  
  @override
  List<Object> get props => [message];
}

// Bloc
class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final OrdersRemoteDataSource dataSource;
  
  OrdersBloc({required this.dataSource}) : super(OrdersInitial()) {
    on<OrdersRequested>(_onOrdersRequested);
    on<OrdersRefreshRequested>(_onOrdersRefreshRequested);
  }
  
  Future<void> _onOrdersRequested(
    OrdersRequested event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrdersLoading());
    
    try {
      final ordersResponseModel = await dataSource.getOrders(
        page: event.page,
        limit: event.limit,
      );
      final ordersResponse = _convertModelToEntity(ordersResponseModel);
      emit(OrdersLoaded(ordersResponse));
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }
  
  Future<void> _onOrdersRefreshRequested(
    OrdersRefreshRequested event,
    Emitter<OrdersState> emit,
  ) async {
    try {
      final ordersResponseModel = await dataSource.getOrders();
      final ordersResponse = _convertModelToEntity(ordersResponseModel);
      emit(OrdersLoaded(ordersResponse));
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }
  
  OrdersResponse _convertModelToEntity(OrdersResponseModel model) {
    return OrdersResponse(
      orders: model.orders.map((e) => Order(
        id: e.id,
        orderNumber: e.orderNumber,
        customerName: e.customerName,
        customerEmail: e.customerEmail,
        total: e.total,
        status: e.status,
        createdAt: e.createdAt,
      )).toList(),
      totalCount: model.totalCount,
      currentPage: model.currentPage,
      totalPages: model.totalPages,
    );
  }
}
