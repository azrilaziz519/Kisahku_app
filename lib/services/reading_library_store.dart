import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

@immutable
class SavedNovel {
  const SavedNovel({
    required this.title,
    required this.author,
    required this.image,
    required this.genre,
    required this.synopsis,
    required this.content,
  });

  final String title;
  final String author;
  final String image;
  final String genre;
  final String synopsis;
  final String content;

  factory SavedNovel.fromMap(Map<String, dynamic> data) {
    String readString(String key) {
      final value = data[key];
      if (value is! String) {
        throw FormatException('Novel field "$key" must be a string.');
      }
      return value;
    }

    return SavedNovel(
      title: readString('title'),
      author: readString('author'),
      image: readString('image'),
      genre: readString('genre'),
      synopsis: readString('synopsis'),
      content: readString('content'),
    );
  }

  factory SavedNovel.fromJson(String source) {
    final decoded = jsonDecode(source);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Saved novel must be a JSON object.');
    }
    return SavedNovel.fromMap(decoded);
  }

  String toJson() => jsonEncode({
    'title': title,
    'author': author,
    'image': image,
    'genre': genre,
    'synopsis': synopsis,
    'content': content,
  });
}

class ReadingLibraryStore extends ChangeNotifier {
  ReadingLibraryStore._();

  static final ReadingLibraryStore instance = ReadingLibraryStore._();
  static const _bookmarksKey = 'reading_library_bookmarks';
  static const _progressKey = 'reading_library_progress';
  static const _recentKey = 'reading_library_recent';
  static const _coinsKey = 'reading_library_coins';
  static const _unlockedChaptersKey = 'reading_library_unlocked_chapters';
  static const _catalogResetKey = 'reading_library_catalog_reset_v1';
  static const _fontSizeKey = 'reading_library_font_size';
  static const _readerThemeKey = 'reading_library_reader_theme';
  static const int defaultCoins = 340;
  static const int chapterUnlockCost = 20;

  final Map<String, SavedNovel> _bookmarks = {};
  final Map<String, int> _progress = {};
  final Map<String, Set<int>> _unlockedChapters = {};
  final List<String> _recentTitles = [];
  int _coinBalance = defaultCoins;
  double _readerFontSize = 16.0;
  String _readerTheme = 'dark';
  Future<void>? _loading;
  bool _loaded = false;

  List<SavedNovel> get bookmarkedNovels => List.unmodifiable(_bookmarks.values);
  Map<String, int> get readingProgress => Map.unmodifiable(_progress);
  List<String> get recentTitles => List.unmodifiable(_recentTitles);
  String? get mostRecentTitle =>
      _recentTitles.isNotEmpty ? _recentTitles.first : null;
  int get coinBalance => _coinBalance;
  double get readerFontSize => _readerFontSize;
  String get readerTheme => _readerTheme;

  bool isBookmarked(String title) => _bookmarks.containsKey(title);

  int? lastReadChapter(String title) => _progress[title];

  bool isChapterUnlocked(String title, int chapter) =>
      chapter <= 1 || (_unlockedChapters[title]?.contains(chapter) ?? false);

  Future<void> load() async {
    if (_loaded) return;
    final pendingLoad = _loading;
    if (pendingLoad != null) {
      await pendingLoad;
      return;
    }

    final loadFuture = _loadFromPreferences();
    _loading = loadFuture;
    try {
      await loadFuture;
      _loaded = true;
      notifyListeners();
    } finally {
      _loading = null;
    }
  }

