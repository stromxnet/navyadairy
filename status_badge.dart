import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/models.dart';

class StatusBadge extends StatelessWidget {
  final InvoiceStatus status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    late Color bg;
    late Color fg;
    late String label;
    switch (status) {
      case InvoiceStatus.paid:
        bg = AppColors.successBg;
        fg = AppColors.success;
        label = 'Paid';
        break;
      case InvoiceStatus.due:
        bg = AppColors.warningBg;
        fg = AppColors.warning;
        label = 'Due';
        break;
      case InvoiceStatus.overdue:
        bg = AppColors.dangerBg;
        fg = AppColors.danger;
        label = 'Overdue';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(fontSize: 11, color: fg, fontWeight: FontWeight.w600)),
    );
  }
}
