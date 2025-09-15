import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:xeno_flutter_frontend/features/customers/domain/entities/customer.dart';
import 'package:xeno_flutter_frontend/features/customers/data/datasources/customers_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/customers/data/models/customer_model.dart';

// Events
abstract class CustomersEvent extends Equatable {
  const CustomersEvent();
  
  @override
  List<Object> get props => [];
}

class CustomersRequested extends CustomersEvent {
  final int page;
  final int limit;
  
  const CustomersRequested({this.page = 1, this.limit = 20});
  
  @override
  List<Object> get props => [page, limit];
}

class CustomersRefreshRequested extends CustomersEvent {}

// States
abstract class CustomersState extends Equatable {
  const CustomersState();
  
  @override
  List<Object> get props => [];
}

class CustomersInitial extends CustomersState {}

class CustomersLoading extends CustomersState {}

class CustomersLoaded extends CustomersState {
  final CustomersResponse customersResponse;
  
  const CustomersLoaded(this.customersResponse);
  
  @override
  List<Object> get props => [customersResponse];
}

class CustomersError extends CustomersState {
  final String message;
  
  const CustomersError(this.message);
  
  @override
  List<Object> get props => [message];
}

// Bloc
class CustomersBloc extends Bloc<CustomersEvent, CustomersState> {
  final CustomersRemoteDataSource dataSource;
  
  CustomersBloc({required this.dataSource}) : super(CustomersInitial()) {
    on<CustomersRequested>(_onCustomersRequested);
    on<CustomersRefreshRequested>(_onCustomersRefreshRequested);
  }
  
  Future<void> _onCustomersRequested(
    CustomersRequested event,
    Emitter<CustomersState> emit,
  ) async {
    emit(CustomersLoading());
    
    try {
      final customersResponseModel = await dataSource.getCustomers(
        page: event.page,
        limit: event.limit,
      );
      final customersResponse = _convertModelToEntity(customersResponseModel);
      emit(CustomersLoaded(customersResponse));
    } catch (e) {
      emit(CustomersError(e.toString()));
    }
  }
  
  Future<void> _onCustomersRefreshRequested(
    CustomersRefreshRequested event,
    Emitter<CustomersState> emit,
  ) async {
    try {
      final customersResponseModel = await dataSource.getCustomers();
      final customersResponse = _convertModelToEntity(customersResponseModel);
      emit(CustomersLoaded(customersResponse));
    } catch (e) {
      emit(CustomersError(e.toString()));
    }
  }
  
  CustomersResponse _convertModelToEntity(CustomersResponseModel model) {
    return CustomersResponse(
      customers: model.customers.map((e) => Customer(
        id: e.id,
        name: e.name,
        email: e.email,
        phone: e.phone,
        createdAt: e.createdAt,
      )).toList(),
      totalCount: model.totalCount,
      currentPage: model.currentPage,
      totalPages: model.totalPages,
    );
  }
}
