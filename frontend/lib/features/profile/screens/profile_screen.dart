import 'package:flutter/material.dart';
import '../../../core/theme/app_typography.dart';

/// Profile Screen (Placeholder)
/// Will show user settings, preferences later
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('👤', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 24),
            Text(
              'Profile Coming Soon',
              style: AppTypography.h3,
            ),
            const SizedBox(height: 12),
            Text(
              'User settings and preferences',
              style: AppTypography.bodyText,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
