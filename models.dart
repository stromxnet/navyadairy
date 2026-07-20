class Farmer {
  final String id;
  final String name;
  Farmer({required this.id, required this.name});
}

class CollectionEntry {
  final String id;
  final String farmerName;
  final String shift; // Morning / Evening
  final double fat;
  final double snf;
  final double quantity;
  final double rate;
  final double amount;
  final DateTime date;

  CollectionEntry({
    required this.id,
    required this.farmerName,
    required this.shift,
    required this.fat,
    required this.snf,
    required this.quantity,
    required this.rate,
    required this.amount,
    required this.date,
  });

  static double calcRate(double fat, double snf) => (fat * 4.2) + (snf * 2.1);
}

class Customer {
  final String id;
  final String name;
  final String route;
  final double dailyQty;
  double balanceDue;
  final String phone;

  Customer({
    required this.id,
    required this.name,
    required this.route,
    required this.dailyQty,
    required this.balanceDue,
    required this.phone,
  });
}

enum InvoiceStatus { paid, due, overdue }

class Invoice {
  final String id;
  final String customerName;
  final String period;
  final double amount;
  InvoiceStatus status;

  Invoice({
    required this.id,
    required this.customerName,
    required this.period,
    required this.amount,
    required this.status,
  });
}

class InventoryItem {
  final String id;
  final String name;
  final int quantity;
  final int lowStockThreshold;

  InventoryItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.lowStockThreshold,
  });

  bool get isLowStock => quantity <= lowStockThreshold;
}
