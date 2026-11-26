import 'package:flutter_test/flutter_test.dart';
import 'package:lab4_modal/main.dart';

void main() {
  testWidgets('button opens the modal and CLOSE dismisses it',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('OPEN MODAL'));
    await tester.pumpAndSettle();
    expect(find.text('CLOSE'), findsOneWidget);

    await tester.tap(find.text('CLOSE'));
    await tester.pumpAndSettle();
    expect(find.text('CLOSE'), findsNothing);
  });
}
