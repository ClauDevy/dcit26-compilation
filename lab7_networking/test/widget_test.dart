import 'package:flutter_test/flutter_test.dart';
import 'package:lab7_networking/main.dart';

void main() {
  testWidgets('app starts and shows its title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Random User'), findsOneWidget);
  });
}
