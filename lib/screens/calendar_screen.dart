import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/models.dart';
import '../providers/app_state.dart';
import '../theme.dart';
import '../utils.dart';
import '../widgets.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focused = DateTime.now();
  DateTime _selected = DateTime.now();

  Future<void> _addReminder() async {
    final state = context.read<AppState>();
    final controller = TextEditingController();
    const suggestions = ['Dog food', 'Cat food', 'Vitamins', 'Cat litter'];

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Remind me on ${formatDate(_selected)}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'What to buy again?'),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                for (final s in suggestions)
                  ActionChip(label: Text(s), onPressed: () => controller.text = s),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isEmpty) return;
              state.addReminder(controller.text, _selected);
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final todays = state.remindersOn(_selected);

    return Scaffold(
      appBar: petAppBar('Restock Calendar'),
      body: Column(
        children: [
          TableCalendar<Reminder>(
            firstDay: DateTime.utc(2024, 1, 1),
            lastDay: DateTime.utc(2035, 12, 31),
            focusedDay: _focused,
            selectedDayPredicate: (d) => isSameDay(d, _selected),
            eventLoader: state.remindersOn,
            onDaySelected: (selected, focused) => setState(() {
              _selected = selected;
              _focused = focused;
            }),
            onPageChanged: (focused) => _focused = focused,
            headerStyle: const HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
            ),
            calendarStyle: CalendarStyle(
              selectedDecoration: const BoxDecoration(
                  color: AppColors.primary, shape: BoxShape.circle),
              todayDecoration: BoxDecoration(
                  color: AppColors.maroon.withAlpha(130), shape: BoxShape.circle),
              markerDecoration: const BoxDecoration(
                  color: AppColors.maroon, shape: BoxShape.circle),
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(formatDate(_selected),
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          Expanded(
            child: todays.isEmpty
                ? const EmptyState(
                    icon: Icons.event_available, message: 'No reminders on this day')
                : ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      for (final r in todays)
                        Card(
                          elevation: 0,
                          color: const Color(0xFFF7F7F7),
                          child: ListTile(
                            leading: const Icon(Icons.notifications_active_outlined,
                                color: AppColors.primary),
                            title: Text('Buy ${r.title}'),
                            trailing: IconButton(
                              tooltip: 'Delete',
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => context.read<AppState>().removeReminder(r),
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addReminder,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_alert),
        label: const Text('Add reminder'),
      ),
    );
  }
}
