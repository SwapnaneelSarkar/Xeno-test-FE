import 'package:equatable/equatable.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();
  
  @override
  List<Object> get props => [];
}

class DashboardMetricsRequested extends DashboardEvent {}

class DashboardRefreshRequested extends DashboardEvent {}
