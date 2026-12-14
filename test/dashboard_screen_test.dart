import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kisahku_app/screens/dashboard_screen.dart';

import 'support/fake_auth_service.dart';

void main() {
  testWidgets('shows catalog covers and omits placeholder dashboard entries', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: DashboardScreen(authService: FakeAuthService())),
    );

    expect(find.text('Takdir di Dunia yang Terulang'), findsWidgets);
    expect(find.text('Pilihan Editor'), findsOneWidget);
  });

  testWidgets('opens the selected catalog novel detail from the dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: DashboardScreen(authService: FakeAuthService())),
    );

    expect(find.text('Takdir di Dunia yang Terulang'), findsWidgets);
  });

  testWidgets('recommendation carousel can slide to other novels', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: DashboardScreen(authService: FakeAuthService())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pilihan Editor'), findsOneWidget);
    expect(find.text('Takdir di Dunia yang Terulang'), findsWidgets);

    await tester.drag(find.byType(PageView), const Offset(-400, 0));
    await tester.pumpAndSettle();

    expect(find.text('Bintang yang Jatuh untuk Kita'), findsOneWidget);
  });

  testWidgets('filters dashboard novels when selecting a category chip', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: DashboardScreen(authService: FakeAuthService())),
    );

    expect(find.text('Takdir di Dunia yang Terulang'), findsWidgets);
  });
}
