import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/app_state.dart';
import '../theme.dart';
import '../utils.dart';
import '../widgets.dart';
import 'calendar_screen.dart';
import 'messages_screen.dart';
import 'orders_list_screen.dart';
import 'settings_screen.dart';

class MeScreen extends StatelessWidget {
  const MeScreen({super.key});

  void _open(BuildContext context, Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final next = state.nextReminder;

    Widget ordersTile(OrderStatus s) => _PanelTile(
          icon: s.icon,
          label: s.label,
          count: state.countStatus(s),
          onTap: () => _open(
            context,
            OrdersListScreen(
              title: s.label,
              filter: (o) => o.status == s,
              emptyMessage: 'No orders under ${s.label}',
            ),
          ),
        );

    return Column(
      children: [
        // Top row: avatar + name, then settings, cart and messages icons
        Container(
          color: Colors.white,
          padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 12, 8, 12),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xFFD9D9D9),
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(state.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text(state.contact,
                        style: const TextStyle(color: AppColors.grey, fontSize: 12)),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Settings',
                onPressed: () => _open(context, const SettingsScreen()),
                icon: const Icon(Icons.settings_outlined, color: AppColors.primary),
              ),
              const CartButton(color: AppColors.primary),
              IconButton(
                tooltip: 'Messages',
                onPressed: () => _open(context, const MessagesScreen()),
                icon: const Icon(Icons.chat_bubble_outline, color: AppColors.primary),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Gray panel: To pay, To ship, To receive, Calendar
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6E6E6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ordersTile(OrderStatus.toPay),
                    ordersTile(OrderStatus.toShip),
                    ordersTile(OrderStatus.toReceive),
                    _PanelTile(
                      icon: Icons.calendar_month_outlined,
                      label: 'Calendar',
                      onTap: () => _open(context, const CalendarScreen()),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 0,
                color: const Color(0xFFF7F7F7),
                child: ListTile(
                  leading: const Icon(Icons.notifications_active_outlined,
                      color: AppColors.primary),
                  title: const Text('Next restock reminder'),
                  subtitle: Text(next == null
                      ? 'No reminders yet. Open Calendar to add one.'
                      : '${next.title} on ${formatDate(next.date)}'),
                  onTap: () => _open(context, const CalendarScreen()),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PanelTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;
  final VoidCallback onTap;
  const _PanelTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.count = 0,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          children: [
            Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: Icon(icon, size: 28, color: AppColors.primary),
            ),
            const SizedBox(height: 6),
            Text(label,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
