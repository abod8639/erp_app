
import 'package:erp_app/main.dart';
import 'package:flutter/material.dart';

class KPICard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String trend;
  final bool trendUp;

  const KPICard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.trend,
    required this.trendUp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2436),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.blue.shade400, size: 20),
              ),
              if (trend.isNotEmpty)
                Row(
                  children: [
                    Icon(Icons.trending_up, color: Colors.blue




.shade400, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      trend,
                      style: TextStyle(color: Colors.blue




.shade400, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
            ],
          ),
          const Spacer(),
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          // Simple Sparkline placeholder
          SizedBox(
            height: 30,
            width: double.infinity,
            child: CustomPaint(
              painter: SparklinePainter(color: Colors.blue.shade400),
            ),
          )
        ],
      ),
    );
  }
}
