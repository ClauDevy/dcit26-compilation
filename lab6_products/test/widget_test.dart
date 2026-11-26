import 'package:flutter_test/flutter_test.dart';
import 'package:lab6_products/main.dart';

void main() {
  testWidgets('tapping a product opens its details',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Notebook Set'));
    await tester.pumpAndSettle();

    expect(find.text('Product key: P-002'), findsOneWidget);
    expect(find.text('Rating: 4.2 / 5'), findsOneWidget);
  });
}