import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:xeno_flutter_frontend/core/di/injection_container.dart';
import 'package:xeno_flutter_frontend/features/webhooks/presentation/bloc/webhooks_bloc.dart';
import 'package:xeno_flutter_frontend/features/webhooks/presentation/widgets/webhook_stats_cards.dart';
import 'package:xeno_flutter_frontend/features/webhooks/domain/entities/webhook_event.dart';

class WebhookEventsPage extends StatelessWidget {
  const WebhookEventsPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<WebhooksBloc>()..add(const WebhookEventsRequested()),
      child: const WebhookEventsContent(),
    );
  }
}

class WebhookEventsContent extends StatelessWidget {
  const WebhookEventsContent({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: BlocListener<WebhooksBloc, WebhooksState>(
        listener: (context, state) {
          if (state is WebhookActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme.of(context).colorScheme.primary,
              ),
            );
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Webhook Events',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: () {
                    context.read<WebhooksBloc>().add(WebhooksRefreshRequested());
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Refresh'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            BlocBuilder<WebhooksBloc, WebhooksState>(
              builder: (context, state) {
                if (state is WebhooksLoaded && state.stats != null) {
                  return Column(
                    children: [
                      WebhookStatsCards(stats: state.stats!),
                      const SizedBox(height: 24),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            Expanded(
              child: Card(
                child: BlocBuilder<WebhooksBloc, WebhooksState>(
                  builder: (context, state) {
                    if (state is WebhooksLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    
                    if (state is WebhooksError) {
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
                              'Error loading webhook events',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 8),
                            Text(state.message),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: () {
                                context.read<WebhooksBloc>().add(const WebhookEventsRequested());
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    }
                    
                    if (state is WebhooksLoaded) {
                      return SingleChildScrollView(
                        child: PaginatedDataTable(
                          header: const Text('Webhook Events'),
                          columns: const [
                            DataColumn(label: Text('Topic')),
                            DataColumn(label: Text('Status')),
                            DataColumn(label: Text('Created')),
                            DataColumn(label: Text('Retry Count')),
                          ],
                          source: WebhookEventsDataSource(
                            state.eventsResponse.events,
                            context,
                          ),
                          rowsPerPage: 10,
                          showCheckboxColumn: false,
                        ),
                      );
                    }
                    
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WebhookEventsDataSource extends DataTableSource {
  final List<WebhookEvent> events;
  final BuildContext context;
  
  WebhookEventsDataSource(this.events, this.context);
  
  @override
  DataRow? getRow(int index) {
    if (index >= events.length) return null;
    
    final event = events[index];
    
    return DataRow(
      cells: [
        DataCell(Text(event.topic)),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getStatusColor(event.status).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              event.status,
              style: TextStyle(
                color: _getStatusColor(event.status),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        DataCell(Text(DateFormat('MMM dd, yyyy HH:mm').format(event.createdAt))),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: event.retryCount > 0 ? Colors.orange.withOpacity(0.1) : Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              event.retryCount.toString(),
              style: TextStyle(
                color: event.retryCount > 0 ? Colors.orange : Colors.green,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
  
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'processed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
  
  void _showMarkFailedDialog(BuildContext context, String eventId) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Mark Event as Failed'),
          content: const Text('Are you sure you want to mark this event as failed?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                context.read<WebhooksBloc>().add(WebhookEventMarkFailedRequested(eventId));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              child: const Text('Mark Failed'),
            ),
          ],
        );
      },
    );
  }
  
  void _showEventDetailsDialog(BuildContext context, dynamic event) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text('Event Details - ${event.topic}'),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DetailRow('ID', event.id),
                _DetailRow('Topic', event.topic),
                _DetailRow('Status', event.status),
                _DetailRow('Created', DateFormat('MMM dd, yyyy HH:mm:ss').format(event.createdAt)),
                _DetailRow('Retry Count', event.retryCount.toString()),
                if (event.errorMessage != null)
                  _DetailRow('Error', event.errorMessage!),
                if (event.payload != null) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Payload:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      event.payload.toString(),
                      style: const TextStyle(fontFamily: 'monospace'),
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
  
  @override
  bool get isRowCountApproximate => false;
  
  @override
  int get rowCount => events.length;
  
  @override
  int get selectedRowCount => 0;
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  
  const _DetailRow(this.label, this.value);
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
