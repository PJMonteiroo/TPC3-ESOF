import 'package:flutter/material.dart';

import '../services/nutrition_service.dart';
import 'meal_logging_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.service});

  final NutritionService service;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Future<void> _openMealLogging() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MealLoggingScreen(service: widget.service),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    return Scaffold(
      appBar: AppBar(
        title: const Text('SoFitWare'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back, ${service.userName}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Current goal: ${service.goal}',
                    key: const Key('current_goal_text'),
                  ),
                  const SizedBox(height: 4),
                  Text('Daily target: ${service.dailyCalorieGoal} kcal'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily nutrition progress',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: service.progressRatio),
                  const SizedBox(height: 12),
                  Text(
                    'Consumed: ${service.consumedCalories} kcal',
                    key: const Key('dashboard_consumed_text'),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Remaining: ${service.remainingCalories} kcal',
                    key: const Key('dashboard_remaining_text'),
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    key: const Key('goal_status_chip'),
                    label: Text(service.goalStatusText),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Today suggestion',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(service.suggestion),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            key: const Key('open_add_meal_button'),
            onPressed: _openMealLogging,
            icon: const Icon(Icons.restaurant_menu),
            label: const Text('Log meal'),
          ),
          const SizedBox(height: 16),
          Text(
            'Recent meals',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (service.meals.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No meals logged yet.'),
              ),
            )
          else
            Card(
              child: Column(
                key: const Key('meal_history_list'),
                children: service.meals
                    .map(
                      (meal) => ListTile(
                        leading: const Icon(Icons.local_dining),
                        title: Text(meal.name),
                        subtitle: Text(
                          '${meal.createdAt.hour.toString().padLeft(2, '0')}:${meal.createdAt.minute.toString().padLeft(2, '0')}',
                        ),
                        trailing: Text('${meal.calories} kcal'),
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }
}
