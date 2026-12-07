import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kisahku_app/data/novel_catalog.dart';
import 'package:kisahku_app/screens/detail_novel_screen.dart';
import 'package:kisahku_app/services/reading_library_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('switches to chapter list tab and opens selected chapter', (
    tester,
  ) async {
    const chapters = [
      NovelChapter(title: 'Awal', content: 'Isi bab pertama.'),
      NovelChapter(title: 'Pertemuan Kedua', content: 'Isi bab kedua.'),
    ];

    await tester.pumpWidget(
      const MaterialApp(
        home: DetailNovelScreen(
          title: 'Cerita Uji',
          author: 'Penulis Uji',
          imageUrl: '',
          genre: 'Fantasi',
          synopsis: 'Sinopsis singkat cerita uji.',
          content: 'Isi bab pertama.',
          rating: '4.8',
          votes: '100',
          status: 'Berjalan',
          availableChapterCount: 2,
          chapters: chapters,
        ),
      ),
    );

    expect(find.text('Sinopsis Cerita'), findsOneWidget);

    await tester.ensureVisible(find.text('Daftar Bab (2)'));
    await tester.tap(find.text('Daftar Bab (2)'));
    await tester.pumpAndSettle();

    final chapterTwo = find.text('Bab 2: Pertemuan Kedua');
    expect(chapterTwo, findsOneWidget);
    await tester.ensureVisible(chapterTwo);
    await tester.pumpAndSettle();
    await tester.tap(chapterTwo);
    await tester.pumpAndSettle();

    expect(find.text('Buka bab terkunci?'), findsOneWidget);
    expect(find.text('Buka Bab'), findsOneWidget);
    await tester.tap(find.text('Buka Bab'));
    await tester.pumpAndSettle();

    expect(find.text('BAB 2'), findsOneWidget);
    expect(find.text('Pertemuan Kedua'), findsOneWidget);
    expect(find.text('SERIAL GRATIS'), findsOneWidget);
  });

  testWidgets('opens a previously reached chapter from the chapter list free', (
    tester,
  ) async {
    const title = 'Cerita Akses Mundur';
    const chapters = [
      NovelChapter(title: 'Awal', content: 'Isi bab pertama.'),
      NovelChapter(title: 'Tengah', content: 'Isi bab kedua.'),
      NovelChapter(title: 'Akhir', content: 'Isi bab ketiga.'),
    ];
    await ReadingLibraryStore.instance.saveProgress(title, 3);

    await tester.pumpWidget(
      const MaterialApp(
        home: DetailNovelScreen(
          title: title,
          author: 'Penulis Uji',
          imageUrl: '',
          genre: 'Fantasi',
          synopsis: 'Sinopsis singkat cerita uji.',
          content: 'Isi bab pertama.',
          rating: '4.8',
          votes: '100',
          status: 'Berjalan',
          availableChapterCount: 3,
          chapters: chapters,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Daftar Bab (3)'));
    await tester.tap(find.text('Daftar Bab (3)'));
    await tester.pumpAndSettle();
    final chapterTwo = find.text('Bab 2: Tengah');
    await tester.ensureVisible(chapterTwo);
    await tester.tap(chapterTwo);
    await tester.pumpAndSettle();

    expect(find.text('Buka bab terkunci?'), findsNothing);
    expect(find.text('BAB 2'), findsOneWidget);
    expect(ReadingLibraryStore.instance.isChapterUnlocked(title, 2), isTrue);
  });
}
