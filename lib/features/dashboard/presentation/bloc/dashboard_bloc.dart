import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:xeno_flutter_frontend/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/dashboard/data/models/dashboard_metrics_model.dart';
import 'package:xeno_flutter_frontend/features/dashboard/domain/entities/dashboard_metrics.dart';
import 'package:xeno_flutter_frontend/features/dashboard/presentation/bloc/dashboard_event.dart';
import 'package:xeno_flutter_frontend/features/dashboard/presentation/bloc/dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardRemoteDataSource dataSource;
  
  DashboardBloc({required this.dataSource}) : super(DashboardInitial()) {
    on<DashboardMetricsRequested>(_onDashboardMetricsRequested);
    on<DashboardRefreshRequested>(_onDashboardRefreshRequested);
  }
  
  Future<void> _onDashboardMetricsRequested(
    DashboardMetricsRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading());
    
    try {
      final metricsModel = await dataSource.getDashboardMetrics();
      final metrics = _convertModelToEntity(metricsModel);
      emit(DashboardLoaded(metrics));
    } catch (e) {
      emit(DashboardError(e.toString()));
    }
  }
  
  Future<void> _onDashboardRefreshRequested(
    DashboardRefreshRequested event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final metricsModel = await dataSource.getDashboardMetrics();
      final metrics = _convertModelToEntity(metricsModel);
      emit(DashboardLoaded(metrics));
    } catch (e) {
      emit(DashboardError(e.toString()));
    }
  }
  
  DashboardMetrics _convertModelToEntity(DashboardMetricsModel model) {
    return DashboardMetrics(
      totalOrders: model.totalOrders,
      totalRevenue: model.totalRevenue,
      totalCustomers: model.totalCustomers,
      totalProducts: model.totalProducts,
      webhookSuccessRate: model.webhookSuccessRate,
      ordersByDay: model.ordersByDay.map((e) => OrdersByDay(
        date: e.date,
        orders: e.orders,
      )).toList(),
      topCustomers: model.topCustomers.map((e) => TopCustomer(
        name: '${e.firstName} ${e.lastName}',
        email: e.email,
        totalSpent: e.totalSpend,
      )).toList(),
    );
  }
}
