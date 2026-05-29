import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_typography.dart';

/// Camera Screen
/// Take photo of food (will implement camera later)
class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_off, color: Colors.white),
            onPressed: () {
              // TODO: Toggle flash
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.camera_alt,
              size: 100,
              color: Colors.white54,
            ),
            const SizedBox(height: 24),
            Text(
              'Camera Preview',
              style: AppTypography.h3.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(
              '(Will implement camera package)',
              style: AppTypography.bodyText.copyWith(color: Colors.white54),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 120,
        color: Colors.black,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Gallery button
            IconButton(
              icon: const Icon(Icons.photo_library, color: Colors.white),
              iconSize: 32,
              onPressed: () {
                // TODO: Pick from gallery
              },
            ),

            // Capture button
            GestureDetector(
              onTap: () {
                // TODO: Capture photo, then navigate to confirm screen
                context.push('/food-confirm', extra: 'fake_image_path.jpg');
              },
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: Container(
                  margin: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),

            // Placeholder for symmetry
            const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }
}
