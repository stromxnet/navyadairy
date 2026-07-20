import 'package:flutter/material.dart';
import 'models/models.dart';

class AppState extends ChangeNotifier {
  final List<Farmer> farmers = [
    Farmer(id: 'f1', name: 'Ramesh Patel'),
    Farmer(id: 'f2', name: 'Suresh Kumar'),
    Farmer(id: 'f3', name: 'Geeta Devi'),
    Farmer(id: 'f4', name: 'Anita Sharma'),
  ];

  final List<CollectionEntry> collections = [
    CollectionEntry(
      id: 'c1',
      farmerName: 'Ramesh Patel',
      shift: 'Morning',
      fat: 6.0,
      snf: 8.5,
      quantity: 18.5,
      rate: CollectionEntry.calcRate(6.0, 8.5),
      amount: CollectionEntry.calcRate(6.0, 8.5) * 18.5,
      date: DateTime.now(),
    ),
    CollectionEntry(
      id: 'c2',
      farmerName: 'Geeta Devi',
      shift: 'Morning',
      fat: 5.8,
      snf: 8.2,
      quantity: 9,
      rate: CollectionEntry.calcRate(5.8, 8.2),
      amount: CollectionEntry.calcRate(5.8, 8.2) * 9,
      date: DateTime.now(),
    ),
  ];

  final List<Customer> customers = [
    Customer(id: 'u1', name: 'Meena Kapoor', route: 'Route 2', dailyQty: 1.5, balanceDue: 620, phone: '9876500001'),
    Customer(id: 'u2', name: 'Anita Sharma', route: 'Route 1', dailyQty: 2, balanceDue: 0, phone: '9876500002'),
    Customer(id: 'u3', name: 'Rohit Verma', route: 'Route 3', dailyQty: 1, balanceDue: 340, phone: '9876500003'),
  ];

  final List<Invoice> invoices = [
    Invoice(id: 'i1', customerName: 'Meena Kapoor', period: 'Jul 1-15', amount: 620, status: InvoiceStatus.overdue),
    Invoice(id: 'i2', customerName: 'Rohit Verma', period: 'Jul 1-15', amount: 340, status: InvoiceStatus.due),
    Invoice(id: 'i3', customerName: 'Anita Sharma', period: 'Jul 1-15', amount: 780, status: InvoiceStatus.paid),
  ];

  final List<InventoryItem> inventory = [
    InventoryItem(id: 'p1', name: 'Ghee (500g)', quantity: 6, lowStockThreshold: 10),
    InventoryItem(id: 'p2', name: 'Paneer (250g)', quantity: 42, lowStockThreshold: 15),
    InventoryItem(id: 'p3', name: 'Curd (400g)', quantity: 8, lowStockThreshold: 10),
  ];

  final List<double> weeklyCollectionLiters = [265, 340, 190, 430, 310, 360, 290];

  double get todaysCollection =>
      collections.fold(0.0, (sum, c) => sum + c.quantity);

  double get pendingDues =>
      customers.fold(0.0, (sum, c) => sum + c.balanceDue);

  int get activeCustomers => customers.length;

  int get lowStockCount => inventory.where((i) => i.isLowStock).length;

  void addCollection(CollectionEntry entry) {
    collections.insert(0, entry);
    notifyListeners();
  }

  void markInvoicePaid(String invoiceId) {
    final invoice = invoices.firstWhere((i) => i.id == invoiceId);
    invoice.status = InvoiceStatus.paid;
    notifyListeners();
  }
}
