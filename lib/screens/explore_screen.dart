import 'package:flutter/material.dart';

import '../data/novel_catalog.dart';
import '../services/auth_service.dart';
import '../services/reading_library_store.dart';
import '../theme/app_theme.dart';
import '../widgets/coin_badge.dart';
import '../widgets/novel_cover_image.dart';
import '../widgets/user_avatar.dart';
import 'detail_novel_screen.dart';
import 'reader_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    this.onTopUpTap,
    this.onProfileTap,
    this.authService,
  });

  final VoidCallback? onTopUpTap;
  final VoidCallback? onProfileTap;
  final AuthService? authService;

  @override
  ExploreScreenState createState() => ExploreScreenState();
}

class ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String _selectedCategory = 'Semua';
  String _selectedAccess = 'Semua';
  String _selectedStatus = 'Semua';
  final ReadingLibraryStore _libraryStore = ReadingLibraryStore.instance;
  List<Map<String, dynamic>> get _novels => NovelCatalog.novels;
  late final Map<String, String> _searchableByTitle = {
    for (final novel in _novels)
      novel['title'] as String: [
        novel['title'],
        novel['author'],
        novel['genre'],
        novel['synopsis'],
        ...NovelCatalog.chaptersFor(novel).map((chapter) => chapter.title),
      ].join(' ').toLowerCase(),
  };

  NovelChapter? _matchingChapter(Map<String, dynamic> novel, String query) {
    if (query.isEmpty) return null;
    for (final chapter in NovelCatalog.chaptersFor(novel)) {
      if (chapter.title.toLowerCase().contains(query)) return chapter;
    }
    return null;
  }

  List<Map<String, dynamic>> get _filteredNovels {
    final query = _searchController.text.trim().toLowerCase();
    return _novels.where((novel) {
      final genre = (novel['genre'] as String).toLowerCase();
      final categoryMatches = switch (_selectedCategory) {
        'Romantis' => genre.contains('romansa') || genre.contains('romantis'),
        'Semua' => true,
        _ => genre.contains(_selectedCategory.toLowerCase()),
      };
      final accessMatches = switch (_selectedAccess) {
        'VIP' => novel['isVip'] == true,
        'Gratis' => novel['isVip'] == false,
        _ => true,
      };
      final statusMatches =
          _selectedStatus == 'Semua' || novel['status'] == _selectedStatus;
      final searchableText = _searchableByTitle[novel['title']] ?? '';
      final queryMatches = query.isEmpty || searchableText.contains(query);

      return categoryMatches && accessMatches && statusMatches && queryMatches;
    }).toList();
  }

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
      debugPrint('Failed to load saved novels: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  void _handleLibraryChange() {
    if (mounted) setState(() {});
  }

  void resetToInitial() {
    if (!mounted) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _searchController.clear();
      _selectedCategory = 'Semua';
      _selectedAccess = 'Semua';
      _selectedStatus = 'Semua';
    });
    _scrollToTop();
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _applyTrendingQuery(String query) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _searchController.text = query;
      _selectedCategory = 'Semua';
      _selectedAccess = 'Semua';
      _selectedStatus = 'Semua';
    });
    _scrollToTop();
  }

  Future<void> _toggleBookmark(Map<String, dynamic> novel) async {
    try {
      await _libraryStore.toggleBookmark(SavedNovel.fromMap(novel));
    } catch (error, stackTrace) {
      debugPrint('Failed to update novel bookmark: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bookmark gagal disimpan. Coba lagi.')),
      );
    }
  }

  @override
  void dispose() {
    _libraryStore.removeListener(_handleLibraryChange);
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredNovels = _filteredNovels;
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverToBoxAdapter(child: _buildAppBar()),
            SliverToBoxAdapter(child: _buildSearchBar()),
            SliverToBoxAdapter(child: _buildTrendingTags()),
            SliverToBoxAdapter(
              child: _buildFilterRow(filteredNovels.length),
            ),
            if (filteredNovels.isEmpty)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  child: Center(
                    child: Text(
                      'Novel tidak ditemukan. Coba ubah kata kunci atau filter.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    mainAxisExtent: 312,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => _buildNovelCard(filteredNovels[index]),
                    childCount: filteredNovels.length,
                  ),
                ),
              ),
            SliverToBoxAdapter(child: _buildBottomBanner()),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'KisahKu',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Jelajahi',
                style: TextStyle(
                  fontSize: 10,
                  color: AppTheme.textSecondary.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
          const Spacer(),
          CoinBadge(showAddIcon: true, onTap: widget.onTopUpTap),
          const SizedBox(width: 12),
          UserAvatar(
            radius: 18,
            onTap: widget.onProfileTap,
            authService: widget.authService,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppTheme.inputColor.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                style: const TextStyle(color: Colors.white, fontSize: 13),
                decoration: const InputDecoration(
                  hintText: 'Cari judul novel, penulis, kata kunci.',
                  hintStyle: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 13,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                  suffixIcon: null,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.inputColor.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              tooltip: 'Filter novel',
              onPressed: _showAllFilters,
              icon: const Icon(Icons.tune, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingTags() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const Icon(
              Icons.local_fire_department,
              size: 16,
              color: AppTheme.accentGold,
            ),
            const SizedBox(width: 4),
            const Text(
              'Tren:',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            _buildTagChip('#Reinkarnasi', 'reinkarnasi'),
            _buildTagChip('#CEO_Dingin', 'CEO'),
            _buildTagChip('#KeluargaKu', 'keluarga'),
          ],
        ),
      ),
    );
  }

  Widget _buildTagChip(String text, String query) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        label: Text(text),
        onPressed: () {
          _applyTrendingQuery(query);
        },
        backgroundColor: AppTheme.inputColor.withValues(alpha: 0.5),
        labelStyle: const TextStyle(
          fontSize: 11,
          color: AppTheme.textSecondary,
        ),
      ),
    );
  }

  Widget _buildFilterRow(int resultCount) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _buildFilterChip(
            'Status: $_selectedStatus',
            options: const ['Semua', 'Berjalan', 'Tamat'],
            onSelected: (value) => _selectedStatus = value,
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            'Akses: $_selectedAccess',
            options: const ['Semua', 'Gratis', 'VIP'],
            onSelected: (value) => _selectedAccess = value,
          ),
          const Spacer(),
          Row(
            children: [
              const Icon(Icons.sort, size: 14, color: AppTheme.textSecondary),
              const SizedBox(width: 4),
              Text(
                '$resultCount Judul',
                style: TextStyle(
                  fontSize: 11,
                  color: AppTheme.textSecondary.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    String text, {
    required List<String> options,
    required ValueChanged<String> onSelected,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => _showFilterOptions(
        title: text.split(':').first,
        options: options,
        onSelected: onSelected,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Text(
              text,
              style: const TextStyle(
                fontSize: 11,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down,
              size: 14,
              color: AppTheme.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showFilterOptions({
    required String title,
    required List<String> options,
    required ValueChanged<String> onSelected,
  }) async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppTheme.cardColor,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Text(
                'Pilih $title',
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: options
                      .map(
                        (option) => ListTile(
                          title: Text(
                            option,
                            style: const TextStyle(color: AppTheme.textPrimary),
                          ),
                          onTap: () => Navigator.pop(context, option),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (selected != null && mounted) {
      setState(() => onSelected(selected));
      _scrollToTop();
    }
  }

  Future<void> _showAllFilters() async {
    await _showFilterOptions(
      title: 'Kategori',
      options: const [
        'Semua',
        'Fantasi',
        'Romantis',
        'Isekai',
        'Wuxia',
        'Horor',
        'Kerajaan',
        'Kampus',
        'Fiksi Ilmiah',
        'Misteri',
      ],
      onSelected: (value) {
        _searchController.clear();
        _selectedCategory = value;
      },
    );
  }

  // --- BAGIAN INI SUDAH DIPERBAIKI DAN BERFUNGSI ---
  Widget _buildNovelCard(Map<String, dynamic> novel) {
    final imagePath = novel['image'] as String;
    final query = _searchController.text.trim().toLowerCase();
    final matchingChapter = _matchingChapter(novel, query);
    final novelTitle = novel['title'] as String;
    final openChapterDirectly =
        matchingChapter != null && !novelTitle.toLowerCase().contains(query);

    return GestureDetector(
      onTap: () async {
        if (openChapterDirectly) {
          final chapters = NovelCatalog.chaptersFor(novel);
          await Navigator.push<void>(
            context,
            MaterialPageRoute(
              builder: (context) => ReaderScreen(
                title: novelTitle,
                content: novel['content'] as String,
                chapters: chapters,
                initialChapter:
                    chapters.indexWhere(
                      (chapter) => chapter.title == matchingChapter.title,
                    ) +
                    1,
              ),
            ),
          );
        } else {
          await Navigator.push<void>(
            context,
            MaterialPageRoute(
              builder: (context) => DetailNovelScreen(
                title: novelTitle,
                author: novel['author'],
                imageUrl: novel['image'],
                genre: novel['genre'],
                synopsis: novel['synopsis'] ?? 'Sinopsis belum tersedia.',
                content: novel['content'] ?? 'Cerita belum tersedia.',
                rating: novel['rating'] as String,
                votes: novel['votes'] as String,
                status: novel['status'] as String,
                availableChapterCount: novel['availableChapters'] as int,
                chapters: NovelCatalog.chaptersFor(novel),
              ),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppTheme.textSecondary.withValues(alpha: 0.1),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: NovelCoverImage(
                    imageUrl: imagePath,
                    fallbackTitle: novelTitle,
                    width: double.infinity,
                    height: 170,
                    cacheWidth: 360,
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: novel['isVip']
                          ? AppTheme.accentGold
                          : AppTheme.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        if (novel['isVip'])
                          const Icon(
                            Icons.monetization_on,
                            size: 10,
                            color: Colors.black,
                          ),
                        if (novel['isVip']) const SizedBox(width: 2),
                        Text(
                          novel['isVip'] ? 'VIP' : 'Gratis',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: novel['isVip']
                                ? Colors.black
                                : AppTheme.background,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    tooltip:
                        _libraryStore.isBookmarked(novel['title'] as String)
                        ? 'Hapus dari bookmark'
                        : 'Tambahkan ke bookmark',
                    onPressed: () => _toggleBookmark(novel),
                    icon: Icon(
                      _libraryStore.isBookmarked(novel['title'] as String)
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                      size: 20,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      novel['genre'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: novel['isVip']
                            ? AppTheme.accentGold
                            : AppTheme.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (matchingChapter != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          'Bab cocok: ${matchingChapter.title}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppTheme.accentGold,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    Text(
                      novel['title'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      novel['author'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          size: 12,
                          color: AppTheme.accentGold,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${novel['rating']} (${novel['votes']})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${novel['availableChapters']} Bab',
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppTheme.textSecondary,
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
    );
  }

  Widget _buildBottomBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.textSecondary.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.accentGold.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.auto_stories,
              color: AppTheme.accentGold,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Belum Menemukan Kisahmu?',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Gunakan filter pencarian khusus atau minta rekomendasi dari Kurator KisahKu.',
                  style: TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
