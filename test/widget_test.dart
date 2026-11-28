
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_assistant/main.dart';

void main() {
  testWidgets('Hotel Assistant app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const HotelAssistantApp());

    expect(find.text('AKARI'), findsOneWidget);
  });
}
