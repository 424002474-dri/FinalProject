import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/products.dart';
import '../models/models.dart';

class AppState extends ChangeNotifier {
  SharedPreferences? _prefs;

  bool loggedIn = false;
  String contact = ''; // phone number or social account label
  String name = 'Pet Lover';

  final Map<String, int> cart = {};
  final List<Order> orders = [];
  final List<Reminder> reminders = [];

  // ---------- Loading / saving ----------
  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    _prefs = p;
    name = p.getString('name') ?? 'Pet Lover';
    contact = p.getString('contact') ?? '';
    final until = p.getInt('rememberUntil') ?? 0;
    loggedIn = until > DateTime.now().millisecondsSinceEpoch;

    final rawOrders = p.getString('orders');
    if (rawOrders != null) {
      orders.addAll((jsonDecode(rawOrders) as List)
          .map((e) => Order.fromJson(e as Map<String, dynamic>)));
    }
    final rawReminders = p.getString('reminders');
    if (rawReminders != null) {
      reminders.addAll((jsonDecode(rawReminders) as List)
          .map((e) => Reminder.fromJson(e as Map<String, dynamic>)));
    }
  }

  void _saveOrders() =>
      _prefs?.setString('orders', jsonEncode(orders.map((o) => o.toJson()).toList()));

  void _saveReminders() => _prefs?.setString(
      'reminders', jsonEncode(reminders.map((r) => r.toJson()).toList()));

  // ---------- Login ----------
  void login(String contactLabel, {required bool remember}) {
    contact = contactLabel;
    loggedIn = true;
    _prefs?.setString('contact', contact);
    final until = remember
        ? DateTime.now().add(const Duration(days: 30)).millisecondsSinceEpoch
        : 0;
    _prefs?.setInt('rememberUntil', until);
    notifyListeners();
  }

  void logout() {
    loggedIn = false;
    cart.clear();
    _prefs?.setInt('rememberUntil', 0);
    notifyListeners();
  }

  void updateName(String newName) {
    name = newName.trim().isEmpty ? name : newName.trim();
    _prefs?.setString('name', name);
    notifyListeners();
  }

  // ---------- Cart ----------
  int get cartCount => cart.values.fold(0, (a, b) => a + b);

  double get cartTotal => cart.entries.fold<double>(0, (sum, e) {
        final p = productById(e.key);
        return p == null ? sum : sum + p.price * e.value;
      });

  void addToCart(Product p) {
    cart[p.id] = (cart[p.id] ?? 0) + 1;
    notifyListeners();
  }

  void removeFromCart(Product p) {
    final qty = cart[p.id] ?? 0;
    if (qty <= 1) {
      cart.remove(p.id);
    } else {
      cart[p.id] = qty - 1;
    }
    notifyListeners();
  }

  // ---------- Orders ----------
  void checkout() {
    if (cart.isEmpty) return;
    final items = <OrderItem>[];
    cart.forEach((id, qty) {
      final p = productById(id);
      if (p != null) {
        items.add(OrderItem(productId: p.id, name: p.name, price: p.price, qty: qty));
      }
    });
    final now = DateTime.now();
    orders.insert(
      0,
      Order(
        id: 'PP${now.millisecondsSinceEpoch % 100000}',
        items: items,
        date: now,
      ),
    );
    cart.clear();
    _saveOrders();
    notifyListeners();
  }

  void advanceOrder(Order o) {
    final next = o.status.next;
    if (next == null) return;
    o.status = next;
    _saveOrders();
    notifyListeners();
  }

  List<Order> ordersWhere(bool Function(Order) test) =>
      orders.where(test).toList();

  int countStatus(OrderStatus s) => orders.where((o) => o.status == s).length;

  // ---------- Reminders ----------
  List<Reminder> remindersOn(DateTime day) => reminders
      .where((r) =>
          r.date.year == day.year &&
          r.date.month == day.month &&
          r.date.day == day.day)
      .toList();

  Reminder? get nextReminder {
    final today = DateTime.now();
    final start = DateTime(today.year, today.month, today.day);
    final upcoming = reminders.where((r) => !r.date.isBefore(start)).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    return upcoming.isEmpty ? null : upcoming.first;
  }

  void addReminder(String title, DateTime date) {
    reminders.add(Reminder(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      date: DateTime(date.year, date.month, date.day),
    ));
    _saveReminders();
    notifyListeners();
  }

  void removeReminder(Reminder r) {
    reminders.removeWhere((x) => x.id == r.id);
    _saveReminders();
    notifyListeners();
  }
}
