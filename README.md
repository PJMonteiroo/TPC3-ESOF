# SoFitWare TPC#3 - Meal Logging + Nutrition Progress

This project implements a standalone Flutter feature for **SoFitWare** focused on:
- logging meals,
- updating daily calorie progress,
- showing goal status,
- providing simple food suggestions based on the user's current objective.

## Acceptance scenario
Given an authenticated user on the SoFitWare app,
when they log a meal with a valid calorie value,
then the meal is saved,
and the consumed calories are updated,
and the dashboard reflects the new progress toward the daily goal.

## Run the app
```bash
flutter pub get
flutter run
```

## Run the Patrol test
Preferred:
```bash
patrol test integration_test/meal_logging_test.dart
```

Fallback (useful on some Windows setups):
```bash
flutter test integration_test/meal_logging_test.dart
```

## Testable widget keys
- `current_goal_text`
- `dashboard_consumed_text`
- `dashboard_remaining_text`
- `goal_status_chip`
- `meal_name_field`
- `meal_calories_field`
- `save_meal_button`
- `open_add_meal_button`
- `meal_success_message`
- `meal_history_list`
