import 'package:flutter_test/flutter_test.dart';
import 'package:lab2_student_profile/main.dart';

void main() {
  testWidgets('shows all six profile fields', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    for (final String label in <String>[
      'Name',
      'Age',
      'Course / Year / Section',
      'About me',
      'Achievements',
      'Skills',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
  });
}
