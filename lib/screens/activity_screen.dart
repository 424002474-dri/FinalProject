import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/app_state.dart';
import '../widgets.dart';
import 'orders_list_screen.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final active = context
        .watch<AppState>()
        .ordersWhere((o) => o.status != OrderStatus.completed);

    return Column(
      children: [
        AppHeader(
          child: Row(
            children: [
              const Text('Activity',
                  style: TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrdersListScreen(
                      title: 'Active History',
                      filter: (o) => true,
                      plain: true,
                      emptyMessage: 'No orders yet',
                    ),
                  ),
                ),
                icon: const Icon(Icons.history, size: 18),
                label: const Text('History'),
              ),
            ],
          ),
        ),
        Expanded(
          child: active.isEmpty
              ? const EmptyState(
                  icon: Icons.receipt_long_outlined, message: 'No active orders yet')
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [for (final o in active) OrderCard(order: o)],
                ),
        ),
      ],
    );
  }
}
