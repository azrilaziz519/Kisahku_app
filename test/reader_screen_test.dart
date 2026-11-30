import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kisahku_app/data/novel_catalog.dart';
import 'package:kisahku_app/screens/reader_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows only supplied content for novels without chapter data', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ReaderScreen(
          title: 'Gadis dari Masa Lalu',
          content: 'Rania menatap hujan dari jendela kafe.',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('BAB 1'), findsOneWidget);
    expect(find.text('Bab Pertama'), findsOneWidget);
    expect(find.text('Rania menatap hujan dari jendela kafe.'), findsOneWidget);
    expect(find.text('Awal Mula'), findsNothing);

    await tester.tap(find.byIcon(Icons.format_list_bulleted));
    await tester.pumpAndSettle();
    expect(find.text('Bab 1: Bab Pertama'), findsOneWidget);
    expect(find.byType(ListTile), findsOneWidget);
  });

  testWidgets('opens and navigates all twenty Alkimia chapters', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ReaderScreen(
          title: ReaderScreen.alkimiaNovelTitle,
          content: '',
          useAlkimiaChapters: true,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Awal Mula'), findsOneWidget);
    expect(
      find.textContaining('Di dalam laboratorium bawah tanah yang sunyi'),
      findsOneWidget,
    );
    await tester.tap(find.byIcon(Icons.format_list_bulleted));
    await tester.pumpAndSettle();
    expect(find.text('Bab 1: Awal Mula'), findsOneWidget);

    final lastChapter = find.text('Bab 20: Segel yang Baru');
    await tester.scrollUntilVisible(
      lastChapter,
      250,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(lastChapter);
    await tester.pumpAndSettle();

    expect(find.text('BAB 20'), findsOneWidget);
    expect(find.text('Segel yang Baru'), findsOneWidget);
  });

  testWidgets('opens and navigates supplied novel chapters', (tester) async {
    const chapters = [
      NovelChapter(title: 'Surat Pertama', content: 'Pesan awal untuk Rania.'),
      NovelChapter(title: 'Foto Lama', content: 'Rania menemukan sebuah foto.'),
    ];

    await tester.pumpWidget(
      const MaterialApp(
        home: ReaderScreen(
          title: 'Novel Uji Bab',
          content: 'Pesan awal untuk Rania.',
          chapters: chapters,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Surat Pertama'), findsOneWidget);
    expect(find.text('Pesan awal untuk Rania.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.format_list_bulleted));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bab 2: Foto Lama'));
    await tester.pumpAndSettle();

    expect(find.text('Foto Lama'), findsOneWidget);
    expect(find.text('Rania menemukan sebuah foto.'), findsOneWidget);
  });

  testWidgets('opens the twentieth chapter of a new catalog novel', (
    tester,
  ) async {
    final novel = NovelCatalog.byTitle('Akademi Sihir Sagara');
    final chapters = NovelCatalog.chaptersFor(novel);

    await tester.pumpWidget(
      MaterialApp(
        home: ReaderScreen(
          title: novel['title'] as String,
          content: novel['content'] as String,
          chapters: chapters,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.format_list_bulleted));
    await tester.pumpAndSettle();
    final lastChapter = find.text('Bab 20: Arus Baru');
    await tester.scrollUntilVisible(
      lastChapter,
      250,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(lastChapter);
    await tester.pumpAndSettle();

    expect(find.text('BAB 20'), findsOneWidget);
    expect(find.text('Arus Baru'), findsOneWidget);
  });
}
