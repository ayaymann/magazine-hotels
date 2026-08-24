import 'package:flutter_test/flutter_test.dart';
import 'package:magazine/main.dart';

void main() {
  testWidgets('Verify magazine app renders header text', (WidgetTester tester) async {
    await tester.pumpWidget(const MagazineApp());
    expect(find.text('Available Hotels'), findsOneWidget);
  });
}