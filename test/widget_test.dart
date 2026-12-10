import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bitebook/main.dart';
import 'package:bitebook/models/meal.dart';
import 'package:bitebook/screens/about_screen.dart';

void main() {
  testWidgets('BiteBook shows its main navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BiteBookApp());

    expect(find.text('BiteBook'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
  });

  testWidgets('About screen shows student details and its portrait asset', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AboutScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Name: Vihangi Vithanachchi'), findsOneWidget);
    expect(find.text('Student ID: 2024991198'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/profile_portrait.png',
      ),
      findsOneWidget,
    );
  });

  test('Meal.fromJson accepts short filter results', () {
    final meal = Meal.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strMealThumb': 'https://example.com/meal.jpg',
    });

    expect(meal.id, '52772');
    expect(meal.name, 'Teriyaki Chicken Casserole');
    expect(meal.category, '');
    expect(meal.ingredients, isEmpty);
  });

  test('Meal.fromJson combines recipe ingredients and measures', () {
    final meal = Meal.fromJson({
      'idMeal': '1',
      'strIngredient1': 'Chicken',
      'strMeasure1': '500g',
      'strIngredient2': 'Salt',
      'strMeasure2': '',
    });

    expect(meal.ingredients, ['Chicken - 500g', 'Salt']);
  });
}
