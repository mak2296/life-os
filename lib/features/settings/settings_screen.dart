import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: const [
            Card(
              child: ListTile(
                minTileHeight: 72,
                leading: Icon(Icons.lock_outline),
                title: Text('Your data stays on this device'),
                subtitle: Text(
                  'Life OS has no account or cloud sync. Uninstalling the app or losing this device may remove your data. Your operating system backup may apply.',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

