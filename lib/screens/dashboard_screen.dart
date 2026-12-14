import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../data/novel_catalog.dart';
import '../services/auth_service.dart';
import '../services/reading_library_store.dart';
import '../theme/app_theme.dart';
import '../widgets/coin_badge.dart';
import '../widgets/novel_cover_image.dart';
import '../widgets/user_avatar.dart';
import 'detail_novel_screen.dart';
import 'reader_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    this.onProfileTap,
    this.onExploreTap,
    this.onTopUpTap,
    this.authService,
  });

  final VoidCallback? onProfileTap;
  final VoidCallback? onExploreTap;
  final VoidCallback? onTopUpTap;
  final AuthService? authService;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _selectedCategory = 'Semua';
  int _recommendationIndex = 0;
  final PageController _recommendationController = PageController(
    viewportFraction: 1,
  );
  final ReadingLibraryStore _libraryStore = ReadingLibraryStore.instance;
  late final AuthService _authService;
  Map<String, dynamic>? get _featuredNovel =>
      NovelCatalog.novels.isNotEmpty ? NovelCatalog.novels.first : null;

  List<Map<String, dynamic>> get _filteredCategoryNovels {
    if (_selectedCategory == 'Semua') return NovelCatalog.novels;
    return NovelCatalog.novels.where((novel) {
      final genre = (novel['genre'] as String).toLowerCase();
      return switch (_selectedCategory) {
        'Romantis' => genre.contains('romansa') || genre.contains('romantis'),
        'Fantasi' => genre.contains('fantasi'),
        'Aksi & Kultivasi' =>
          genre.contains('aksi') ||
              genre.contains('kultivasi') ||
              genre.contains('wuxia'),
        _ => true,
      };
    }).toList();
  }

  void _openReader({
    required Map<String, dynamic> novel,
    bool resumeProgress = false,
  }) {
    final title = novel['title'] as String;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReaderScreen(
          title: title,
          content: novel['content'] as String,
          chapters: NovelCatalog.chaptersFor(novel),
          resumeProgress: resumeProgress,
          isVip: novel['isVip'] as bool?,
        ),
      ),
    );
  }

  void _openNovelDetails(Map<String, dynamic> novel) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => DetailNovelScreen(
          title: novel['title'] as String,
          author: novel['author'] as String,
          imageUrl: novel['image'] as String,
          genre: novel['genre'] as String,
          synopsis: novel['synopsis'] as String,
          content: novel['content'] as String,
          rating: novel['rating'] as String,
          votes: novel['votes'] as String,
          status: novel['status'] as String,
          availableChapterCount: novel['availableChapters'] as int,
          chapters: NovelCatalog.chaptersFor(novel),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _authService = widget.authService ?? AuthService();
    _libraryStore.addListener(_handleLibraryChange);
    _loadReadingProgress();
  }

  Future<void> _loadReadingProgress() async {
    try {
      await _libraryStore.load();
    } catch (error, stackTrace) {
      debugPrint('Failed to load reading progress: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  void _handleLibraryChange() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _libraryStore.removeListener(_handleLibraryChange);
    _recommendationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(bottom: false, child: _buildHomeContent()),
    );
  }

  // ==========================================
  // KONTEN BERANDA UTAMA
  // ==========================================
  Widget _buildHomeContent() {
    final hasStories = NovelCatalog.novels.isNotEmpty;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAppBar(),
          _buildGreeting(),
          if (!hasStories)
            const Padding(
              padding: EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: Card(
                  color: AppTheme.cardColor,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                    child: Column(
                      children: [
                        Icon(
                          Icons.menu_book_outlined,
                          color: AppTheme.accentGold,
                          size: 48,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Belum ada cerita',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Cerita baru akan tampil di sini.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          else ...[
            _buildContinueReadingCard(),
            _buildEditorsChoice(),
            _buildKategoriFavorit(),
            _buildNovelPopuler(),
            _buildNovelLainnya(),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // 1. APP BAR
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 420;
          return Row(
            children: [
              const Icon(
                Icons.menu_book_rounded,
                color: AppTheme.primary,
                size: 24,
              ),
              const SizedBox(width: 8),
              const Text(
                'KisahKu',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              if (!isCompact) ...[
                const SizedBox(width: 12),
                const Text(
                  'Beranda',
                  style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                ),
              ],
              const Spacer(),
              // Search Box
              InkWell(
                onTap: widget.onExploreTap,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: isCompact ? 72 : 120,
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.inputColor.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.search,
                        size: 16,
                        color: AppTheme.textSecondary,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Cari',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Koin
              CoinBadge(compact: true, onTap: widget.onTopUpTap),
              const SizedBox(width: 12),
              // Profil Avatar
              UserAvatar(
                radius: 16,
                onTap: widget.onProfileTap,
                authService: _authService,
              ),
            ],
          );
        },
      ),
    );
  }

  // 2. SAMBUTAN
  Widget _buildGreeting() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: StreamBuilder<User?>(
        stream: _authService.authStateChanges,
        initialData: _authService.currentUser,
        builder: (context, snapshot) {
          final firstName =
              snapshot.data?.displayName?.split(' ').first ?? 'Pembaca';
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selamat Datang,',
                style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Halo, $firstName! 👋',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Koin Harian Tersedia',
                    style: TextStyle(fontSize: 10, color: AppTheme.accentGold),
                  ),
                ],
              ),
              const Text(
                'Mau lanjut baca apa hari ini?',
                style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
              ),
            ],
          );
        },
      ),
    );
  }

  // 3. LANJUTKAN MEMBACA
  Widget _buildContinueReadingCard() {
    final recentTitle = _libraryStore.mostRecentTitle;
    final activeNovel =
        (recentTitle != null ? NovelCatalog.findByTitle(recentTitle) : null) ??
        _featuredNovel;
    if (activeNovel == null) return const SizedBox.shrink();
    final activeTitle = activeNovel['title'] as String?;
    if (activeTitle == null) return const SizedBox.shrink();
    final totalChapters = activeNovel['availableChapters'] as int? ?? 10;
    final lastRead = _libraryStore.lastReadChapter(activeTitle) ?? 0;
    final displayedChapter = lastRead == 0 ? 1 : lastRead;

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Icon(
                  Icons.play_circle_fill,
                  size: 16,
                  color: AppTheme.accentGold,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Lanjutkan Membaca',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                Text(
                  'Bab $displayedChapter dari $totalChapters',
                  style: TextStyle(
                    fontSize: 10,
                    color: AppTheme.textSecondary.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: _buildCover(
                    imageUrl: activeNovel['image'] as String,
                    fallbackTitle: activeTitle,
                    width: 70,
                    height: 100,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activeTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        lastRead == 0
                            ? 'Mulai membaca dari Bab 1'
                            : 'Terakhir dibaca: Bab $lastRead',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppTheme.inputColor.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Progress',
                              style: TextStyle(
                                fontSize: 9,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            Text(
                              'Bab $displayedChapter / $totalChapters',
                              style: TextStyle(
                                fontSize: 9,
                                color: AppTheme.textSecondary.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: (lastRead / totalChapters)
                              .clamp(0.0, 1.0)
                              .toDouble(),
                          backgroundColor: AppTheme.inputColor,
                          color: AppTheme.primary,
                          minHeight: 4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              onPressed: () =>
                  _openReader(novel: activeNovel, resumeProgress: true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: AppTheme.background,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
              ),
              child: const Text(
                'Lanjutkan Baca',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationCard(Map<String, dynamic> novel) {
    final title = novel['title'] as String;
    final genre = novel['genre'] as String;
    final synopsis = novel['synopsis'] as String;
    final rating = novel['rating'] as String;
    final votes = novel['votes'] as String;

    return InkWell(
      onTap: () => _openNovelDetails(novel),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppTheme.cardColor,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildCover(
                imageUrl: novel['image'] as String,
                fallbackTitle: title,
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.accentGold,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Pilihan KisahKu',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.9),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '#$genre',
                        style: TextStyle(
                          fontSize: 10,
                          color: AppTheme.primary.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        synopsis,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            size: 12,
                            color: AppTheme.accentGold,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Rating $rating',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Icon(Icons.book, size: 12, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            '$votes ulasan',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 4. PILIHAN EDITOR
  Widget _buildEditorsChoice() {
    final novels = NovelCatalog.novels;
    if (novels.isEmpty) return const SizedBox.shrink();
    if (_recommendationIndex >= novels.length) {
      _recommendationIndex = 0;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: AppTheme.accentGold,
                size: 18,
              ),
              const SizedBox(width: 8),
              const Text(
                'Pilihan Editor',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              Text(
                'Rekomendasi',
                style: TextStyle(
                  fontSize: 10,
                  color: AppTheme.accentGold.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 204,
          child: PageView.builder(
            controller: _recommendationController,
            itemCount: novels.length,
            onPageChanged: (index) {
              setState(() => _recommendationIndex = index);
            },
            itemBuilder: (context, index) {
              final novel = novels[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildRecommendationCard(novel),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(novels.length, (index) {
            final isActive = index == _recommendationIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: isActive ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: isActive
                    ? AppTheme.accentGold
                    : AppTheme.textSecondary.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }

  // 5. KATEGORI FAVORIT
  Widget _buildKategoriFavorit() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Kategori Favorit',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: widget.onExploreTap,
                child: Text(
                  'Semua Kategori',
                  style: TextStyle(
                    fontSize: 10,
                    color: AppTheme.textSecondary.withValues(alpha: 0.7),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildChip('Semua'),
                _buildChip('Romantis'),
                _buildChip('Fantasi'),
                _buildChip('Aksi & Kultivasi'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label) {
    final isSelected = _selectedCategory == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        onTap: () => setState(() => _selectedCategory = label),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.primary
                : AppTheme.inputColor.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isSelected ? AppTheme.background : AppTheme.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  // 6. NOVEL PILIHAN
  Widget _buildNovelPopuler() {
    final novels = _filteredCategoryNovels.take(3).toList();
    if (novels.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(
          'Belum ada novel pada kategori ini.',
          style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Novel Pilihan',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 210,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: novels.map(_buildNovelCard).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNovelCard(Map<String, dynamic> novel) {
    final title = novel['title'] as String;
    return InkWell(
      onTap: () => _openNovelDetails(novel),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: _buildCover(
                    imageUrl: novel['image'] as String,
                    fallbackTitle: title,
                    width: 120,
                    height: 160,
                    showTitle: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              'Rating ${novel['rating']} • ${novel['votes']} ulasan',
              style: const TextStyle(
                fontSize: 10,
                color: AppTheme.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // 7. NOVEL LAINNYA
  Widget _buildNovelLainnya() {
    final novels = _filteredCategoryNovels.skip(3).toList();
    if (novels.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_stories, size: 16, color: AppTheme.accentGold),
              SizedBox(width: 8),
              Text(
                'Novel Lainnya',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final novel in novels) _buildNovelListItem(novel),
        ],
      ),
    );
  }

  Widget _buildNovelListItem(Map<String, dynamic> novel) {
    final title = novel['title'] as String;
    return InkWell(
      onTap: () => _openNovelDetails(novel),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: _buildCover(
                imageUrl: novel['image'] as String,
                fallbackTitle: title,
                width: 40,
                height: 55,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${novel['genre']} • Rating ${novel['rating']}',
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppTheme.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCover({
    required String imageUrl,
    required String fallbackTitle,
    double? width,
    double? height,
    bool showTitle = false,
  }) {
    return NovelCoverImage(
      imageUrl: imageUrl,
      fallbackTitle: fallbackTitle,
      width: width,
      height: height,
      showTitle: showTitle,
    );
  }
}
