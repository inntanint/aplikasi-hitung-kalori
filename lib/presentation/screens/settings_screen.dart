import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _navigateToOnboarding(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Setelan'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          ListTile(
            title: Text('Edit Informasi Pengguna'),
            trailing: Icon(Icons.arrow_forward),
            onTap: () => _navigateToOnboarding(context),
          ),
        ],
      ),
    );
  }
}
