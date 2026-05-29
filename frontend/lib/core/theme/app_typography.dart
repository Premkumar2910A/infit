import 'package:flutter/material.dart';
import 'app_colors.dart';

/// InFit Typography System
/// Optimized for English + Tamil bilingual support
/// Better readability than Cal AI with proper number rendering
class AppTypography {
  AppTypography._();

  // ==================== FONT FAMILIES ====================

  /// Primary font family (English + Tamil support)
  static const String fontPrimary = 'Inter';

  /// Display font (for headings)
  static const String fontDisplay =
      'Inter'; // Use Inter for now, can upgrade to Bricolage Grotesque

  /// Tamil-optimized font
  static const String fontTamil = 'NotoSansTamil';

  /// Monospace font (for numbers, calories)
  static const String fontMono = 'RobotoMono';

  // ==================== TYPE SCALE ====================

  // Base sizes (mobile-first)
  static const double textXs = 12.0; // 0.75rem
  static const double textSm = 14.0; // 0.875rem
  static const double textBase = 16.0; // 1rem
  static const double textLg = 18.0; // 1.125rem
  static const double textXl = 20.0; // 1.25rem
  static const double text2Xl = 24.0; // 1.5rem
  static const double text3Xl = 32.0; // 2rem
  static const double text4Xl = 40.0; // 2.5rem
  static const double textDisplay = 48.0; // 3rem

  // ==================== TEXT STYLES ====================

  /// Display text (large numbers like calorie counts)
  static TextStyle display = TextStyle(
    fontFamily: fontMono,
    fontSize: textDisplay,
    fontWeight: FontWeight.w500,
    height: 1.2,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
  );

  /// H1 - Page titles
  static TextStyle h1 = const TextStyle(
    fontFamily: fontDisplay,
    fontSize: text4Xl,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
  );

  /// H2 - Section headings
  static TextStyle h2 = const TextStyle(
    fontFamily: fontDisplay,
    fontSize: text3Xl,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: AppColors.textPrimary,
    letterSpacing: -0.3,
  );

  /// H3 - Card headings
  static TextStyle h3 = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: text2Xl,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  /// H4 - Subsection headings
  static TextStyle h4 = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textXl,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  /// Body Large - Emphasized text
  static TextStyle bodyLarge = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textLg,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  /// Body - Regular text
  static TextStyle bodyText = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textBase,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textSecondary,
  );

  /// Body Small - Secondary text
  static TextStyle bodySmall = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textSm,
    fontWeight: FontWeight.w400,
    height: 1.75, // More spacing for better readability
    color: AppColors.textSecondary,
  );

  /// Label - Form labels, tiny headings
  static TextStyle label = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textSm,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.textSecondary,
    letterSpacing: 0.5,
  );

  /// Caption - Very small text
  static TextStyle caption = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textXs,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textTertiary,
  );

  // ==================== SPECIAL TEXT STYLES ====================

  /// Button Primary - Primary CTA buttons
  static TextStyle buttonPrimary = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textBase,
    fontWeight: FontWeight.w600,
    height: 1.5,
    letterSpacing: 0.2,
  );

  /// Button Secondary - Secondary buttons
  static TextStyle buttonSecondary = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textBase,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  /// Number Display - Calorie counts, macro numbers
  static TextStyle numberDisplay = TextStyle(
    fontFamily: fontMono,
    fontSize: textDisplay,
    fontWeight: FontWeight.w500,
    height: 1.2,
    color: AppColors.accentPrimary,
    letterSpacing: -0.5,
  );

  /// Number Large - Medium-sized numbers
  static TextStyle numberLarge = TextStyle(
    fontFamily: fontMono,
    fontSize: text2Xl,
    fontWeight: FontWeight.w500,
    height: 1.3,
    color: AppColors.textPrimary,
  );

  /// Number Medium - Small numbers in cards
  static TextStyle numberMedium = TextStyle(
    fontFamily: fontMono,
    fontSize: textLg,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.accentPrimary,
  );

  /// Tamil text - Optimized for Tamil language
  static TextStyle tamilText = const TextStyle(
    fontFamily: fontTamil,
    fontSize: textBase,
    fontWeight: FontWeight.w400,
    height: 1.75, // More line height for Tamil
    color: AppColors.textPrimary,
  );

  /// Tamil heading
  static TextStyle tamilHeading = const TextStyle(
    fontFamily: fontTamil,
    fontSize: text2Xl,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  // ==================== CONFIDENCE BADGES ====================

  /// High confidence badge
  static TextStyle confidenceBadge = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textXs,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0.5,
  );

  // ==================== MEAL CARD TEXT ====================

  /// Food name in meal cards
  static TextStyle foodName = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textBase,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  /// Portion info (e.g., "3 pieces", "1 bowl")
  static TextStyle portionInfo = const TextStyle(
    fontFamily: fontPrimary,
    fontSize: textSm,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textSecondary,
  );

  /// Calorie count in meal cards
  static TextStyle calorieCount = TextStyle(
    fontFamily: fontMono,
    fontSize: textLg,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.accentPrimary,
  );

  // ==================== HELPER METHODS ====================

  /// Get responsive text style based on screen size
  static TextStyle responsive({
    required TextStyle base,
    required double screenWidth,
  }) {
    // Tablet breakpoint: 768px
    if (screenWidth >= 768) {
      return base.copyWith(
        fontSize: (base.fontSize ?? textBase) * 1.1,
      );
    }
    return base;
  }

  /// Get localized text style (English vs Tamil)
  static TextStyle localized({
    required TextStyle base,
    required String locale,
  }) {
    if (locale.startsWith('ta')) {
      // Tamil locale
      return base.copyWith(
        fontFamily: fontTamil,
        height: (base.height ?? 1.5) * 1.15, // 15% more line height
        fontSize: (base.fontSize ?? textBase) + 1, // 1px larger
      );
    }
    return base;
  }

  /// Format number with commas (e.g., 1,450)
  static String formatNumber(num value) {
    return value.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }

  /// Format calories (e.g., "1,450 kcal")
  static String formatCalories(num calories) {
    return '${formatNumber(calories)} kcal';
  }

  /// Format macros (e.g., "45g")
  static String formatMacro(num grams) {
    return '${grams.toStringAsFixed(0)}g';
  }

  /// Format percentage (e.g., "72%")
  static String formatPercentage(double percentage) {
    return '${percentage.toStringAsFixed(0)}%';
  }
}

/// Text style extensions for easier usage
extension TextStyleExtensions on TextStyle {
  /// Make text bold
  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);

  /// Make text semi-bold
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);

  /// Make text medium weight
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);

  /// Make text regular weight
  TextStyle get regular => copyWith(fontWeight: FontWeight.w400);

  /// Apply color
  TextStyle withColor(Color color) => copyWith(color: color);

  /// Apply custom size
  TextStyle withSize(double size) => copyWith(fontSize: size);

  /// Apply custom height
  TextStyle withHeight(double height) => copyWith(height: height);

  /// Make uppercase
  TextStyle get uppercase => copyWith(letterSpacing: 0.5);

  /// Apply gradient (for special effects)
  TextStyle withGradient(Gradient gradient) {
    // Note: This requires additional widget wrapper
    // Usage: ShaderMask + gradient
    return this;
  }
}
