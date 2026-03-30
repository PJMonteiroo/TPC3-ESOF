import 'package:flutter/material.dart';

import '../services/nutrition_service.dart';

class MealLoggingScreen extends StatefulWidget {
  const MealLoggingScreen({super.key, required this.service});

  final NutritionService service;

  @override
  State<MealLoggingScreen> createState() => _MealLoggingScreenState();
}

class _MealLoggingScreenState extends State<MealLoggingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mealNameController = TextEditingController();
  final _caloriesController = TextEditingController();

  @override
  void dispose() {
    _mealNameController.dispose();
    _caloriesController.dispose();
    super.dispose();
  }

  void _saveMeal() {
    if (!_formKey.currentState!.validate()) return;

    final calories = int.parse(_caloriesController.text.trim());
    final mealName = _mealNameController.text.trim();

    widget.service.addMeal(name: mealName, calories: calories);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Meal "$mealName" logged successfully with $calories kcal.',
          key: const Key('meal_success_message'),
        ),
      ),
    );

    Future<void>.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log meal')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: 'Breakfast',
                decoration: const InputDecoration(
                  labelText: 'Meal type',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Breakfast', child: Text('Breakfast')),
                  DropdownMenuItem(value: 'Lunch', child: Text('Lunch')),
                  DropdownMenuItem(value: 'Dinner', child: Text('Dinner')),
                  DropdownMenuItem(value: 'Snack', child: Text('Snack')),
                ],
                onChanged: (_) {},
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const Key('meal_name_field'),
                controller: _mealNameController,
                decoration: const InputDecoration(
                  labelText: 'Meal name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a meal name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const Key('meal_calories_field'),
                controller: _caloriesController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Calories',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final parsed = int.tryParse(value?.trim() ?? '');
                  if (parsed == null || parsed <= 0) {
                    return 'Please enter a valid calorie value';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                key: const Key('save_meal_button'),
                onPressed: _saveMeal,
                child: const Text('Save meal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
