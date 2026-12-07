import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/novel_catalog.dart';
import '../services/reading_library_store.dart';
import '../theme/app_theme.dart';
import '../widgets/chapter_unlock_prompt.dart';
import '../widgets/novel_cover_image.dart';
import 'reader_screen.dart';
import 'topup_screen.dart';

class DetailNovelScreen extends StatefulWidget {
  final String title;
  final String author;
  final String imageUrl;
  final String genre;
  final String synopsis;
  final String content;
  final String rating;
  final String votes;
  final String status;
  final int availableChapterCount;
  final List<NovelChapter> chapters;

  const DetailNovelScreen({
    super.key,
    required this.title,
    required this.author,
    required this.imageUrl,
    required this.genre,
    required this.synopsis,
    required this.content,
    required this.rating,
    required this.votes,
    required this.status,
    required this.availableChapterCount,
    required this.chapters,
  });

  @override
  State<DetailNovelScreen> createState() => _DetailNovelScreenState();
}

class _DetailNovelScreenState extends State<DetailNovelScreen> {
  final ReadingLibraryStore _libraryStore = ReadingLibraryStore.instance;
  int _selectedTab = 0;
  bool _synopsisExpanded = false;

  @override
  void initState() {
    super.initState();
    _libraryStore.addListener(_onStoreChanged);
    _libraryStore.load().catchError((_) {});
  }

