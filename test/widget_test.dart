import 'package:flutter_test/flutter_test.dart';
import 'package:masakin/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Masakin opens login page when no session exists', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MasakinApp());
    await tester.pumpAndSettle();

    expect(find.text('Masakin\ndi rumah'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
