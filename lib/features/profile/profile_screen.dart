import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

/// Phase 1 scaffold for user preferences, saved weaves, and studio profile.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: const [
          Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.person_outline)),
              title: Text(AppConstants.appName),
              subtitle: Text('Phase 1 Project Setup • v${AppConstants.appVersion}'),
            ),
          ),
        ],
      ),
    );
  }
}
