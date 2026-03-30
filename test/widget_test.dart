import 'package:flutter_test/flutter_test.dart';
import 'package:text/main.dart';

void main() {
  testWidgets('Onboarding screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DailyTarotApp());

    // Verify that onboarding text is present.
    expect(find.text('운명을 엿볼 시간이에요.'), findsOneWidget);
    expect(find.text('시작하기'), findsOneWidget);
  });
}
