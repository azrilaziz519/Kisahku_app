import 'package:flutter/material.dart';

import '../data/novel_catalog.dart';
import '../services/auth_service.dart';
import '../services/reading_library_store.dart';
import '../theme/app_theme.dart';
import '../widgets/coin_badge.dart';
import '../widgets/novel_cover_image.dart';
import '../widgets/user_avatar.dart';
import 'reader_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({
    super.key,
    this.onTopUpTap,
    this.onProfileTap,
    this.authService,
  });

  final VoidCallback? onTopUpTap;
  final VoidCallback? onProfileTap;
  final AuthService? authService;

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibrarySearchDelegate extends SearchDelegate<void> {
  _LibrarySearchDelegate(this._books, this._onSelectBook);

  final List<String> _books;
  final ValueChanged<String> _onSelectBook;

  @override
  ThemeData appBarTheme(BuildContext context) => Theme.of(context).copyWith(
    scaffoldBackgroundColor: AppTheme.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppTheme.background,
      foregroundColor: Colors.white,
    ),
  );

  @override
  List<Widget> buildActions(BuildContext context) => [
    IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () => close(context, null),
  );

  @override
  Widget buildResults(BuildContext context) => buildSuggestions(context);

  @override
  Widget buildSuggestions(BuildContext context) {
    final results = _books
        .where((book) => book.toLowerCase().contains(query.toLowerCase()))
        .toList();
    if (results.isEmpty) {
      return Container(
        color: AppTheme.background,
        alignment: Alignment.center,
        child: const Text(
          'Novel tidak ditemukan di Rak Buku.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      );
    }
    return Container(
      color: AppTheme.background,
      child: ListView(
        children: results
            .map(
              (book) => ListTile(
                leading: const Icon(Icons.book, color: AppTheme.primary),
                title: Text(book, style: const TextStyle(color: Colors.white)),
                trailing: const Icon(
                  Icons.play_arrow,
                  color: AppTheme.accentGold,
                ),
                onTap: () {
                  close(context, null);
                  _onSelectBook(book);
                },
              ),
            )
            .toList(),
      ),
    );
  }
}

class _LibraryScreenState extends State<LibraryScreen> {
  final ReadingLibraryStore _libraryStore = ReadingLibraryStore.instance;
  int _selectedTab = 0;
  String _sortMode = 'terbaru';

  @override
  void initState() {
    super.initState();
    _libraryStore.addListener(_handleLibraryChange);
    _loadLibrary();
  }

  Future<void> _loadLibrary() async {
    try {
      await _libraryStore.load();
    } catch (error, stackTrace) {
      debugPrint('Failed to load reading library: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  void _handleLibraryChange() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _libraryStore.removeListener(_handleLibraryChange);
    super.dispose();
  }

  Future<void> _showSortOptions() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppTheme.cardColor,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Text(
                'Urutkan Daftar',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              title: const Text('Terbaru', style: TextStyle(color: Colors.white)),
              trailing: _sortMode == 'terbaru'
                  ? const Icon(Icons.check, color: AppTheme.accentGold)
                  : null,
              onTap: () => Navigator.pop(context, 'terbaru'),
            ),
            ListTile(
              title: const Text(
                'Judul (A-Z)',
                style: TextStyle(color: Colors.white),
              ),
              trailing: _sortMode == 'judul'
                  ? const Icon(Icons.check, color: AppTheme.accentGold)
                  : null,
              onTap: () => Navigator.pop(context, 'judul'),
            ),
            ListTile(
              title: const Text(
                'Progres Tertinggi',
                style: TextStyle(color: Colors.white),
              ),
              trailing: _sortMode == 'progres'
                  ? const Icon(Icons.check, color: AppTheme.accentGold)
                  : null,
              onTap: () => Navigator.pop(context, 'progres'),
            ),
          ],
        ),
      ),
    );
    if (selected != null && mounted) {
      setState(() => _sortMode = selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAppBar(),
              _buildTabBar(),
              _buildReadingTarget(),
              _buildListHeader(),
              _buildBookList(),
              _buildQuoteCard(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // 1. APP BAR (Anti-Overflow)
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: AppTheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'KisahKu',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Rak Buku',
                  style: TextStyle(fontSize: 10, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white, size: 20),
            onPressed: () => showSearch<void>(
              context: context,
              delegate: _LibrarySearchDelegate(
                _libraryStore.bookmarkedNovels
                    .map((novel) => novel.title)
                    .toList(),
                _openSavedNovel,
              ),
            ),
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.symmetric(horizontal: 8),
          ),
          CoinBadge(compact: true, onTap: widget.onTopUpTap),
          const SizedBox(width: 8),
          UserAvatar(
            radius: 16,
            onTap: widget.onProfileTap,
            authService: widget.authService,
          ),
        ],
      ),
    );
  }

  // 2. TAB BAR
  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppTheme.inputColor.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            _buildTabItem('Rak Saya', 0, Icons.book),
            _buildTabItem('Riwayat', 1, Icons.history),
            _buildTabItem('Offline', 2, Icons.cloud_off),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(String text, int index, IconData icon) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.primary.withValues(alpha: 0.8)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 14,
                color: isSelected
                    ? AppTheme.background
                    : AppTheme.textSecondary,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  text,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isSelected
                        ? AppTheme.background
                        : AppTheme.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 3. TARGET MEMBACA
  Widget _buildReadingTarget() {
    final novelsRead = _libraryStore.readingProgress.length;
    final totalChapters = _libraryStore.readingProgress.values.fold<int>(
      0,
      (sum, chapter) => sum + chapter,
    );
    final activeDots = novelsRead.clamp(0, 5);
    final badgeLabel = novelsRead >= 5
        ? 'Luar Biasa!'
        : novelsRead >= 2
        ? 'Hebat!'
        : novelsRead == 1
        ? 'Mulai!'
        : 'Ayo Baca';

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.inputColor.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.local_fire_department,
              color: AppTheme.accentGold,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Aktivitas Membaca',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  novelsRead == 0
                      ? 'Belum ada novel yang dibaca'
                      : '$novelsRead novel dibaca • $totalChapters bab terbuka',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.accentGold.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badgeLabel,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.accentGold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (var i = 0; i < 5; i++) _buildDot(i < activeDots),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.only(left: 4),
      width: 8,
      height: 20,
      decoration: BoxDecoration(
        color: isActive ? AppTheme.accentGold : AppTheme.inputColor,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  // 4. LIST HEADER
  Widget _buildListHeader() {
    final title = switch (_selectedTab) {
      0 => '${_libraryStore.bookmarkedNovels.length} Novel Tersimpan',
      1 => '${_libraryStore.readingProgress.length} Riwayat Baca',
      _ => 'Mode offline belum tersedia',
    };
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Icon(
            Icons.notifications_active,
            size: 16,
            color: AppTheme.accentGold,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          InkWell(
            onTap: _showSortOptions,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.cardColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.sort, size: 14, color: AppTheme.textSecondary),
                  SizedBox(width: 4),
                  Text(
                    'Atur',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 5. DAFTAR BUKU
  Widget _buildBookList() {
    if (_selectedTab == 2) {
      return _buildEmptyLibraryState(
        Icons.cloud_off,
        'Fitur offline belum tersedia',
        'Novel offline belum dapat diunduh pada versi ini.',
      );
    }

    if (_selectedTab == 1) {
      final progress = _libraryStore.readingProgress.entries.toList();
      if (_sortMode == 'judul') {
        progress.sort((a, b) => a.key.compareTo(b.key));
      } else if (_sortMode == 'progres') {
        progress.sort((a, b) => b.value.compareTo(a.value));
      } else {
        final recent = _libraryStore.recentTitles;
        progress.sort((a, b) {
          final indexA = recent.indexOf(a.key);
          final indexB = recent.indexOf(b.key);
          if (indexA == -1 && indexB == -1) return a.key.compareTo(b.key);
          if (indexA == -1) return 1;
          if (indexB == -1) return -1;
          return indexA.compareTo(indexB);
        });
      }

      if (progress.isEmpty) {
        return _buildEmptyLibraryState(
          Icons.history,
          'Belum ada riwayat membaca',
          'Novel yang mulai dibaca akan muncul di sini.',
        );
      }
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: progress
              .map((entry) => _buildProgressCard(entry.key, entry.value))
              .toList(),
        ),
      );
    }

    final novels = List<SavedNovel>.from(_libraryStore.bookmarkedNovels);
    if (_sortMode == 'judul') {
      novels.sort((a, b) => a.title.compareTo(b.title));
    } else if (_sortMode == 'progres') {
      novels.sort(
        (a, b) => (_libraryStore.lastReadChapter(b.title) ?? 0).compareTo(
          _libraryStore.lastReadChapter(a.title) ?? 0,
        ),
      );
    } else {
      final reversed = novels.reversed.toList();
      novels
        ..clear()
        ..addAll(reversed);
    }

    if (novels.isEmpty) {
      return _buildEmptyLibraryState(
        Icons.bookmark_border,
        'Rak Buku masih kosong',
        'Simpan novel dari halaman Jelajahi untuk membacanya nanti.',
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          for (var index = 0; index < novels.length; index++) ...[
            if (index > 0) const SizedBox(height: 16),
            _buildSavedNovelCard(novels[index]),
          ],
        ],
      ),
    );
  }

  Widget _buildSavedNovelCard(SavedNovel novel) {
    final chapter = _libraryStore.lastReadChapter(novel.title);
    final cover = NovelCoverImage(
      imageUrl: novel.image,
      fallbackTitle: novel.title,
      width: 70,
      height: 100,
    );
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accentGold.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(8), child: cover),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  novel.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Oleh ${novel.author}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  chapter == null
                      ? novel.genre
                      : 'Terakhir dibaca: Bab $chapter',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 36,
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _openSavedNovel(novel.title),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.accentGold,
                            side: BorderSide(
                              color: AppTheme.accentGold.withValues(alpha: 0.5),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                          ),
                          child: const Text(
                            'Baca',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Hapus dari Rak',
                        onPressed: () => _removeBookmark(novel),
                        constraints: const BoxConstraints.tightFor(
                          width: 36,
                          height: 36,
                        ),
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          Icons.bookmark_remove_outlined,
                          color: AppTheme.textSecondary,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard(String title, int chapter) {
    final novel = NovelCatalog.findByTitle(title);
    final imageUrl = novel?['image'] as String? ?? '';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: NovelCoverImage(
              imageUrl: imageUrl,
              fallbackTitle: title,
              width: 44,
              height: 62,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Terakhir dibaca: Bab $chapter',
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (novel != null)
            IconButton(
              tooltip: 'Lanjutkan membaca',
              onPressed: () => _openSavedNovel(title),
              icon: const Icon(Icons.play_arrow, color: AppTheme.accentGold),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyLibraryState(
    IconData icon,
    String title,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
      child: Center(
        child: Column(
          children: [
            Icon(icon, size: 40, color: AppTheme.textSecondary),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _removeBookmark(SavedNovel novel) async {
    try {
      await _libraryStore.toggleBookmark(novel);
    } catch (error, stackTrace) {
      debugPrint('Failed to remove saved novel: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Novel gagal dihapus dari Rak Buku.')),
      );
    }
  }

  void _openSavedNovel(String title) {
    final novel = NovelCatalog.findByTitle(title);
    if (novel == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Konten novel ini tidak tersedia.')),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ReaderScreen(
          title: title,
          content: novel['content'] as String,
          chapters: NovelCatalog.chaptersFor(novel),
          resumeProgress: true,
          useAlkimiaChapters: title == ReaderScreen.alkimiaNovelTitle,
          isVip: novel['isVip'] as bool?,
        ),
      ),
    );
  }

  // 6. QUOTE CARD
  Widget _buildQuoteCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.textSecondary.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        children: [
          const Icon(Icons.format_quote, color: AppTheme.accentGold, size: 32),
          const SizedBox(height: 16),
          const Text(
            '"Buku adalah mimpi yang kamu genggam dalam tanganmu."',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: Colors.white,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '— Neil Gaiman',
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondary.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
