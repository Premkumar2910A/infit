import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Macro nutrients card with monochrome progress bars
class MacroCard extends StatelessWidget {
  final double proteinConsumed;
  final double proteinTarget;
  final double carbsConsumed;
  final double carbsTarget;
  final double fatConsumed;
  final double fatTarget;

  const MacroCard({
    super.key,
    required this.proteinConsumed,
    required this.proteinTarget,
    required this.carbsConsumed,
    required this.carbsTarget,
    required this.fatConsumed,
    required this.fatTarget,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor =
        isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.fog;
    final subtle = isDark ? Colors.white70 : AppColors.textSecondary;

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Macros',
            style: AppTypography.h4.copyWith(
              color: isDark ? Colors.white : AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Keep every macro aligned with today\'s goals.',
            style: AppTypography.bodySmall.copyWith(color: subtle),
          ),
          const SizedBox(height: 24),
          _MacroRow(
            name: 'Protein',
            consumed: proteinConsumed,
            target: proteinTarget,
            color: AppColors.macroProtein,
            icon: Icons.bolt_outlined,
          ),
          const SizedBox(height: 18),
          _MacroRow(
            name: 'Carbs',
            consumed: carbsConsumed,
            target: carbsTarget,
            color: AppColors.macroCarbs,
            icon: Icons.blur_on_outlined,
          ),
          const SizedBox(height: 18),
          _MacroRow(
            name: 'Fat',
            consumed: fatConsumed,
            target: fatTarget,
            color: AppColors.macroFat,
            icon: Icons.egg_alt_outlined,
          ),
        ],
      ),
    );
  }
}

class _MacroRow extends StatelessWidget {
  final String name;
  final double consumed;
  final double target;
  final Color color;
  final IconData icon;

  const _MacroRow({
    required this.name,
    required this.consumed,
    required this.target,
    required this.color,
    required this.icon,
  });

  double get percentage {
    if (target <= 0) return 0;
    return (consumed / target).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtle = isDark ? Colors.white54 : AppColors.textTertiary;
    final iconColor = isDark ? Colors.white : AppColors.textPrimary;
    final percentageLabel = '${(percentage * 100).toStringAsFixed(0)}%';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: isDark ? AppColors.bgTertiaryDark : AppColors.bgTertiary,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.06)
                      : AppColors.fog,
                ),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTypography.bodyText.copyWith(
                      color: iconColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${consumed.toStringAsFixed(0)} g logged',
                    style: AppTypography.caption.copyWith(color: subtle),
                  ),
                ],
              ),
            ),
            Text(
              percentageLabel,
              style: AppTypography.bodySmall.copyWith(
                color: iconColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: percentage,
            minHeight: 6,
            backgroundColor: isDark
                ? Colors.white.withValues(alpha: 0.12)
                : AppColors.bgTertiary,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${consumed.toStringAsFixed(0)} g',
              style: AppTypography.bodySmall.copyWith(color: subtle),
            ),
            Text(
              'Goal ${target.toStringAsFixed(0)} g',
              style: AppTypography.bodySmall.copyWith(color: subtle),
            ),
          ],
        ),
      ],
    );
  }
}
