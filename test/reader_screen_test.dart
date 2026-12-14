import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kisahku_app/data/expanded_novel_data.dart';
import 'package:kisahku_app/screens/reader_screen.dart';
import 'package:kisahku_app/services/reading_library_store.dart';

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
    expect(find.text('Buka bab terkunci?'), findsOneWidget);
    await tester.tap(find.text('Buka Bab'));
    await tester.pumpAndSettle();

    expect(find.text('Foto Lama'), findsOneWidget);
    expect(find.text('Rania menemukan sebuah foto.'), findsOneWidget);
  });

  testWidgets('returning to a previous chapter does not use coins', (
    tester,
  ) async {
    const title = 'Cerita Mundur Gratis';
    const chapters = [
      NovelChapter(title: 'Bab Satu', content: 'Isi bab satu.'),
      NovelChapter(title: 'Bab Dua', content: 'Isi bab dua.'),
      NovelChapter(title: 'Bab Tiga', content: 'Isi bab tiga.'),
    ];
    final store = ReadingLibraryStore.instance;
    await store.load();
    final initialBalance = store.coinBalance;

    await tester.pumpWidget(
      const MaterialApp(
        home: ReaderScreen(
          title: title,
          content: 'Isi bab satu.',
          chapters: chapters,
          initialChapter: 3,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Buka bab terkunci?'), findsOneWidget);
    await tester.tap(find.text('Buka Bab'));
    await tester.pumpAndSettle();
    expect(find.text('BAB 3'), findsOneWidget);
    expect(store.coinBalance, initialBalance - 20);

    await tester.tap(find.text('Sebelumnya'));
    await tester.pumpAndSettle();

    expect(find.text('BAB 2'), findsOneWidget);
    expect(find.text('Buka bab terkunci?'), findsNothing);
    expect(store.coinBalance, initialBalance - 20);
    expect(store.isChapterUnlocked(title, 2), isTrue);
  });

  testWidgets('offers top up when the reader has insufficient coins', (
    tester,
  ) async {
    final store = ReadingLibraryStore.instance;
    await store.load();
    var chapterToUnlock = 2;
    while (store.coinBalance >= ReadingLibraryStore.chapterUnlockCost) {
      await store.unlockChapter('Cerita Penghabis Koin', chapterToUnlock);
      chapterToUnlock++;
    }

    const chapters = [
      NovelChapter(title: 'Bab Pertama', content: 'Isi bab pertama.'),
      NovelChapter(title: 'Bab Kedua', content: 'Isi bab kedua.'),
    ];
    await tester.pumpWidget(
      MaterialApp(
        home: ReaderScreen(
          title: 'Cerita Tanpa Koin',
          content: 'Isi bab pertama.',
          chapters: chapters,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.format_list_bulleted));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bab 2: Bab Kedua'));
    await tester.pumpAndSettle();

    expect(find.text('Koin tidak cukup'), findsOneWidget);
    await tester.tap(find.text('Top Up'));
    await tester.pumpAndSettle();
    expect(find.text('Top Up Koin'), findsOneWidget);
  });
}