  void _onStoreChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _libraryStore.removeListener(_onStoreChanged);
    super.dispose();
  }

  Future<void> _openChapter(
    int chapterNumber, {
    bool resumeProgress = false,
  }) async {
    final lastReadChapter = _libraryStore.lastReadChapter(widget.title);
    if (lastReadChapter != null && chapterNumber < lastReadChapter) {
      try {
        await _libraryStore.markPreviousChapterAccessible(
          widget.title,
          chapterNumber,
        );
      } catch (error, stackTrace) {
        debugPrint('Failed to restore previous chapter access: $error');
        debugPrintStack(stackTrace: stackTrace);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Akses bab sebelumnya gagal disimpan.')),
        );
        return;
      }
    } else {
      final chapterAccessGranted = await requestChapterAccess(
        context: context,
        store: _libraryStore,
        novelTitle: widget.title,
        chapter: chapterNumber,
      );
      if (!chapterAccessGranted || !mounted) return;
    }
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => ReaderScreen(
          title: widget.title,
          content: widget.content,
          chapters: widget.chapters,
          initialChapter: chapterNumber,
          resumeProgress: resumeProgress,
          useAlkimiaChapters: widget.title == ReaderScreen.alkimiaNovelTitle,
        ),
      ),
    );
  }

  Future<void> _shareNovel() async {
    final shareText =
        'Baca "${widget.title}" oleh ${widget.author} (${widget.genre}) '
        '- ${widget.availableChapterCount} bab tersedia di KisahKu!';
    await Clipboard.setData(ClipboardData(text: shareText));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Info novel disalin ke clipboard untuk dibagikan.'),
      ),
    );
  }

  Widget _buildHeaderImage() {
    return NovelCoverImage(
      imageUrl: widget.imageUrl,
      fallbackTitle: widget.title,
      cacheWidth: 600,
    );
  }

  @override
  Widget build(BuildContext context) {
    final savedNovel = SavedNovel(
      title: widget.title,
      author: widget.author,
      image: widget.imageUrl,
      genre: widget.genre,
      synopsis: widget.synopsis,
      content: widget.content,
    );
    final lastRead = _libraryStore.lastReadChapter(widget.title);
    final hasProgress = lastRead != null && lastRead > 1;
    final buttonLabel = hasProgress
        ? 'Lanjutkan Baca (Bab $lastRead)'
        : 'Mulai Baca (Bab 1)';

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppTheme.background,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text(
              'Novel Detail',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            actions: [
              IconButton(
                tooltip: 'Bagikan novel',
                icon: const Icon(Icons.share, color: Colors.white),
                onPressed: _shareNovel,
              ),
              _NovelBookmarkButton(novel: savedNovel),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  _buildHeaderImage(),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, AppTheme.background],
                        stops: const [0.5, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'serif',
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      '${widget.author} • ${widget.status}',
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(widget.rating, 'Rating'),
                      _buildStatItem(
                        '${widget.availableChapterCount}',
                        'Bab tersedia',
                      ),
                      _buildStatItem(widget.votes, 'Ulasan'),
                      _buildStatItem(
                        widget.status,
                        'Status',
                        isGold: widget.status == 'Tamat',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _openChapter(
                            hasProgress ? lastRead : 1,
                            resumeProgress: hasProgress,
                          ),
                          icon: const Icon(Icons.menu_book, size: 20),
                          label: Text(
                            buttonLabel,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.accentGold,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.cardColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: _NovelBookmarkButton(
                          novel: savedNovel,
                          iconSize: 20,
                          constraints: const BoxConstraints.tightFor(
                            width: 24,
                            height: 24,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (_) => const TopUpScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.cardColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.monetization_on,
                            color: AppTheme.accentGold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      _buildSectionTab(
                        label: 'Sinopsis & Ulasan',
                        isSelected: _selectedTab == 0,
                        onTap: () => setState(() => _selectedTab = 0),
                      ),
                      const SizedBox(width: 12),
                      _buildSectionTab(
                        label: 'Daftar Bab (${widget.availableChapterCount})',
                        isSelected: _selectedTab == 1,
                        onTap: () => setState(() => _selectedTab = 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(spacing: 8, children: [_buildTag(widget.genre)]),
                  const SizedBox(height: 20),
                  if (_selectedTab == 0)
                    _buildSynopsisSection()
                  else
                    _buildChapterListSection(lastRead),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTab({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary : AppTheme.cardColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppTheme.background : AppTheme.textSecondary,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildSynopsisSection() {
    final isLong = widget.synopsis.length > 160;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.menu_book, color: AppTheme.accentGold, size: 16),
              SizedBox(width: 8),
              Text(
                'Sinopsis Cerita',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            widget.synopsis,
            maxLines: _synopsisExpanded || !isLong ? null : 4,
            overflow: _synopsisExpanded || !isLong
                ? TextOverflow.visible
                : TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          if (isLong) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () =>
                  setState(() => _synopsisExpanded = !_synopsisExpanded),
              child: Text(
                _synopsisExpanded
                    ? 'Tampilkan Lebih Sedikit'
                    : 'Baca Selengkapnya',
                style: const TextStyle(
                  color: AppTheme.accentGold,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildChapterListSection(int? lastRead) {
    final chapterList = widget.chapters;
    if (chapterList.isEmpty) {
      return Material(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          title: const Text(
            'Bab 1: Bab Pertama',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          trailing: const Icon(Icons.play_arrow, color: AppTheme.accentGold),
          onTap: () => _openChapter(1),
        ),
      );
    }

    return Material(
      color: AppTheme.cardColor,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 4),
        itemCount: chapterList.length,
        separatorBuilder: (context, index) => Divider(
          height: 1,
          color: AppTheme.textSecondary.withValues(alpha: 0.1),
        ),
        itemBuilder: (context, index) {
          final chapterNum = index + 1;
          final chapter = chapterList[index];
          final isCurrent = lastRead == chapterNum;
          final isUnlocked = _libraryStore.isChapterUnlocked(
            widget.title,
            chapterNum,
          );
          return ListTile(
            onTap: () => _openChapter(chapterNum),
            title: Text(
              'Bab $chapterNum: ${chapter.title}',
              style: TextStyle(
                color: isCurrent ? AppTheme.accentGold : Colors.white,
                fontSize: 13,
                fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
              ),
            ),
            trailing: isCurrent && isUnlocked
                ? const Icon(Icons.play_arrow, color: AppTheme.accentGold)
                : isUnlocked
                ? const Icon(
                    Icons.chevron_right,
                    color: AppTheme.textSecondary,
                    size: 20,
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${ReadingLibraryStore.chapterUnlockCost}',
                        style: const TextStyle(
                          color: AppTheme.accentGold,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.lock_outline,
                        color: AppTheme.accentGold,
                        size: 18,
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }

  Widget _buildStatItem(String value, String label, {bool isGold = false}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: isGold ? AppTheme.accentGold : Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '#$text',
        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11),
      ),
    );
  }
}

class _NovelBookmarkButton extends StatefulWidget {
  const _NovelBookmarkButton({
    required this.novel,
    this.iconSize = 24,
    this.constraints,
  });

  final SavedNovel novel;
  final double iconSize;
  final BoxConstraints? constraints;

  @override
  State<_NovelBookmarkButton> createState() => _NovelBookmarkButtonState();
}

class _NovelBookmarkButtonState extends State<_NovelBookmarkButton> {
  final ReadingLibraryStore _libraryStore = ReadingLibraryStore.instance;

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

  Future<void> _toggleBookmark() async {
    try {
      await _libraryStore.toggleBookmark(widget.novel);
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isBookmarked = _libraryStore.isBookmarked(widget.novel.title);
    return IconButton(
      tooltip: isBookmarked ? 'Hapus dari Rak Buku' : 'Simpan ke Rak Buku',
      onPressed: _toggleBookmark,
      constraints: widget.constraints,
      iconSize: widget.iconSize,
      icon: Icon(
        isBookmarked ? Icons.bookmark : Icons.bookmark_add_outlined,
        color: Colors.white,
      ),
    );
  }
}
