import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/app_state.dart';
import '../theme.dart';
import '../utils.dart';
import '../widgets.dart';

/// Simple inbox: one message per order showing its current status.
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<AppState>().orders;
    return Scaffold(
      appBar: petAppBar('Messages'),
      body: orders.isEmpty
          ? const EmptyState(icon: Icons.chat_bubble_outline, message: 'No messages yet')
          : ListView.separated(
              itemCount: orders.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final o = orders[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary.withAlpha(30),
                    child: Icon(o.status.icon, color: AppColors.primary),
                  ),
                  title: Text('Order #${o.id}'),
                  subtitle: Text('Your order status is now: ${o.status.label}'),
                  trailing: Text(formatDate(o.date),
                      style: const TextStyle(color: AppColors.grey, fontSize: 11)),
                );
              },
            ),
    );
  }
}

