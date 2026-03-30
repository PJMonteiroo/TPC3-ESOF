import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sofitware_tpc3/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('logs a meal and updates dashboard progress', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SoFitWareApp());
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('dashboard_consumed_text')), findsOneWidget);
    expect(find.byKey(const Key('dashboard_remaining_text')), findsOneWidget);
    expect(find.text('Consumed: 0 kcal'), findsOneWidget);
    expect(find.text('Remaining: 2000 kcal'), findsOneWidget);

    await tester.tap(find.byKey(const Key('open_add_meal_button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('meal_name_field')),
      'Chicken salad',
    );
    await tester.enterText(
      find.byKey(const Key('meal_calories_field')),
      '450',
    );

    await tester.tap(find.byKey(const Key('save_meal_button')));
    await tester.pumpAndSettle();

    expect(find.textContaining('logged successfully'), findsOneWidget);

    await tester.pageBack(); // go back to dashboard
    await tester.pumpAndSettle();

    // ✅ second pageBack() removed — only one navigation level exists

    expect(find.byKey(const Key('dashboard_consumed_text')), findsOneWidget);
    expect(find.byKey(const Key('dashboard_remaining_text')), findsOneWidget);
    expect(find.byKey(const Key('goal_status_chip')), findsOneWidget);

    expect(find.text('Consumed: 450 kcal'), findsOneWidget);
    expect(find.text('Remaining: 1550 kcal'), findsOneWidget);
    expect(find.text('Chicken salad'), findsOneWidget);
    expect(find.text('450 kcal'), findsOneWidget);
  });
}