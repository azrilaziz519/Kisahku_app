import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kisahku_app/screens/explore_screen.dart';

import 'support/fake_auth_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows empty state when the catalog has no stories', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: ExploreScreen(authService: FakeAuthService())),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Novel tidak ditemukan. Coba ubah kata kunci atau filter.'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextField), 'tidak-ada-judul');
    await tester.pumpAndSettle();
    expect(
      find.text('Novel tidak ditemukan. Coba ubah kata kunci atau filter.'),
      findsOneWidget,
    );
  });
}
