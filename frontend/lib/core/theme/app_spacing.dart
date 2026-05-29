import 'package:flutter/material.dart';

/// InFit Spacing System
/// Consistent spacing scale for margins, padding, gaps
class AppSpacing {
  AppSpacing._();

  // ==================== SPACING SCALE ====================

  static const double space1 = 4.0;
  static const double space2 = 8.0;
  static const double space3 = 12.0;
  static const double space4 = 16.0;
  static const double space5 = 20.0;
  static const double space6 = 24.0;
  static const double space8 = 32.0;
  static const double space10 = 40.0;
  static const double space12 = 48.0;
  static const double space16 = 64.0;
  static const double space20 = 80.0;

  // ==================== COMMON SPACINGS ====================

  /// Extra small spacing (4px)
  static const double xs = space1;

  /// Small spacing (8px)
  static const double sm = space2;

  /// Medium spacing (12px)
  static const double md = space3;

  /// Default spacing (16px)
  static const double base = space4;

  /// Large spacing (24px)
  static const double lg = space6;

  /// Extra large spacing (32px)
  static const double xl = space8;

  /// 2X large spacing (40px)
  static const double xxl = space10;

  /// 3X large spacing (48px)
  static const double xxxl = space12;

  // ==================== SEMANTIC SPACING ====================

  /// Screen horizontal margins (mobile)
  static const double screenMarginMobile = space4; // 16px

  /// Screen horizontal margins (tablet)
  static const double screenMarginTablet = space6; // 24px

  /// Screen horizontal margins (desktop)
  static const double screenMarginDesktop = space10; // 40px

  /// Card padding (internal)
  static const double cardPadding = space5; // 20px

  /// Card padding (tablet+)
  static const double cardPaddingLarge = space6; // 24px

  /// Card margin (between cards)
  static const double cardMargin = space2; // 8px

  /// Section spacing (between major sections)
  static const double sectionSpacing = space8; // 32px

  /// Item spacing (in lists)
  static const double itemSpacing = space4; // 16px

  /// Button padding horizontal
  static const double buttonPaddingH = space8; // 32px

  /// Button padding vertical
  static const double buttonPaddingV = space4; // 16px

  /// Input padding horizontal
  static const double inputPaddingH = space4; // 16px

  /// Input padding vertical
  static const double inputPaddingV = 14.0; // 14px

  /// Bottom navigation height
  static const double bottomNavHeight = 64.0;

  /// App bar height
  static const double appBarHeight = 64.0;

  /// FAB bottom margin
  static const double fabMarginBottom = space6; // 24px

  /// FAB right margin
  static const double fabMarginRight = space6; // 24px

  // ==================== BORDER RADIUS ====================

  /// Extra small radius (4px)
  static const double radiusXs = 4.0;

  /// Small radius (8px)
  static const double radiusSm = 8.0;

  /// Medium radius (12px)
  static const double radiusMd = 12.0;

  /// Default radius (16px)
  static const double radiusBase = 16.0;

  /// Large radius (20px)
  static const double radiusLg = 20.0;

  /// Extra large radius (24px)
  static const double radiusXl = 24.0;

  /// Full radius (circle/pill)
  static const double radiusFull = 9999.0;

  // ==================== BORDER RADIUS (Semantic) ====================

  /// Card border radius
  static const double cardRadius = radiusLg; // 20px

  /// Button border radius
  static const double buttonRadius = radiusBase; // 16px

  /// Input field border radius
  static const double inputRadius = radiusMd; // 12px

  /// Bottom sheet top radius
  static const double bottomSheetRadius = radiusXl; // 24px

  /// Chip/badge radius
  static const double chipRadius = radiusMd; // 12px

  /// Progress bar radius
  static const double progressRadius = 6.0;

  /// Avatar/image radius
  static const double avatarRadius = radiusFull;

  // ==================== ELEVATION/SHADOW ====================

  /// No elevation
  static const double elevationNone = 0.0;

  /// Low elevation (cards at rest)
  static const double elevationLow = 2.0;

  /// Medium elevation (raised cards)
  static const double elevationMedium = 4.0;

  /// High elevation (dialogs, FAB)
  static const double elevationHigh = 8.0;

  /// Very high elevation (modals)
  static const double elevationVeryHigh = 16.0;

  // ==================== ICON SIZES ====================

  /// Extra small icon (16px)
  static const double iconXs = 16.0;

  /// Small icon (20px)
  static const double iconSm = 20.0;

  /// Default icon (24px)
  static const double iconBase = 24.0;

  /// Large icon (28px)
  static const double iconLg = 28.0;

  /// Extra large icon (32px)
  static const double iconXl = 32.0;

  /// 2X large icon (48px)
  static const double iconXxl = 48.0;

  /// 3X large icon (64px)
  static const double iconXxxl = 64.0;

  // ==================== COMPONENT SIZES ====================

  /// FAB size
  static const double fabSize = 64.0;

  /// Small button height
  static const double buttonHeightSm = 40.0;

  /// Default button height
  static const double buttonHeight = 48.0;

  /// Large button height
  static const double buttonHeightLg = 56.0;

  /// Input field height
  static const double inputHeight = 48.0;

  /// Avatar size (small)
  static const double avatarSm = 32.0;

  /// Avatar size (medium)
  static const double avatarMd = 48.0;

  /// Avatar size (large)
  static const double avatarLg = 64.0;

  /// Progress bar height
  static const double progressBarHeight = 12.0;

  /// Divider thickness
  static const double dividerThickness = 1.0;

  // ==================== RESPONSIVE HELPERS ====================

