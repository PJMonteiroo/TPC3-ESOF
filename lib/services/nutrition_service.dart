import '../models/meal_entry.dart';

class NutritionService {
  NutritionService({
    required this.userName,
    required this.goal,
    required this.dailyCalorieGoal,
  });

  final String userName;
  final String goal;
  int dailyCalorieGoal;

  final List<MealEntry> _meals = [];

  List<MealEntry> get meals => List.unmodifiable(_meals);

  int get consumedCalories =>
      _meals.fold<int>(0, (sum, meal) => sum + meal.calories);

  int get remainingCalories => dailyCalorieGoal - consumedCalories;

  bool get hasMetGoal => consumedCalories <= dailyCalorieGoal;

  double get progressRatio {
    if (dailyCalorieGoal <= 0) return 0;
    final ratio = consumedCalories / dailyCalorieGoal;
    return ratio.clamp(0, 1.2);
  }

  String get goalStatusText {
    if (consumedCalories == dailyCalorieGoal) {
      return 'Daily goal achieved';
    }
    if (consumedCalories < dailyCalorieGoal) {
      return 'Within goal';
    }
    return 'Goal exceeded';
  }

  String get suggestion {
    switch (goal) {
      case 'Lose weight':
        return hasMetGoal
            ? 'Keep meals lighter and choose lean proteins with vegetables.'
            : 'Reduce heavy snacks and prefer lower-calorie meals today.';
      case 'Gain muscle':
        return 'Prioritize protein-rich meals and balanced carbs after training.';
      default:
        return 'Choose balanced meals and keep your nutrition consistent.';
    }
  }

  void addMeal({required String name, required int calories}) {
    _meals.insert(
      0,
      MealEntry(name: name, calories: calories, createdAt: DateTime.now()),
    );
  }
}
