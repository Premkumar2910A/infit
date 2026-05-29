import 'food_item.dart';

/// Meal model
/// Represents a logged meal (breakfast, lunch, dinner, snack)
class Meal {
  final String id;
  final String userId;
  final DateTime timestamp;
  final String mealType; // "breakfast", "lunch", "dinner", "snack"
  final List<FoodItem> items;
  final String? photoPath; // Local path to photo
  final String? photoUrl; // Cloud storage URL (later)
  final double confidence; // AI confidence (0.0 - 1.0)

  Meal({
    required this.id,
    required this.userId,
    required this.timestamp,
    required this.mealType,
    required this.items,
    this.photoPath,
    this.photoUrl,
    this.confidence = 1.0,
  });

  /// Calculate total calories for this meal
  double get totalCalories {
    return items.fold(0, (sum, item) => sum + item.totalCalories);
  }

  /// Calculate total protein for this meal
  double get totalProtein {
    return items.fold(0, (sum, item) => sum + item.totalProtein);
  }

  /// Calculate total carbs for this meal
  double get totalCarbs {
    return items.fold(0, (sum, item) => sum + item.totalCarbs);
  }

  /// Calculate total fat for this meal
  double get totalFat {
    return items.fold(0, (sum, item) => sum + item.totalFat);
  }

  /// Calculate total fiber for this meal
  double get totalFiber {
    return items.fold(0, (sum, item) => sum + item.totalFiber);
  }

  /// Get formatted time (e.g., "8:30 AM")
  String get formattedTime {
    final hour = timestamp.hour;
    final minute = timestamp.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }

  /// Get meal icon emoji
  String get mealIcon {
    switch (mealType.toLowerCase()) {
      case 'breakfast':
        return '🌅';
      case 'lunch':
        return '☀️';
      case 'dinner':
        return '🌙';
      case 'snack':
        return '🍎';
      default:
        return '🍽️';
    }
  }

  /// Copy with method
  Meal copyWith({
    String? id,
    String? userId,
    DateTime? timestamp,
    String? mealType,
    List<FoodItem>? items,
    String? photoPath,
    String? photoUrl,
    double? confidence,
  }) {
    return Meal(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      timestamp: timestamp ?? this.timestamp,
      mealType: mealType ?? this.mealType,
      items: items ?? this.items,
      photoPath: photoPath ?? this.photoPath,
      photoUrl: photoUrl ?? this.photoUrl,
      confidence: confidence ?? this.confidence,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'timestamp': timestamp.toIso8601String(),
      'mealType': mealType,
      'items': items.map((item) => item.toJson()).toList(),
      'photoPath': photoPath,
      'photoUrl': photoUrl,
      'confidence': confidence,
    };
  }

  /// Create from JSON
  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['id'] as String,
      userId: json['userId'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      mealType: json['mealType'] as String,
      items: (json['items'] as List)
          .map((item) => FoodItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      photoPath: json['photoPath'] as String?,
      photoUrl: json['photoUrl'] as String?,
      confidence: (json['confidence'] as num?)?.toDouble() ?? 1.0,
    );
  }
}
