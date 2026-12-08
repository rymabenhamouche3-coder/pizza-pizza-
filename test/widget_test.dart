import 'package:flutter_test/flutter_test.dart';
import 'package:pizza_pizza/main.dart';

void main() {
  testWidgets('Test de la page accueil', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('PIZZA PIZZA'), findsOneWidget);
    expect(find.text('Bienvenue chez Pizza Pizza'), findsOneWidget);
  });
}