  Future<void> _loadFromPreferences() async {
    final preferences = await SharedPreferences.getInstance();
    if (preferences.getBool(_catalogResetKey) != true) {
      await preferences.remove(_bookmarksKey);
      await preferences.remove(_progressKey);
      await preferences.remove(_recentKey);
      await preferences.remove(_unlockedChaptersKey);
      if (!await preferences.setBool(_catalogResetKey, true)) {
        throw StateError('Could not save the catalog reset state.');
      }
    }

    final savedNovels = preferences.getStringList(_bookmarksKey) ?? [];
    for (final savedNovel in savedNovels) {
      final novel = SavedNovel.fromJson(savedNovel);
      _bookmarks[novel.title] = novel;
    }

    final savedCoins = preferences.getInt(_coinsKey);
    if (savedCoins != null && savedCoins >= 0) {
      _coinBalance = savedCoins;
    }

    final unlockedChaptersJson = preferences.getString(_unlockedChaptersKey);
    if (unlockedChaptersJson != null) {
      final decodedChapters = jsonDecode(unlockedChaptersJson);
      if (decodedChapters is! Map<String, dynamic>) {
        throw const FormatException('Unlocked chapters must be a JSON object.');
      }
      for (final entry in decodedChapters.entries) {
        final chapters = entry.value;
        if (chapters is! List<dynamic> ||
            chapters.any((chapter) => chapter is! int || chapter < 2)) {
          throw FormatException(
            'Unlocked chapters for "${entry.key}" are invalid.',
          );
        }
        _unlockedChapters[entry.key] = chapters.cast<int>().toSet();
      }
    }

    final savedFontSize = preferences.getDouble(_fontSizeKey);
    if (savedFontSize != null && savedFontSize >= 12 && savedFontSize <= 28) {
      _readerFontSize = savedFontSize;
    }

    final savedTheme = preferences.getString(_readerThemeKey);
    if (savedTheme == 'dark' ||
        savedTheme == 'sepia' ||
        savedTheme == 'light') {
      _readerTheme = savedTheme!;
    }

    final savedRecent = preferences.getStringList(_recentKey);
    if (savedRecent != null) {
      _recentTitles
        ..clear()
        ..addAll(savedRecent);
    }

    final progressJson = preferences.getString(_progressKey);
    if (progressJson == null) return;

    final decodedProgress = jsonDecode(progressJson);
    if (decodedProgress is! Map<String, dynamic>) {
      throw const FormatException('Reading progress must be a JSON object.');
    }

    for (final entry in decodedProgress.entries) {
      final chapter = entry.value;
      if (chapter is int && chapter > 0) {
        _progress[entry.key] = chapter;
        if (!_recentTitles.contains(entry.key)) {
          _recentTitles.add(entry.key);
        }
      }
    }
  }

  Future<void> toggleBookmark(SavedNovel novel) async {
    await load();
    final previous = _bookmarks.remove(novel.title);
    if (previous == null) {
      _bookmarks[novel.title] = novel;
    }

    try {
      final preferences = await SharedPreferences.getInstance();
      final saved = _bookmarks.values.map((book) => book.toJson()).toList();
      if (!await preferences.setStringList(_bookmarksKey, saved)) {
        throw StateError('Could not save bookmarked novels.');
      }
    } catch (_) {
      if (previous == null) {
        _bookmarks.remove(novel.title);
      } else {
        _bookmarks[novel.title] = previous;
      }
      rethrow;
    }

    notifyListeners();
  }

  Future<void> saveProgress(String title, int chapter) async {
    if (title.trim().isEmpty || chapter < 1) {
      throw ArgumentError('A title and positive chapter number are required.');
    }

    await load();
    final previous = _progress[title];
    final previousRecent = List<String>.from(_recentTitles);
    _progress[title] = chapter;
    _recentTitles
      ..remove(title)
      ..insert(0, title);

    try {
      final preferences = await SharedPreferences.getInstance();
      if (!await preferences.setString(_progressKey, jsonEncode(_progress))) {
        throw StateError('Could not save reading progress.');
      }
      await preferences.setStringList(_recentKey, _recentTitles);
    } catch (_) {
      if (previous == null) {
        _progress.remove(title);
      } else {
        _progress[title] = previous;
      }
      _recentTitles
        ..clear()
        ..addAll(previousRecent);
      rethrow;
    }

    notifyListeners();
  }

  Future<void> addCoins(int amount) async {
    if (amount <= 0) return;
    await load();
    final previous = _coinBalance;
    _coinBalance += amount;
    try {
      final preferences = await SharedPreferences.getInstance();
      if (!await preferences.setInt(_coinsKey, _coinBalance)) {
        throw StateError('Could not save coin balance.');
      }
    } catch (_) {
      _coinBalance = previous;
      rethrow;
    }
    notifyListeners();
  }

