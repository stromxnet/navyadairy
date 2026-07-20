import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import '../app_state.dart';
import '../theme.dart';
import '../widgets/metric_card.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final maxY = state.weeklyCollectionLiters.reduce((a, b) => a > b ? a : b) + 50;

    return Scaffold(
      appBar: AppBar(title: const Text('Reports', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: [
            const Text('Weekly collection (L)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 12),
            SizedBox(
              height: 140,
              child: BarChart(
                BarChartData(
                  maxY: maxY,
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) => Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(days[value.toInt()], style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                        ),
                      ),
                    ),
                  ),
                  barGroups: List.generate(state.weeklyCollectionLiters.length, (i) {
                    final isPeak = state.weeklyCollectionLiters[i] == state.weeklyCollectionLiters.reduce((a, b) => a > b ? a : b);
                    return BarChartGroupData(x: i, barRods: [
                      BarChartRodData(
                        toY: state.weeklyCollectionLiters[i],
                        color: isPeak ? AppColors.primary : AppColors.card,
                        width: 20,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                      ),
                    ]);
                  }),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Expanded(child: MetricCard(icon: Icons.arrow_upward, label: 'Revenue', value: '₹82,400')),
                const SizedBox(width: 10),
                const Expanded(child: MetricCard(icon: Icons.arrow_downward, label: 'Expenses', value: '₹31,150')),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Inventory', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 10),
            ...state.inventory.map((item) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(item.name, style: const TextStyle(fontSize: 13)),
                          Text(
                            item.isLowStock ? 'Low · ${item.quantity} units' : '${item.quantity} units',
                            style: TextStyle(
                              fontSize: 12,
                              color: item.isLowStock ? AppColors.warning : AppColors.textSecondary,
                              fontWeight: item.isLowStock ? FontWeight.w500 : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: (item.quantity / (item.lowStockThreshold * 4)).clamp(0.0, 1.0),
                          minHeight: 6,
                          backgroundColor: const Color(0xFFE0DED4),
                          color: item.isLowStock ? AppColors.warning : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
