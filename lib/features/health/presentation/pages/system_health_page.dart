import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:xeno_flutter_frontend/core/di/injection_container.dart';
import 'package:xeno_flutter_frontend/features/health/presentation/bloc/health_bloc.dart';
import 'package:xeno_flutter_frontend/features/health/presentation/widgets/health_status_cards.dart';
import 'package:xeno_flutter_frontend/features/health/presentation/widgets/service_checks_list.dart';
import 'package:xeno_flutter_frontend/features/health/presentation/widgets/system_overview_card.dart';

class SystemHealthPage extends StatelessWidget {
  const SystemHealthPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HealthBloc>()..add(HealthRefreshRequested()),
      child: const SystemHealthContent(),
    );
  }
}

class SystemHealthContent extends StatelessWidget {
  const SystemHealthContent({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'System Health',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<HealthBloc>().add(HealthRefreshRequested());
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Refresh'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: BlocBuilder<HealthBloc, HealthState>(
              builder: (context, state) {
                if (state is HealthLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                if (state is HealthError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error loading system health',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(state.message),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            context.read<HealthBloc>().add(HealthRefreshRequested());
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }
                
                if (state is HealthLoaded) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<HealthBloc>().add(HealthRefreshRequested());
                    },
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (state.health != null) ...[
                            SystemOverviewCard(health: state.health!),
                            const SizedBox(height: 24),
                            HealthStatusCards(health: state.health!),
                            const SizedBox(height: 24),
                          ],
                          if (state.readiness != null) ...[
                            ServiceChecksList(readiness: state.readiness!),
                            const SizedBox(height: 24),
                          ],
                          if (state.liveness != null)
                            _LivenessCard(liveness: state.liveness!),
                        ],
                      ),
                    ),
                  );
                }
                
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LivenessCard extends StatelessWidget {
  final dynamic liveness;
  
  const _LivenessCard({required this.liveness});
  
  @override
  Widget build(BuildContext context) {
    final uptimeHours = (liveness.uptime / 3600).floor();
    final uptimeMinutes = ((liveness.uptime % 3600) / 60).floor();
    final uptimeSeconds = liveness.uptime % 60;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.favorite,
                  color: liveness.status == 'healthy' ? Colors.green : Colors.red,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  'Liveness Check',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: liveness.status == 'healthy' 
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    liveness.status.toUpperCase(),
                    style: TextStyle(
                      color: liveness.status == 'healthy' ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Uptime',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${uptimeHours}h ${uptimeMinutes}m ${uptimeSeconds}s',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Last Check',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        DateFormat('MMM dd, yyyy HH:mm:ss').format(liveness.timestamp),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
