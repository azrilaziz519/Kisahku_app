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

    final coverImages = tester.widgetList<Image>(
      find.byWidgetPredicate((widget) {
        if (widget is! Image) return false;
        final rawProvider = widget.image;
        final imageProvider = rawProvider is ResizeImage
            ? rawProvider.imageProvider
            : rawProvider;
        return imageProvider is AssetImage &&
            imageProvider.assetName ==
                'assets/novel_covers/alkimia_jiwa_abadi.jpg';
      }),
    );

    expect(coverImages, hasLength(3));
    expect(find.text('Novel Lainnya'), findsOneWidget);
    expect(find.text('Pangeran Kegelapan...'), findsNothing);
    expect(find.text('Bab Baru Diperbarui'), findsNothing);
  });

  testWidgets('opens the selected catalog novel detail from the dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: DashboardScreen(authService: FakeAuthService())),
    );

    final novelTitle = find.text('Sang Permaisuri Tirani');
    await tester.scrollUntilVisible(
      novelTitle,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(novelTitle);
    await tester.pumpAndSettle();

    expect(find.text('Novel Detail'), findsOneWidget);
    expect(novelTitle, findsOneWidget);
  });

  testWidgets('filters dashboard novels when selecting a category chip', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: DashboardScreen(authService: FakeAuthService())),
    );

    final romantisChip = find.text('Romantis');
    await tester.ensureVisible(romantisChip);
    await tester.pumpAndSettle();
    await tester.tap(romantisChip);
    await tester.pumpAndSettle();

    expect(find.text('Gadis dari Masa Lalu'), findsOneWidget);
    expect(find.text('Penguasa Bayangan'), findsNothing);
  });
}
