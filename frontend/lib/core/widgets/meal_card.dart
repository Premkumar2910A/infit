import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Minimal meal card with monochrome timeline styling
class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const MealCard({
    super.key,
    required this.meal,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor =
        isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.fog;
    final baseText = isDark ? Colors.white : AppColors.textPrimary;
    final subtle = isDark ? Colors.white60 : AppColors.textSecondary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(32),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _MealTypeMarker(
                      mealType: meal.mealType,
                      isDark: isDark,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _titleCase(meal.mealType),
                            style: AppTypography.bodyLarge.copyWith(
                              color: baseText,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.schedule, size: 14, color: subtle),
                              const SizedBox(width: 6),
                              Text(
                                meal.formattedTime,
                                style: AppTypography.caption
                                    .copyWith(color: subtle),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${AppTypography.formatNumber(meal.totalCalories)} kcal',
                          style: AppTypography.numberLarge
                              .copyWith(color: baseText),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.getConfidenceBackground(
                                meal.confidence),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            AppColors.getConfidenceLabel(meal.confidence),
                            style: AppTypography.caption.copyWith(
                              color:
                                  AppColors.getConfidenceColor(meal.confidence),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (onDelete != null)
                      IconButton(
                        icon: Icon(Icons.more_horiz, color: subtle),
                        onPressed: onDelete,
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Divider(color: borderColor),
                const SizedBox(height: 12),
                ...meal.items.map(
                  (item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: AppTypography.foodName
                                    .copyWith(color: baseText),
                              ),
                              Text(
                                '${item.quantity.toStringAsFixed(item.quantity % 1 == 0 ? 0 : 1)} ${item.unit}',
                                style: AppTypography.portionInfo
                                    .copyWith(color: subtle),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          AppTypography.formatCalories(item.totalCalories),
                          style: AppTypography.caption.copyWith(
                            color: subtle,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _MacroPill(
                      label: 'Protein',
                      value: '${meal.totalProtein.toStringAsFixed(0)} g',
                    ),
                    _MacroPill(
                      label: 'Carbs',
                      value: '${meal.totalCarbs.toStringAsFixed(0)} g',
                    ),
                    _MacroPill(
                      label: 'Fat',
                      value: '${meal.totalFat.toStringAsFixed(0)} g',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _titleCase(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1).toLowerCase();
  }
}

class _MacroPill extends StatelessWidget {
  final String label;
  final String value;

  const _MacroPill({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor =
        isDark ? Colors.white.withValues(alpha: 0.12) : AppColors.fog;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor),
        color: isDark ? AppColors.bgTertiaryDark : AppColors.bgSecondary,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: AppTypography.bodySmall.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.caption.copyWith(color: textColor),
          ),
        ],
      ),
    );
  }
}

class _MealTypeMarker extends StatelessWidget {
  final String mealType;
  final bool isDark;

  const _MealTypeMarker({
    required this.mealType,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      width: 56,
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgPrimaryDark : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.12) : AppColors.fog,
        ),
      ),
      child: Icon(
        _iconForMealType(mealType),
        color: isDark ? Colors.white : AppColors.textPrimary,
      ),
    );
  }

  IconData _iconForMealType(String type) {
    switch (type.toLowerCase()) {
      case 'breakfast':
        return Icons.wb_sunny_outlined;
      case 'lunch':
        return Icons.lunch_dining;
      case 'dinner':
        return Icons.nightlight_round;
      case 'snack':
        return Icons.fastfood_outlined;
      default:
        return Icons.restaurant_outlined;
    }
  }
}
