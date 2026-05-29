import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations (portrait only)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    const ProviderScope(
      child: InFitApp(),
    ),
  );
}

class InFitApp extends ConsumerWidget {
  const InFitApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'InFit',
      debugShowCheckedModeBanner: false,

      // Theme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Will add toggle later

      // Router
      routerConfig: router,

      // Localization (will add Tamil later)
      locale: const Locale('en', 'IN'),
      supportedLocales: const [
        Locale('en', 'IN'), // English (India)
        Locale('ta', 'IN'), // Tamil (India)
      ],
    );
  }
}
