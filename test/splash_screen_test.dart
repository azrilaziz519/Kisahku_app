import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kisahku_app/screens/dashboard_screen.dart';
import 'package:kisahku_app/screens/login_screen.dart';
import 'package:kisahku_app/screens/splash_screen.dart';
import 'support/fake_auth_service.dart';

void main() {
  testWidgets('routes from SplashScreen to LoginScreen when unauthenticated', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SplashScreen(
          splashDuration: const Duration(milliseconds: 50),
          checkAutoLogin: () async => false,
          authService: FakeAuthService(),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 60));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('routes from SplashScreen to MainNavigation when session is active', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SplashScreen(
          splashDuration: const Duration(milliseconds: 50),
          checkAutoLogin: () async => true,
          authService: FakeAuthService(),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 60));
    await tester.pumpAndSettle();

    expect(find.byType(DashboardScreen), findsOneWidget);
  });
}
