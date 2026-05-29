import 'package:flutter/material.dart';
import '../../../core/theme/app_typography.dart';

/// Insights Screen (Placeholder)
/// Will show charts, trends, streaks later
class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('📊', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 24),
            Text(
              'Insights Coming Soon',
              style: AppTypography.h3,
            ),
            const SizedBox(height: 12),
            Text(
              'Charts, trends, and progress tracking',
              style: AppTypography.bodyText,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
