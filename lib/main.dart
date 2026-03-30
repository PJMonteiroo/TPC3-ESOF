import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';
import 'services/nutrition_service.dart';

void main() {
  runApp(const SoFitWareApp());
}

class SoFitWareApp extends StatelessWidget {
  const SoFitWareApp({super.key});

  @override
  Widget build(BuildContext context) {
    final service = NutritionService(
      userName: 'Pedro',
      goal: 'Lose weight',
      dailyCalorieGoal: 2000,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SoFitWare',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: DashboardScreen(service: service),
    );
  }
}
