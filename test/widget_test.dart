import 'package:flutter_test/flutter_test.dart';
import 'package:minute_shelf/src/app/minute_shelf_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('renders Minute Shelf dashboard shell', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await tester.pumpWidget(const MinuteShelfApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Minute Shelf'), findsOneWidget);
    expect(find.text('Capture'), findsOneWidget);
  });
}
