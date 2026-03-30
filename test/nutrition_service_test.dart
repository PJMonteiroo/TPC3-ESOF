import 'package:flutter_test/flutter_test.dart';
import 'package:sofitware_tpc3/services/nutrition_service.dart';

void main() {
  test('adding a meal updates consumed and remaining calories', () {
    final service = NutritionService(
      userName: 'Pedro',
      goal: 'Lose weight',
      dailyCalorieGoal: 2000,
    );

    service.addMeal(name: 'Chicken salad', calories: 450);

    expect(service.consumedCalories, 450);
    expect(service.remainingCalories, 1550);
    expect(service.goalStatusText, 'Within goal');
  });
}
