import 'package:flutter_test/flutter_test.dart';
import 'package:kt7http/main.dart';

void main() {
  testWidgets('app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Посты'), findsOneWidget);
  });
}
