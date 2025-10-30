import 'package:flutter/material.dart';
import '../utils/preferences_utils.dart';

class FormResultScreen extends StatelessWidget {
  const FormResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = PreferencesUtils.getFormData();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis datos'),
        // color se toma del tema global
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              color: Theme.of(context).colorScheme.surface,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Nombre', style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 4),
                    Text(data['name'] ?? '', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 12),
                    Text('Email', style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 4),
                    Text(data['email'] ?? '', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 12),
                    Text('Teléfono', style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 4),
                    Text(data['phone'] ?? '', style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.edit, color: Theme.of(context).colorScheme.onSecondary),
              label: const Text('Editar datos'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.secondary,
                foregroundColor: Theme.of(context).colorScheme.onSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
