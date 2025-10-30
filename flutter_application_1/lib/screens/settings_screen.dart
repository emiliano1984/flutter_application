import 'package:flutter/material.dart';
import '../utils/preferences_utils.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;

  @override
  void initState() {
    super.initState();
    // Load saved preferences if needed (example placeholder)
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SwitchListTile(
            title: const Text('Notificaciones'),
            value: _notifications,
            activeColor: Theme.of(context).colorScheme.secondary,
            onChanged: (v) {
              setState(() => _notifications = v);
            },
          ),
          ListTile(
            leading: Icon(Icons.lock, color: Theme.of(context).colorScheme.primary),
            title: const Text('Privacidad'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: Icon(Icons.restore, color: Theme.of(context).colorScheme.secondary),
            title: const Text('Restablecer datos'),
            onTap: () async {
              await PreferencesUtils.saveFormData('', '', '');
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Datos restablecidos'),
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
