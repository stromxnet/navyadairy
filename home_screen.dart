import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../app_state.dart';
import '../theme.dart';
import '../widgets/metric_card.dart';

class HomeScreen extends StatelessWidget {
  final void Function(int) onNavigate;
  const HomeScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final dateStr = DateFormat('EEEE, d MMMM').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
              child: const Icon(Icons.water_drop, color: AppColors.primaryDark, size: 18),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Navya Dairy', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: [
            Text(dateStr, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            const SizedBox(height: 14),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.5,
              children: [
                MetricCard(icon: Icons.water_drop_outlined, label: "Today's collection", value: '${state.todaysCollection.toStringAsFixed(1)} L'),
                MetricCard(icon: Icons.receipt_long_outlined, label: 'Pending dues', value: '₹${NumberFormat('#,##0').format(state.pendingDues)}'),
                MetricCard(icon: Icons.people_outline, label: 'Active customers', value: '${state.activeCustomers}'),
                MetricCard(
                  icon: Icons.warning_amber_outlined,
                  label: 'Low stock',
                  value: '${state.lowStockCount} items',
                  bgColor: AppColors.warningBg,
                  valueColor: AppColors.warning,
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Quick actions', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 10),
            Row(
              children: [
                _quickAction(Icons.add_circle_outline, 'Collect', () => onNavigate(1)),
                _quickAction(Icons.payments_outlined, 'New sale', () => onNavigate(3)),
                _quickAction(Icons.person_add_alt_outlined, 'Customer', () => onNavigate(2)),
                _quickAction(Icons.bar_chart_outlined, 'Reports', () => onNavigate(4)),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Recent activity', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 10),
            ...state.collections.take(3).map((c) => Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text('${c.farmerName} · ${c.shift} collection', style: const TextStyle(fontSize: 13))),
                      Text('${c.quantity} L', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _quickAction(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              Icon(icon, size: 22, color: AppColors.primary),
              const SizedBox(height: 4),
              Text(label, style: const TextStyle(fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }
}
