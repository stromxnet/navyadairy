import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../theme.dart';
import '../models/models.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});
  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  String? selectedFarmer;
  String shift = 'Morning';
  final fatController = TextEditingController(text: '6.0');
  final snfController = TextEditingController(text: '8.5');
  final qtyController = TextEditingController(text: '10');

  double get amount {
    final fat = double.tryParse(fatController.text) ?? 0;
    final snf = double.tryParse(snfController.text) ?? 0;
    final qty = double.tryParse(qtyController.text) ?? 0;
    return CollectionEntry.calcRate(fat, snf) * qty;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    selectedFarmer ??= state.farmers.first.name;

    return Scaffold(
      appBar: AppBar(title: const Text('New collection', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(14)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Farmer', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: selectedFarmer,
                    items: state.farmers.map((f) => DropdownMenuItem(value: f.name, child: Text(f.name))).toList(),
                    onChanged: (v) => setState(() => selectedFarmer = v),
                  ),
                  const SizedBox(height: 14),
                  const Text('Shift', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(child: _shiftButton('Morning')),
                      const SizedBox(width: 8),
                      Expanded(child: _shiftButton('Evening')),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Fat %', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                            const SizedBox(height: 6),
                            TextField(
                              controller: fatController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              onChanged: (_) => setState(() {}),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('SNF %', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                            const SizedBox(height: 6),
                            TextField(
                              controller: snfController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              onChanged: (_) => setState(() {}),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text('Quantity (L)', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: qtyController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 14),
                  const Divider(height: 1),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Amount payable', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                      Text('₹${amount.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final fat = double.tryParse(fatController.text) ?? 0;
                        final snf = double.tryParse(snfController.text) ?? 0;
                        final qty = double.tryParse(qtyController.text) ?? 0;
                        state.addCollection(CollectionEntry(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          farmerName: selectedFarmer!,
                          shift: shift,
                          fat: fat,
                          snf: snf,
                          quantity: qty,
                          rate: CollectionEntry.calcRate(fat, snf),
                          amount: amount,
                          date: DateTime.now(),
                        ));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Collection entry saved')),
                        );
                      },
                      child: const Text('Save entry'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text("Today's entries", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 10),
            ...state.collections.map((c) => Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text('${c.farmerName} · ${c.shift} · ${c.quantity} L', style: const TextStyle(fontSize: 13))),
                      Text('₹${c.amount.toStringAsFixed(0)}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _shiftButton(String label) {
    final isActive = shift == label;
    return OutlinedButton(
      onPressed: () => setState(() => shift = label),
      style: OutlinedButton.styleFrom(
        backgroundColor: isActive ? AppColors.primary : Colors.white,
        foregroundColor: isActive ? Colors.white : AppColors.textPrimary,
        side: BorderSide(color: isActive ? AppColors.primary : const Color(0xFFE0DED4)),
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
      child: Text(label),
    );
  }
}
