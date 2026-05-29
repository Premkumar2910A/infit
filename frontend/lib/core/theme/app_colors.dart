import 'package:flutter/material.dart';

/// Monochrome design tokens inspired by Cal.com
class AppColors {
  AppColors._();

  // ==================== CORE TONES ====================

  static const Color pureBlack = Color(0xFF050505);
  static const Color softBlack = Color(0xFF0F0F0F);
  static const Color ink = Color(0xFF1A1A1A);
  static const Color graphite = Color(0xFF2E2E2E);
  static const Color slate = Color(0xFF4D4D4D);
  static const Color ash = Color(0xFF707070);
  static const Color fog = Color(0xFFE5E5E5);
  static const Color mist = Color(0xFFF0F0F0);
  static const Color paper = Color(0xFFFDFDFD);
  static const Color white = Color(0xFFFFFFFF);

  // ==================== LIGHT MODE ====================

  static const Color bgPrimary = Color(0xFFF7F4EC); // warm canvas like Cal
  static const Color bgSecondary = white; // cards
  static const Color bgTertiary = Color(0xFFF0EDE4); // subtle pill fill
  static const Color bgHover = Color(0xFFE9E5DA);

  static const Color textPrimary = pureBlack;
  static const Color textSecondary = slate;
  static const Color textTertiary = ash;
  static const Color textDisabled = fog;

  static const Color accentPrimary = pureBlack;
  static const Color accentSecondary = ink;
  static const Color accentSuccess = graphite;
  static const Color accentWarning = slate;
  static const Color accentError = ash;
  static const Color accentInfo = slate;

  static const Color macroProtein = pureBlack;
  static const Color macroCarbs = graphite;
  static const Color macroFat = slate;
  static const Color macroFiber = ash;
  static const Color water = pureBlack;

  // ==================== DARK MODE ====================

  static const Color bgPrimaryDark = pureBlack;
  static const Color bgSecondaryDark = softBlack;
  static const Color bgTertiaryDark = Color(0xFF181818);
  static const Color bgHoverDark = Color(0xFF202020);

  static const Color textPrimaryDark = white;
  static const Color textSecondaryDark = Color(0xFFE4E4E4);
  static const Color textTertiaryDark = Color(0xFFBDBDBD);
  static const Color textDisabledDark = Color(0xFF6E6E6E);

  // ==================== FEEDBACK STATES ====================

  static const Color successBackground = Color(0xFFF6F6F6);
  static const Color successBorder = graphite;

  static const Color warningBackground = Color(0xFFF3F3F3);
  static const Color warningBorder = slate;

  static const Color errorBackground = Color(0xFFF1F1F1);
  static const Color errorBorder = ash;

  static const Color infoBackground = Color(0xFFF8F8F8);
  static const Color infoBorder = slate;

  static const Color confidenceHigh = pureBlack;
  static const Color confidenceHighBg = Color(0xFFF4F4F5);

  static const Color confidenceMedium = graphite;
  static const Color confidenceMediumBg = Color(0xFFF5F5F5);

  static const Color confidenceLow = slate;
  static const Color confidenceLowBg = Color(0xFFF6F6F6);

  // ==================== EFFECTS ====================

  static const Color glassEffect = Color(0x14FFFFFF);
  static const Color borderSubtle = Color(0xFFDCD8CD);

  static const LinearGradient gradientHero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [pureBlack, softBlack],
  );

  static const LinearGradient gradientCard = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [white, paper],
  );

  static const LinearGradient gradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [bgSecondaryDark, bgTertiaryDark],
  );

  static const LinearGradient gradientProtein = LinearGradient(
    colors: [pureBlack, graphite],
  );

  static const LinearGradient gradientCarbs = LinearGradient(
    colors: [graphite, slate],
  );

  static const LinearGradient gradientFat = LinearGradient(
    colors: [slate, ash],
  );

  static const BoxShadow shadowCard = BoxShadow(
    color: Color(0x0F000000),
    blurRadius: 24,
    offset: Offset(0, 16),
  );

  static const BoxShadow shadowCardElevated = BoxShadow(
    color: Color(0x15000000),
    blurRadius: 32,
    offset: Offset(0, 18),
  );

  static BoxShadow shadowButton = BoxShadow(
    color: accentPrimary.withValues(alpha: 0.25),
    blurRadius: 18,
    offset: const Offset(0, 10),
  );

  static BoxShadow shadowFAB = BoxShadow(
    color: accentPrimary.withValues(alpha: 0.35),
    blurRadius: 32,
    offset: const Offset(0, 16),
  );

  static Color getConfidenceColor(double confidence) {
    if (confidence >= 0.95) return confidenceHigh;
    if (confidence >= 0.70) return confidenceMedium;
    return confidenceLow;
  }

  static Color getConfidenceBackground(double confidence) {
    if (confidence >= 0.95) return confidenceHighBg;
    if (confidence >= 0.70) return confidenceMediumBg;
    return confidenceLowBg;
  }

  static String getConfidenceLabel(double confidence) {
    if (confidence >= 0.95) return 'High Confidence';
    if (confidence >= 0.70) return 'Review Portions';
    return 'Please Verify';
  }

  static Color getMacroColor(String macroType) {
    switch (macroType.toLowerCase()) {
      case 'protein':
        return macroProtein;
      case 'carbs':
      case 'carbohydrates':
        return macroCarbs;
      case 'fat':
      case 'fats':
        return macroFat;
      case 'fiber':
      case 'fibre':
        return macroFiber;
      default:
        return textTertiary;
    }
  }

  static LinearGradient getMacroGradient(String macroType) {
    switch (macroType.toLowerCase()) {
      case 'protein':
        return gradientProtein;
      case 'carbs':
      case 'carbohydrates':
        return gradientCarbs;
      case 'fat':
      case 'fats':
        return gradientFat;
      default:
        return const LinearGradient(colors: [textTertiary, textTertiary]);
    }
  }
}