  Future<bool> unlockChapter(String title, int chapter) async {
    if (title.trim().isEmpty || chapter < 1) {
      throw ArgumentError('A title and positive chapter number are required.');
    }
    if (chapter == 1) return true;

    await load();
    if (isChapterUnlocked(title, chapter)) return true;
    if (_coinBalance < chapterUnlockCost) return false;

    final previousBalance = _coinBalance;
    final previousChapters = {
      for (final entry in _unlockedChapters.entries)
        entry.key: Set<int>.from(entry.value),
    };
    final preferences = await SharedPreferences.getInstance();
    final previousEncodedChapters = jsonEncode(
      previousChapters.map(
        (novelTitle, chapters) =>
            MapEntry(novelTitle, (chapters.toList()..sort())),
      ),
    );
    final unlocked = _unlockedChapters.putIfAbsent(title, () => <int>{});
    unlocked.add(chapter);
    _coinBalance -= chapterUnlockCost;
    var chaptersSaved = false;
    var balanceWriteAttempted = false;

    try {
      final encodedChapters = jsonEncode(
        _unlockedChapters.map(
          (novelTitle, chapters) =>
              MapEntry(novelTitle, (chapters.toList()..sort())),
        ),
      );
      if (!await preferences.setString(_unlockedChaptersKey, encodedChapters)) {
        throw StateError('Could not save unlocked chapters.');
      }
      chaptersSaved = true;
      balanceWriteAttempted = true;
      if (!await preferences.setInt(_coinsKey, _coinBalance)) {
        throw StateError('Could not save coin balance for chapter unlock.');
      }
    } catch (_) {
      _coinBalance = previousBalance;
      _unlockedChapters
        ..clear()
        ..addAll(previousChapters);
      if (chaptersSaved &&
          !await preferences.setString(
            _unlockedChaptersKey,
            previousEncodedChapters,
          )) {
        throw StateError('Could not roll back unlocked chapter data.');
      }
      if (balanceWriteAttempted &&
          !await preferences.setInt(_coinsKey, previousBalance)) {
        throw StateError('Could not roll back coin balance.');
      }
      rethrow;
    }

    notifyListeners();
    return true;
  }

  Future<void> markPreviousChapterAccessible(String title, int chapter) async {
    if (title.trim().isEmpty || chapter < 1) {
      throw ArgumentError('A title and positive chapter number are required.');
    }
    if (chapter == 1) return;

    await load();
    if (isChapterUnlocked(title, chapter)) return;

    final previousChapters = {
      for (final entry in _unlockedChapters.entries)
        entry.key: Set<int>.from(entry.value),
    };
    _unlockedChapters.putIfAbsent(title, () => <int>{}).add(chapter);

    try {
      final preferences = await SharedPreferences.getInstance();
      final encodedChapters = jsonEncode(
        _unlockedChapters.map(
          (novelTitle, chapters) =>
              MapEntry(novelTitle, (chapters.toList()..sort())),
        ),
      );
      if (!await preferences.setString(_unlockedChaptersKey, encodedChapters)) {
        throw StateError('Could not save previous chapter access.');
      }
    } catch (_) {
      _unlockedChapters
        ..clear()
        ..addAll(previousChapters);
      rethrow;
    }

    notifyListeners();
  }

  Future<void> updateReaderPreferences({
    double? fontSize,
    String? theme,
  }) async {
    await load();
    if (fontSize != null) {
      _readerFontSize = fontSize.clamp(13.0, 24.0).toDouble();
    }
    if (theme == 'dark' || theme == 'sepia' || theme == 'light') {
      _readerTheme = theme!;
    }
    final preferences = await SharedPreferences.getInstance();
    await preferences.setDouble(_fontSizeKey, _readerFontSize);
    await preferences.setString(_readerThemeKey, _readerTheme);
    notifyListeners();
  }
}
