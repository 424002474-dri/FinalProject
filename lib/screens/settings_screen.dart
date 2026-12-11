import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme.dart';
import '../widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _editName(BuildContext context) async {
    final state = context.read<AppState>();
    final controller = TextEditingController(text: state.name);
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Your name'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              state.updateName(controller.text);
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
    return Scaffold(
      appBar: petAppBar('Settings'),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Name'),
            subtitle: Text(state.name),
            trailing: const Icon(Icons.edit_outlined),
            onTap: () => _editName(context),
          ),
          ListTile(
            leading: const Icon(Icons.phone_outlined),
            title: const Text('Account'),
            subtitle: Text(state.contact),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About PetPal'),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'PetPal',
              applicationVersion: '1.0.0',
              children: const [
                Text('Pet food, toys, supplements and more, delivered to you.'),
              ],
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: AppColors.primary),
            title: const Text('Log out', style: TextStyle(color: AppColors.primary)),
            onTap: () {
              final s = context.read<AppState>();
              Navigator.of(context).popUntil((r) => r.isFirst);
              s.logout();
            },
          ),
        ],
      ),
    );
  }
}
