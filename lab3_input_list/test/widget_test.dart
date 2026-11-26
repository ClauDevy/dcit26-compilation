import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_input_list/main.dart';

void main() {
  testWidgets('ADD appends an item and clears the field',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.tap(find.text('ADD'));
    await tester.pump();

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.byType(ListTile), findsOneWidget);
  });

  testWidgets('blank input is ignored', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.text('ADD'));
    await tester.pump();

    expect(find.byType(ListTile), findsNothing);
  });
}
