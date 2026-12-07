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

  testWidgets('finds a novel by one of its chapter titles', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: ExploreScreen(authService: FakeAuthService())),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Gerbang yang Berbisik');
    await tester.pumpAndSettle();

    expect(find.text('Peta Tanpa Nama'), findsOneWidget);
    expect(find.text('Bab cocok: Gerbang yang Berbisik'), findsOneWidget);
    await tester.tap(find.text('Peta Tanpa Nama'));
    await tester.pumpAndSettle();

    expect(find.text('Buka bab terkunci?'), findsOneWidget);
    await tester.tap(find.text('Buka Bab'));
    await tester.pumpAndSettle();

    expect(find.text('BAB 2'), findsOneWidget);
    expect(find.text('Gerbang yang Berbisik'), findsOneWidget);
    expect(
      find.textContaining('Kota itu berdiri di balik hutan'),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate((widget) {
        if (widget is! Image) return false;
        final provider = widget.image;
        final imageProvider = provider is ResizeImage
            ? provider.imageProvider
            : provider;
        return imageProvider is AssetImage &&
            imageProvider.assetName ==
                'assets/story_illustrations/kota_yang_mengingat_nama_bab_02.png';
      }),
      findsOneWidget,
    );
  });

  testWidgets('opens a matching chapter from an existing novel', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: ExploreScreen(authService: FakeAuthService())),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Kunci di Balik Cermin');
    await tester.pumpAndSettle();

    expect(find.text('Gadis dari Masa Lalu'), findsOneWidget);
    await tester.tap(find.text('Gadis dari Masa Lalu'));
    await tester.pumpAndSettle();

    expect(find.text('Buka bab terkunci?'), findsOneWidget);
    await tester.tap(find.text('Buka Bab'));
    await tester.pumpAndSettle();

    expect(find.text('BAB 2'), findsOneWidget);
    expect(find.text('Kunci di Balik Cermin'), findsOneWidget);
  });

  testWidgets('opens a new novel from Explore and reads its first chapter', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: ExploreScreen(authService: FakeAuthService())),
    );
    await tester.pumpAndSettle();

    final title = find.text('Mahkota Pasir');
    await tester.scrollUntilVisible(
      title,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(title);
    await tester.pumpAndSettle();

    expect(find.text('Novel Detail'), findsOneWidget);
    expect(title, findsOneWidget);

    await tester.tap(find.text('Mulai Baca (Bab 1)'));
    await tester.pumpAndSettle();

    expect(find.text('BAB 1'), findsOneWidget);
    expect(find.text('Takhta yang Kering'), findsOneWidget);
  });

  testWidgets('category and trending filters immediately update novels', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: ExploreScreen(authService: FakeAuthService())),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Filter novel'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fantasi').last);
    await tester.pumpAndSettle();

    expect(find.text('Penjaga Gerbang Embun'), findsOneWidget);
    expect(find.text('Surat Terakhir di Stasiun Senja'), findsNothing);

    await tester.enterText(find.byType(TextField), 'tidak-ada-judul');
    await tester.pumpAndSettle();
    expect(
      find.text('Novel tidak ditemukan. Coba ubah kata kunci atau filter.'),
      findsOneWidget,
    );

    await tester.tap(find.text('#Reinkarnasi'));
    await tester.pumpAndSettle();
    expect(find.text('Reinkarnasi di Dunia Tanpa Matahari'), findsOneWidget);
    expect(find.text('Penjaga Gerbang Embun'), findsNothing);
  });
}
