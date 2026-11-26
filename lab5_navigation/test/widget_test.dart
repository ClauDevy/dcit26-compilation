import 'package:flutter_test/flutter_test.dart';
import 'package:lab5_navigation/main.dart';

void main() {
  testWidgets('Home opens Profile and GO HOME returns Home',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('OPEN PROFILE'));
    await tester.pumpAndSettle();
    expect(find.text('GO HOME'), findsOneWidget);

    await tester.tap(find.text('GO HOME'));
    await tester.pumpAndSettle();
    expect(find.text('OPEN PROFILE'), findsOneWidget);
  });
}