  /// Get screen margin based on width
  static double getScreenMargin(double screenWidth) {
    if (screenWidth >= 1024) return screenMarginDesktop;
    if (screenWidth >= 768) return screenMarginTablet;
    return screenMarginMobile;
  }

  /// Get card padding based on width
  static double getCardPadding(double screenWidth) {
    if (screenWidth >= 768) return cardPaddingLarge;
    return cardPadding;
  }

  // ==================== EDGE INSETS PRESETS ====================

  /// No padding
  static const EdgeInsets paddingNone = EdgeInsets.zero;

  /// Extra small padding (all 4px)
  static const EdgeInsets paddingXs = EdgeInsets.all(xs);

  /// Small padding (all 8px)
  static const EdgeInsets paddingSm = EdgeInsets.all(sm);

  /// Medium padding (all 12px)
  static const EdgeInsets paddingMd = EdgeInsets.all(md);

  /// Default padding (all 16px)
  static const EdgeInsets paddingBase = EdgeInsets.all(base);

  /// Large padding (all 24px)
  static const EdgeInsets paddingLg = EdgeInsets.all(lg);

  /// Extra large padding (all 32px)
  static const EdgeInsets paddingXl = EdgeInsets.all(xl);

  /// Screen horizontal padding (mobile)
  static const EdgeInsets paddingScreenH =
      EdgeInsets.symmetric(horizontal: screenMarginMobile);

  /// Screen vertical padding
  static const EdgeInsets paddingScreenV = EdgeInsets.symmetric(vertical: lg);

  /// Screen padding (all sides)
  static const EdgeInsets paddingScreen = EdgeInsets.all(screenMarginMobile);

  /// Card padding
  static const EdgeInsets paddingCard = EdgeInsets.all(cardPadding);

  /// Button padding
  static const EdgeInsets paddingButton = EdgeInsets.symmetric(
    horizontal: buttonPaddingH,
    vertical: buttonPaddingV,
  );

  /// Input padding
  static const EdgeInsets paddingInput = EdgeInsets.symmetric(
    horizontal: inputPaddingH,
    vertical: inputPaddingV,
  );

  /// Bottom sheet padding
  static const EdgeInsets paddingBottomSheet = EdgeInsets.all(lg);

  /// List item padding
  static const EdgeInsets paddingListItem = EdgeInsets.symmetric(
    horizontal: base,
    vertical: md,
  );

  // ==================== SIZED BOXES (Gaps) ====================

  /// Vertical gap (4px)
  static const SizedBox gapV1 = SizedBox(height: space1);

  /// Vertical gap (8px)
  static const SizedBox gapV2 = SizedBox(height: space2);

  /// Vertical gap (12px)
  static const SizedBox gapV3 = SizedBox(height: space3);

  /// Vertical gap (16px)
  static const SizedBox gapV4 = SizedBox(height: space4);

  /// Vertical gap (24px)
  static const SizedBox gapV6 = SizedBox(height: space6);

  /// Vertical gap (32px)
  static const SizedBox gapV8 = SizedBox(height: space8);

  /// Horizontal gap (4px)
  static const SizedBox gapH1 = SizedBox(width: space1);

  /// Horizontal gap (8px)
  static const SizedBox gapH2 = SizedBox(width: space2);

  /// Horizontal gap (12px)
  static const SizedBox gapH3 = SizedBox(width: space3);

  /// Horizontal gap (16px)
  static const SizedBox gapH4 = SizedBox(width: space4);

  /// Horizontal gap (24px)
  static const SizedBox gapH6 = SizedBox(width: space6);

  // ==================== BORDER RADIUS PRESETS ====================

  /// Extra small radius
  static BorderRadius get borderRadiusXs => BorderRadius.circular(radiusXs);

  /// Small radius
  static BorderRadius get borderRadiusSm => BorderRadius.circular(radiusSm);

  /// Medium radius
  static BorderRadius get borderRadiusMd => BorderRadius.circular(radiusMd);

  /// Default radius
  static BorderRadius get borderRadiusBase => BorderRadius.circular(radiusBase);

  /// Large radius
  static BorderRadius get borderRadiusLg => BorderRadius.circular(radiusLg);

  /// Extra large radius
  static BorderRadius get borderRadiusXl => BorderRadius.circular(radiusXl);

  /// Full radius (circle)
  static BorderRadius get borderRadiusFull => BorderRadius.circular(radiusFull);

  /// Card radius
  static BorderRadius get borderRadiusCard => BorderRadius.circular(cardRadius);

  /// Button radius
  static BorderRadius get borderRadiusButton =>
      BorderRadius.circular(buttonRadius);

  /// Input radius
  static BorderRadius get borderRadiusInput =>
      BorderRadius.circular(inputRadius);

  /// Bottom sheet radius (top only)
  static BorderRadius get borderRadiusBottomSheet => BorderRadius.only(
        topLeft: Radius.circular(bottomSheetRadius),
        topRight: Radius.circular(bottomSheetRadius),
      );

  // ==================== CONSTRAINTS ====================

  /// Maximum content width (desktop)
  static const double maxContentWidth = 1200.0;

  /// Minimum touch target size (accessibility)
  static const double minTouchTarget = 44.0;

  /// Maximum bottom sheet height
  static const double maxBottomSheetHeight = 0.9; // 90% of screen

  // ==================== BREAKPOINTS ====================

  /// Mobile breakpoint (< 768px)
  static const double breakpointMobile = 768.0;

  /// Tablet breakpoint (768px - 1024px)
  static const double breakpointTablet = 1024.0;

  /// Desktop breakpoint (> 1024px)
  static const double breakpointDesktop = 1024.0;
}
