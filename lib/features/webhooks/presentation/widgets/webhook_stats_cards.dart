import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:xeno_flutter_frontend/features/webhooks/domain/entities/webhook_event.dart';

class WebhookStatsCards extends StatelessWidget {
  final WebhookStats stats;
  
  const WebhookStatsCards({super.key, required this.stats});
  
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _StatsCard(
          title: 'Total Events',
          value: NumberFormat('#,###').format(stats.totalEvents),
          icon: Icons.webhook,
          color: Colors.blue,
        ),
        _StatsCard(
          title: 'Processed',
          value: NumberFormat('#,###').format(stats.processedEvents),
          icon: Icons.check_circle,
          color: Colors.green,
        ),
        _StatsCard(
          title: 'Failed',
          value: NumberFormat('#,###').format(stats.failedEvents),
          icon: Icons.error,
          color: Colors.red,
        ),
        _StatsCard(
          title: 'Pending',
          value: NumberFormat('#,###').format(stats.pendingEvents),
          icon: Icons.pending,
          color: Colors.orange,
        ),
        _StatsCard(
          title: 'Success Rate',
          value: '${(stats.successRate * 100).toStringAsFixed(1)}%',
          icon: Icons.trending_up,
          color: stats.successRate > 0.9 ? Colors.green : Colors.red,
        ),
      ],
    );
  }
}

class _StatsCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  
  const _StatsCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: color,
                  size: 24,
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 16,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
