import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/app_state.dart';
import '../widgets.dart';

/// Reusable page that lists orders matching [filter] (used for History and
/// the To Pay / To Ship / To Receive pages).
class OrdersListScreen extends StatelessWidget {
  final String title;
  final bool Function(Order) filter;
  final String emptyMessage;
  final bool plain; // white app bar with back arrow

  const OrdersListScreen({
    super.key,
    required this.title,
    required this.filter,
    this.emptyMessage = 'No orders here yet',
    this.plain = false,
  });

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<AppState>().ordersWhere(filter);
    return Scaffold(
      appBar: plain ? plainAppBar(title) : petAppBar(title),
      body: orders.isEmpty
          ? EmptyState(icon: Icons.receipt_long_outlined, message: emptyMessage)
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [for (final o in orders) OrderCard(order: o)],
            ),
    );
  }
}
