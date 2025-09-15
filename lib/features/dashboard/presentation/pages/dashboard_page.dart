import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:xeno_flutter_frontend/core/di/injection_container.dart';
import 'package:xeno_flutter_frontend/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:xeno_flutter_frontend/features/dashboard/presentation/bloc/dashboard_event.dart';
import 'package:xeno_flutter_frontend/features/dashboard/presentation/widgets/dashboard_content.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DashboardBloc>()..add(DashboardMetricsRequested()),
      child: const DashboardContent(),
    );
  }
}
