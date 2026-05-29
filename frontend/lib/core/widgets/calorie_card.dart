import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Minimal calorie overview card inspired by Cal.com
class CalorieCard extends StatelessWidget {
  final double consumed;
  final double target;
  final VoidCallback? onTap;

  const CalorieCard({
    super.key,
    required this.consumed,
    required this.target,
    this.onTap,
  });

  double get percentage {
    if (target <= 0) return 0;
    return (consumed / target).clamp(0.0, 1.0);
  }

  double get remaining {
    if (target <= 0) return 0;
    return (target - consumed).clamp(0.0, target);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final borderColor =
        isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.fog;
    final baseText = isDark ? Colors.white : AppColors.textPrimary;
    final subtleText = isDark ? Colors.white70 : AppColors.textSecondary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(32),
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Calories',
                    style: AppTypography.caption.copyWith(color: subtleText),
                  ),
                  Text(
                    '${(percentage * 100).toStringAsFixed(0)}%',
                    style: AppTypography.bodySmall.copyWith(
                      color: baseText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                AppTypography.formatNumber(consumed),
                style: AppTypography.display.copyWith(
                  color: baseText,
                  fontSize: 56,
                  height: 1,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'of ${AppTypography.formatNumber(target)} kcal',
                style: AppTypography.bodySmall.copyWith(color: subtleText),
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: percentage,
                  minHeight: 6,
                  backgroundColor: isDark
                      ? Colors.white.withValues(alpha: 0.12)
                      : AppColors.bgTertiary,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    isDark ? Colors.white : AppColors.accentPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _InlineStat(
                      label: 'Remaining',
                      value: '${AppTypography.formatNumber(remaining)} kcal',
                      labelColor: subtleText,
                      valueColor: baseText,
                    ),
                  ),
                  Container(
                    height: 36,
                    width: 1,
                    color: borderColor,
                  ),
                  Expanded(
                    child: _InlineStat(
                      label: 'Target',
                      value: '${AppTypography.formatNumber(target)} kcal',
                      labelColor: subtleText,
                      valueColor: baseText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InlineStat extends StatelessWidget {
  final String label;
  final String value;
  final Color labelColor;
  final Color valueColor;

  const _InlineStat({
    required this.label,
    required this.value,
    required this.labelColor,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.caption.copyWith(color: labelColor),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTypography.bodyLarge.copyWith(
              color: valueColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
