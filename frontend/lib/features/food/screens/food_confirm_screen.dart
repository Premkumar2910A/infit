import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/models/food_item.dart';

/// Food Confirm Screen
/// User confirms detected food items and portions
class FoodConfirmScreen extends StatefulWidget {
  final String? imagePath;

  const FoodConfirmScreen({
    super.key,
    this.imagePath,
  });

  @override
  State<FoodConfirmScreen> createState() => _FoodConfirmScreenState();
}

class _FoodConfirmScreenState extends State<FoodConfirmScreen> {
  String _selectedMealType = 'breakfast';

  // Fake detected items (later will come from AI)
  final List<FoodItem> _detectedItems = [
    FoodItem(
      id: 'dosa',
      name: 'Masala Dosa',
      nameTamil: 'மசாலா தோசை',
      quantity: 2,
      unit: 'pieces',
      calories: 120,
      protein: 3,
      carbs: 22,
      fat: 2,
    ),
    FoodItem(
      id: 'chutney',
      name: 'Coconut Chutney',
      nameTamil: 'தேங்காய் சட்னி',
      quantity: 2,
      unit: 'tbsp',
      calories: 40,
      protein: 1,
      carbs: 3,
      fat: 3,
    ),
  ];

  double get _totalCalories {
    return _detectedItems.fold(0, (sum, item) => sum + item.totalCalories);
  }

  double get _totalProtein {
    return _detectedItems.fold(0, (sum, item) => sum + item.totalProtein);
  }

  double get _totalCarbs {
    return _detectedItems.fold(0, (sum, item) => sum + item.totalCarbs);
  }

  double get _totalFat {
    return _detectedItems.fold(0, (sum, item) => sum + item.totalFat);
  }

  void _updateQuantity(int index, double delta) {
    setState(() {
      final item = _detectedItems[index];
      final newQuantity = (item.quantity + delta).clamp(0.0, 99.0);
      _detectedItems[index] = item.copyWith(quantity: newQuantity);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Food'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          TextButton(
            onPressed: _saveAndClose,
            child: Text(
              'Save',
              style: AppTypography.buttonPrimary.copyWith(
                color: AppColors.accentPrimary,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo preview
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[300],
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image, size: 60, color: Colors.grey[600]),
                    const SizedBox(height: 8),
                    Text(
                      'Photo Preview',
                      style: AppTypography.bodyText.copyWith(
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Confidence badge
            Padding(
              padding: AppSpacing.paddingScreen,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.confidenceHighBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      size: 16,
                      color: AppColors.confidenceHigh,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'High Confidence (95%)',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.confidenceHigh,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            AppSpacing.gapV4,

            // Detected items
            Padding(
              padding: AppSpacing.paddingScreenH,
              child: Text(
                'Detected Items',
                style: AppTypography.h4,
              ),
            ),

            AppSpacing.gapV3,

            // Item list
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _detectedItems.length,
              itemBuilder: (context, index) {
                final item = _detectedItems[index];
                return _FoodItemRow(
                  item: item,
                  onDecrease: () => _updateQuantity(index, -1),
                  onIncrease: () => _updateQuantity(index, 1),
                );
              },
            ),

            AppSpacing.gapV4,

            // Total summary
            Container(
              margin: AppSpacing.paddingScreenH,
              padding: AppSpacing.paddingCard,
              decoration: BoxDecoration(
                gradient: AppColors.gradientHero,
                borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Calories',
                        style: AppTypography.h4.copyWith(color: Colors.white),
                      ),
                      Text(
                        AppTypography.formatNumber(_totalCalories),
                        style: AppTypography.numberLarge.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _MacroLabel('P', _totalProtein, Colors.white70),
                      _MacroLabel('C', _totalCarbs, Colors.white70),
                      _MacroLabel('F', _totalFat, Colors.white70),
                    ],
                  ),
                ],
              ),
            ),

            AppSpacing.gapV4,

            // Meal type selector
            Padding(
              padding: AppSpacing.paddingScreenH,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Add to',
                    style: AppTypography.label,
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _selectedMealType,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'breakfast', child: Text('Breakfast')),
                      DropdownMenuItem(value: 'lunch', child: Text('Lunch')),
                      DropdownMenuItem(value: 'dinner', child: Text('Dinner')),
                      DropdownMenuItem(value: 'snack', child: Text('Snack')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedMealType = value!;
                      });
                    },
                  ),
                ],
              ),
            ),

            AppSpacing.gapV6,

            // Save button
            Padding(
              padding: AppSpacing.paddingScreenH,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveAndClose,
                  child: const Text('Confirm & Save'),
                ),
              ),
            ),

            AppSpacing.gapV4,
          ],
        ),
      ),
    );
  }

  void _saveAndClose() {
    // TODO: Save meal to state/database
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Meal saved! ✅'),
        duration: Duration(seconds: 2),
      ),
    );
    context.go('/'); // Go back to dashboard
  }
}

class _FoodItemRow extends StatelessWidget {
  final FoodItem item;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  const _FoodItemRow({
    required this.item,
    required this.onDecrease,
    required this.onIncrease,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.bgSecondaryDark
            : AppColors.bgSecondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: AppTypography.foodName,
                ),
              ),
              Text(
                AppTypography.formatCalories(item.totalCalories),
                style: AppTypography.calorieCount,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${item.quantity.toStringAsFixed(0)} ${item.unit}',
                style: AppTypography.portionInfo,
              ),
              Row(
                children: [
                  // Decrease button
                  IconButton(
                    onPressed: item.quantity > 1 ? onDecrease : null,
                    icon: const Icon(Icons.remove_circle_outline),
                    color: AppColors.accentPrimary,
                  ),
                  // Quantity
                  Text(
                    item.quantity.toStringAsFixed(0),
                    style: AppTypography.h4,
                  ),
                  // Increase button
                  IconButton(
                    onPressed: onIncrease,
                    icon: const Icon(Icons.add_circle_outline),
                    color: AppColors.accentPrimary,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MacroLabel extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _MacroLabel(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: AppTypography.caption.copyWith(color: color),
        ),
        const SizedBox(height: 4),
        Text(
          '${value.toStringAsFixed(0)}g',
          style: AppTypography.bodyText.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
