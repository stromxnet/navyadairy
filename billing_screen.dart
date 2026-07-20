import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../app_state.dart';
import '../theme.dart';
import '../models/models.dart';
import '../widgets/metric_card.dart';
import '../widgets/status_badge.dart';

class BillingScreen extends StatelessWidget {
  const BillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final totalDue = state.invoices
        .where((i) => i.status != InvoiceStatus.paid)
        .fold(0.0, (sum, i) => sum + i.amount);
    final collected = state.invoices
        .where((i) => i.status == InvoiceStatus.paid)
        .fold(0.0, (sum, i) => sum + i.amount);

    return Scaffold(
      appBar: AppBar(title: const Text('Billing', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: [
            Row(
              children: [
                Expanded(child: MetricCard(icon: Icons.receipt_long_outlined, label: 'Total due', value: '₹${NumberFormat('#,##0').format(totalDue)}')),
                const SizedBox(width: 10),
                Expanded(child: MetricCard(icon: Icons.trending_up, label: 'Collected this month', value: '₹${NumberFormat('#,##0').format(collected)}')),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Invoices', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 10),
            ...state.invoices.map((inv) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(inv.customerName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                            Text(inv.period, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                      StatusBadge(status: inv.status),
                      const SizedBox(width: 8),
                      SizedBox(
                        height: 32,
                        child: ElevatedButton(
                          onPressed: inv.status == InvoiceStatus.paid ? null : () => state.markInvoicePaid(inv.id),
                          style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12), textStyle: const TextStyle(fontSize: 12)),
                          child: const Text('Collect'),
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
