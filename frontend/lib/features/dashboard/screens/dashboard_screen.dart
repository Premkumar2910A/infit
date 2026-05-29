import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/models/food_item.dart';
import '../../../core/models/meal.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/calorie_card.dart';
import '../../../core/widgets/macro_card.dart';
import '../../../core/widgets/meal_card.dart';

/// Dashboard Screen inspired by Cal.com’s monochrome UX
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final double _calorieTarget = 2000;
  final double _proteinTarget = 80;
  final double _carbsTarget = 250;
  final double _fatTarget = 65;

  final List<Meal> _todayMeals = [
    Meal(
      id: '1',
      userId: 'user1',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      mealType: 'breakfast',
      items: [
        FoodItem(
          id: 'idli',
          name: 'Idli',
          nameTamil: 'அப்பம்',
          quantity: 3,
          unit: 'pieces',
          calories: 60,
          protein: 2.5,
          carbs: 12,
          fat: 0.5,
        ),
        FoodItem(
          id: 'sambar',
          name: 'Sambar',
          nameTamil: 'சாம்பார்',
          quantity: 1,
          unit: 'bowl',
          calories: 80,
          protein: 4,
          carbs: 15,
          fat: 1,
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
      ],
      confidence: 0.95,
    ),
    Meal(
      id: '2',
      userId: 'user1',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      mealType: 'lunch',
      items: [
        FoodItem(
          id: 'rice',
          name: 'Rice',
          nameTamil: 'சோறு',
          quantity: 1.5,
          unit: 'cups',
          calories: 200,
          protein: 4,
          carbs: 45,
          fat: 0.5,
        ),
        FoodItem(
          id: 'dal',
          name: 'Dal',
          nameTamil: 'பருப்பு',
          quantity: 1,
          unit: 'bowl',
          calories: 120,
          protein: 9,
          carbs: 20,
          fat: 0.5,
        ),
        FoodItem(
          id: 'chicken',
          name: 'Chicken Curry',
          nameTamil: 'கோழி குழம்பு',
          quantity: 1,
          unit: 'bowl',
          calories: 250,
          protein: 30,
          carbs: 8,
          fat: 12,
        ),
      ],
      confidence: 0.88,
    ),
  ];

  double get _caloriesConsumed =>
      _todayMeals.fold(0, (sum, meal) => sum + meal.totalCalories);

  double get _proteinConsumed =>
      _todayMeals.fold(0, (sum, meal) => sum + meal.totalProtein);

  double get _carbsConsumed =>
      _todayMeals.fold(0, (sum, meal) => sum + meal.totalCarbs);

  double get _fatConsumed =>
      _todayMeals.fold(0, (sum, meal) => sum + meal.totalFat);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.screenMarginMobile,
        title: Text(
          'InFit',
          style: AppTypography.h4.copyWith(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () => _showComingSoon(context),
          ),
          const SizedBox(width: 4),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: _StreakPill(days: 5),
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              onPressed: () => context.push('/camera'),
              child: const Icon(Icons.camera_alt_outlined),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildDashboardTab();
      case 1:
        return _comingSoon('Voice Coach');
      case 2:
        return _comingSoon('Insights');
      case 3:
        return _comingSoon('Profile');
      default:
        return _buildDashboardTab();
    }
  }

  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenMarginMobile,
        AppSpacing.lg,
        AppSpacing.screenMarginMobile,
        AppSpacing.space16 + 120,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeroSection(),
          const SizedBox(height: 32),
          const _SectionHeader(
            title: 'Today',
            subtitle: 'Treat nutrition like meetings on your calendar.',
          ),
          const SizedBox(height: 16),
          CalorieCard(
            consumed: _caloriesConsumed,
            target: _calorieTarget,
          ),
          const SizedBox(height: 16),
          MacroCard(
            proteinConsumed: _proteinConsumed,
            proteinTarget: _proteinTarget,
            carbsConsumed: _carbsConsumed,
            carbsTarget: _carbsTarget,
            fatConsumed: _fatConsumed,
            fatTarget: _fatTarget,
          ),
          const SizedBox(height: 32),
          const _SectionHeader(
            title: 'Quick actions',
            subtitle: 'Log faster than replying to an email.',
          ),
          const SizedBox(height: 16),
          _buildQuickActions(),
          const SizedBox(height: 32),
          _SectionHeader(
            title: 'Today\'s meals',
            subtitle: '${_todayMeals.length} logged',
          ),
          const SizedBox(height: 16),
          _buildMealSection(),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final greeting = _getGreeting();
    final date = _getFormattedDate();
    final remaining =
        (_calorieTarget - _caloriesConsumed).clamp(0, _calorieTarget);
    final baseText = isDark ? Colors.white : AppColors.textPrimary;
    final subtleText = isDark ? Colors.white70 : AppColors.textSecondary;
    final borderColor =
        isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.borderSubtle;
    final surfaceColor =
        isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary;

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(36),
        border: Border.all(color: borderColor),
        boxShadow: isDark ? null : const [AppColors.shadowCard],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.1)
                  : AppColors.bgTertiary,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '$greeting • $date',
              style: AppTypography.caption.copyWith(
                color: subtleText,
                letterSpacing: 0.4,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Plan your fuel\nlike your calendar.',
            style: AppTypography.h1.copyWith(
              color: baseText,
              height: 1.1,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _HeroStat(
                label: 'Logged',
                value: '${AppTypography.formatNumber(_caloriesConsumed)} kcal',
              ),
              const SizedBox(width: 24),
              _HeroStat(
                label: 'Remaining',
                value: '${AppTypography.formatNumber(remaining)} kcal',
              ),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ElevatedButton(
                onPressed: () => context.push('/camera'),
                child: const Text('Log a meal'),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: baseText,
                  side: BorderSide(color: borderColor),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                  backgroundColor: isDark ? Colors.transparent : Colors.white,
                ),
                onPressed: () => _showComingSoon(context),
                child: const Text('Share summary'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      children: [
        _QuickActionButton(
          icon: Icons.camera_alt_outlined,
          title: 'Scan a plate',
          subtitle: 'Use AI camera for instant macros.',
          onTap: () => context.push('/camera'),
        ),
        const SizedBox(height: 12),
        _QuickActionButton(
          icon: Icons.edit_note_outlined,
          title: 'Manual entry',
          subtitle: 'Type a meal like a note.',
          onTap: () => _showComingSoon(context),
        ),
        const SizedBox(height: 12),
        _QuickActionButton(
          icon: Icons.emoji_food_beverage_outlined,
          title: 'Hydration',
          subtitle: 'Log water just like meetings.',
          onTap: () => _showComingSoon(context),
        ),
      ],
    );
  }

  Widget _buildMealSection() {
    if (_todayMeals.isEmpty) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(
            color:
                isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.fog,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'No meals logged yet',
              style: AppTypography.h4.copyWith(
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Start by scanning your next plate.',
              style: AppTypography.bodySmall.copyWith(
                color: isDark ? Colors.white70 : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentPrimary,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              ),
              onPressed: () => context.push('/camera'),
              child: const Text('Launch AI camera'),
            ),
          ],
        ),
      );
    }

    return Column(
      children: _todayMeals
          .map(
            (meal) => MealCard(
              meal: meal,
              onTap: () => _showComingSoon(context),
            ),
          )
          .toList(),
    );
  }

  Widget _comingSoon(String feature) {
    return Center(
      child: Text(
        '$feature\nComing soon',
        style: AppTypography.h3,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildBottomNav() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color:
                isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.fog,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mic_none_rounded),
            label: 'Coach',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights_outlined),
            label: 'Insights',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('We are polishing this flow next.'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String label;
  final String value;

  const _HeroStat({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final labelColor = isDark ? Colors.white70 : AppColors.textSecondary;
    final valueColor = isDark ? Colors.white : AppColors.textPrimary;

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.caption.copyWith(color: labelColor),
          ),
          const SizedBox(height: 4),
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

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const _SectionHeader({
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtitleColor = isDark ? Colors.white54 : AppColors.textSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.h4.copyWith(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : AppColors.textPrimary,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: AppTypography.bodySmall.copyWith(color: subtitleColor),
          ),
        ],
      ],
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor =
        isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.fog;
    final baseText = isDark ? Colors.white : AppColors.textPrimary;
    final subtle = isDark ? Colors.white60 : AppColors.textSecondary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: borderColor),
            color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary,
          ),
          child: Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: isDark ? AppColors.bgPrimaryDark : Colors.white,
                  border: Border.all(color: borderColor),
                ),
                child: Icon(icon, color: baseText),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.bodyLarge.copyWith(
                        color: baseText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: AppTypography.caption.copyWith(color: subtle),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_rounded, color: subtle),
            ],
          ),
        ),
      ),
    );
  }
}

class _StreakPill extends StatelessWidget {
  final int days;

  const _StreakPill({required this.days});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background =
        isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondary;
    final borderColor =
        isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.fog;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor),
        color: background,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department_outlined,
            size: 16,
            color: textColor,
          ),
          const SizedBox(width: 6),
          Text(
            'Streak · ${days}d',
            style: AppTypography.caption.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
