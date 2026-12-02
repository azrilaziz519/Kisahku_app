import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kisahku_app/services/reading_library_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('persists bookmarks and reading progress locally', () async {
    SharedPreferences.setMockInitialValues({});
    final store = ReadingLibraryStore.instance;
    const novel = SavedNovel(
      title: 'Novel Tes',
      author: 'Penulis',
      image: 'assets/novel.jpg',
      genre: 'Fantasi',
      synopsis: 'Sinopsis',
      content: 'Konten',
    );

    await store.toggleBookmark(novel);
    await store.saveProgress(novel.title, 3);

    final preferences = await SharedPreferences.getInstance();
    final savedNovels = preferences.getStringList('reading_library_bookmarks');
    final progress = jsonDecode(
      preferences.getString('reading_library_progress')!,
    ) as Map<String, dynamic>;

    expect(store.isBookmarked(novel.title), isTrue);
    expect(SavedNovel.fromJson(savedNovels!.single).title, novel.title);
    expect(progress[novel.title], 3);
    expect(store.lastReadChapter(novel.title), 3);
    expect(store.mostRecentTitle, novel.title);

    final initialCoins = store.coinBalance;
    await store.addCoins(100);
    final coinsBeforeUnlock = store.coinBalance;
    expect(store.isChapterUnlocked(novel.title, 2), isFalse);
    expect(await store.unlockChapter(novel.title, 2), isTrue);
    expect(store.isChapterUnlocked(novel.title, 2), isTrue);
    expect(store.coinBalance, coinsBeforeUnlock - 20);
    expect(await store.unlockChapter(novel.title, 2), isTrue);
    expect(store.coinBalance, coinsBeforeUnlock - 20);

    await store.updateReaderPreferences(fontSize: 18, theme: 'sepia');

    expect(store.coinBalance, initialCoins + 80);
    expect(store.readerFontSize, 18);
    expect(store.readerTheme, 'sepia');

    final unlockedChapters = jsonDecode(
      preferences.getString('reading_library_unlocked_chapters')!,
    ) as Map<String, dynamic>;
    expect(unlockedChapters[novel.title], [2]);

    var chapterToDrainCoins = 3;
    while (store.coinBalance >= ReadingLibraryStore.chapterUnlockCost) {
      await store.unlockChapter(novel.title, chapterToDrainCoins);
      chapterToDrainCoins++;
    }
    final balanceBeforeInsufficientUnlock = store.coinBalance;
    expect(
      await store.unlockChapter(novel.title, chapterToDrainCoins),
      isFalse,
    );
    expect(store.coinBalance, balanceBeforeInsufficientUnlock);
  });
}
