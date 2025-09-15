import 'package:flutter/material.dart';
import 'package:xeno_flutter_frontend/core/theme/app_theme.dart';

class MetricsCards extends StatelessWidget {
  final int totalOrders;
  final double totalRevenue;
  final int totalCustomers;
  final int totalProducts;
  final double webhookSuccessRate;

  const MetricsCards({
    super.key,
    required this.totalOrders,
    required this.totalRevenue,
    required this.totalCustomers,
    required this.totalProducts,
    required this.webhookSuccessRate,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive grid columns
        int crossAxisCount;
        double childAspectRatio;
        
        if (constraints.maxWidth > 1200) {
          crossAxisCount = 4;
          childAspectRatio = 1.8;
        } else if (constraints.maxWidth > 900) {
          crossAxisCount = 3;
          childAspectRatio = 1.6;
        } else if (constraints.maxWidth > 600) {
          crossAxisCount = 2;
          childAspectRatio = 1.4;
        } else {
          crossAxisCount = 1;
          childAspectRatio = 2.0;
        }

        return GridView.count(
          crossAxisCount: crossAxisCount,
          childAspectRatio: childAspectRatio,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _MetricCard(
              title: 'Total Orders',
              value: totalOrders.toString(),
              icon: Icons.shopping_cart_outlined,
              color: const Color(0xFF3B82F6),
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF60A5FA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              trend: '12.5',
              trendUp: true,
              progress: 0.8,
            ),
            _MetricCard(
              title: 'Total Revenue',
              value: '\$${totalRevenue.toStringAsFixed(2)}',
              icon: Icons.attach_money_outlined,
              color: const Color(0xFF10B981),
              gradient: const LinearGradient(
                colors: [Color(0xFF10B981), Color(0xFF34D399)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              trend: '8.2',
              trendUp: true,
              progress: 0.7,
            ),
            _MetricCard(
              title: 'Total Customers',
              value: totalCustomers.toString(),
              icon: Icons.people_outlined,
              color: const Color(0xFF8B5CF6),
              gradient: const LinearGradient(
                colors: [Color(0xFF8B5CF6), Color(0xFFA78BFA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              trend: '15.3',
              trendUp: true,
              progress: 0.9,
            ),
            _MetricCard(
              title: 'Total Products',
              value: totalProducts.toString(),
              icon: Icons.inventory_outlined,
              color: const Color(0xFFF59E0B),
              gradient: const LinearGradient(
                colors: [Color(0xFFF59E0B), Color(0xFFFBBF24)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              trend: '5.7',
              trendUp: true,
              progress: 0.6,
            ),
            _MetricCard(
              title: 'Webhook Success Rate',
              value: webhookSuccessRate > 0
                  ? '${(webhookSuccessRate * 100).toStringAsFixed(1)}%'
                  : '0.0%',
              icon: Icons.webhook_outlined,
              color: webhookSuccessRate > 0.9 ? const Color(0xFF10B981) : const Color(0xFFEF4444),
              gradient: webhookSuccessRate > 0.9
                  ? const LinearGradient(
                      colors: [Color(0xFF10B981), Color(0xFF34D399)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : const LinearGradient(
                      colors: [Color(0xFFEF4444), Color(0xFFF87171)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
              trend: webhookSuccessRate > 0.9 ? '2.1' : '-5.2',
              trendUp: webhookSuccessRate > 0.9,
              progress: webhookSuccessRate > 0 ? webhookSuccessRate : 0.0,
            ),
          ],
        );
      },
    );
  }
}

class _MetricCard extends StatefulWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final LinearGradient gradient;
  final String trend;
  final bool trendUp;
  final double progress;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.gradient,
    required this.trend,
    required this.trendUp,
    required this.progress,
  });

  @override
  State<_MetricCard> createState() => _MetricCardState();
}

class _MetricCardState extends State<_MetricCard> {
  
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 12,
      shadowColor: widget.color.withOpacity(0.5),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: widget.color.withOpacity(0.3),
          border: Border.all(
            color: widget.color.withOpacity(0.9),
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header with icon and trend
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: widget.gradient,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: widget.color.withOpacity(0.5),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      widget.icon,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: widget.trendUp 
                          ? const Color(0xFF10B981).withOpacity(0.3)
                          : const Color(0xFFEF4444).withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: widget.trendUp 
                            ? const Color(0xFF10B981).withOpacity(0.5)
                            : const Color(0xFFEF4444).withOpacity(0.5),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          widget.trendUp ? Icons.trending_up : Icons.trending_down,
                          size: 14,
                          color: widget.trendUp 
                              ? const Color(0xFF10B981)
                              : const Color(0xFFEF4444),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          widget.trendUp ? '+${widget.trend}%' : '${widget.trend}%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: widget.trendUp 
                                ? const Color(0xFF10B981)
                                : const Color(0xFFEF4444),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              
              // Value
              Text(
                widget.value,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: widget.color,
                  letterSpacing: -0.5,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 2),
              
              // Title
              Text(
                widget.title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.neutral800,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 4),
              
              // Progress indicator
              Container(
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.neutral200,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: widget.progress,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: widget.gradient,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}