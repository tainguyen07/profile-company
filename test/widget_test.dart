import 'package:flutter_test/flutter_test.dart';
import 'package:stacklabs/main.dart';

void main() {
  testWidgets('App renders without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const StackLabsApp());
    expect(find.text('Stack'), findsWidgets);
  });
}
