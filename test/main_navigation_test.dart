import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kisahku_app/main.dart';

import 'support/fake_auth_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Explore tab and system back restore the initial view', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: MainNavigation(authService: FakeAuthService())),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.explore));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'judul-tidak-ditemukan');
    await tester.pumpAndSettle();
    expect(
      find.text('Novel tidak ditemukan. Coba ubah kata kunci atau filter.'),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.explore));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      '',
    );
    expect(find.text('Takdir di Dunia yang Terulang'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'judul-tidak-ditemukan');
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      '',
    );
    expect(find.text('Takdir di Dunia yang Terulang'), findsOneWidget);
  });
}
