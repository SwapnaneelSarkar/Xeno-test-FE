import 'package:flutter/material.dart';
import 'package:xeno_flutter_frontend/features/health/domain/entities/health_response.dart';

class HealthStatusCards extends StatelessWidget {
  final HealthResponse health;
  
  const HealthStatusCards({super.key, required this.health});
  
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        _HealthCard(
          title: 'Database',
          health: health.database,
          icon: Icons.storage,
        ),
        _HealthCard(
          title: 'Memory',
          health: health.memory,
          icon: Icons.memory,
        ),
        _HealthCard(
          title: 'CPU',
          health: health.cpu,
          icon: Icons.developer_board,
        ),
        _HealthCard(
          title: 'Redis',
          health: health.redis,
          icon: Icons.cached,
        ),
        _HealthCard(
          title: 'Circuit Breaker',
          health: health.circuitBreaker,
          icon: Icons.electrical_services,
        ),
      ],
    );
  }
}

class _HealthCard extends StatelessWidget {
  final String title;
  final SystemHealth health;
  final IconData icon;
  
  const _HealthCard({
    required this.title,
    required this.health,
    required this.icon,
  });
  
  @override
  Widget build(BuildContext context) {
    final isHealthy = health.status.toLowerCase() == 'healthy';
    final color = isHealthy ? Colors.green : Colors.red;
    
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
                Icon(
                  isHealthy ? Icons.check_circle : Icons.error,
                  color: color,
                  size: 20,
                ),
              ],
            ),
            const Spacer(),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                health.status.toUpperCase(),
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (health.message != null) ...[
              const SizedBox(height: 8),
              Text(
                health.message!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
