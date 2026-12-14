import 'package:flutter/material.dart';

import '../data/novel_catalog.dart';
import '../services/reading_library_store.dart';
import '../theme/app_theme.dart';
import '../widgets/chapter_unlock_prompt.dart';

class ReaderScreen extends StatefulWidget {
  static const alkimiaNovelTitle = NovelCatalog.alkimiaTitle;

  final String title;
  final String content;
  final List<NovelChapter> chapters;
  final int initialChapter;
  final bool resumeProgress;
  final bool useAlkimiaChapters;
  final bool? isVip;

  const ReaderScreen({
    super.key,
    required this.title,
    required this.content,
    this.chapters = const [],
    this.initialChapter = 1,
    this.resumeProgress = false,
    this.useAlkimiaChapters = false,
    this.isVip,
  }) : assert(initialChapter > 0);

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late int _currentChapter = widget.initialChapter;
  final ReadingLibraryStore _libraryStore = ReadingLibraryStore.instance;
  final ScrollController _scrollController = ScrollController();

  late final List<NovelChapter> _resolvedChapters = widget.chapters.isNotEmpty
      ? widget.chapters
      : widget.useAlkimiaChapters
      ? NovelCatalog.chaptersFor(
          NovelCatalog.findByTitle(NovelCatalog.alkimiaTitle) ??
              <String, dynamic>{},
        )
      : const [];

  bool get _isVipNovel =>
      widget.isVip ??
      (NovelCatalog.findByTitle(widget.title)?['isVip'] as bool? ?? false);

  int get _totalChapters =>
      _resolvedChapters.isNotEmpty ? _resolvedChapters.length : 1;

  Map<String, String> _chapterData(int chapter) {
    if (_resolvedChapters.isNotEmpty) {
      final novelChapter = _resolvedChapters[chapter - 1];
      return {
        'title': novelChapter.title,
        'content': novelChapter.content,
        if (novelChapter.illustration != null)
          'illustration': novelChapter.illustration!,
      };
    }
    return {
      'title': 'Bab Pertama',
      'content': widget.content.trim().isEmpty
          ? 'Konten bab ini belum tersedia.'
          : widget.content,
    };
  }

  Widget _buildChapterIllustration(String? imageUrl) {
    if (imageUrl == null || imageUrl.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    final novelCover = NovelCatalog.findByTitle(widget.title)?['image'];
    final fallbackImage = novelCover is String
        ? novelCover
        : 'assets/novel_covers/image.png';

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: AspectRatio(
          aspectRatio: 3 / 4,
          child: Image.asset(
            imageUrl,
            width: double.infinity,
            cacheWidth: 720,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => Image.asset(
              fallbackImage,
              width: double.infinity,
              cacheWidth: 720,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Image.asset(
                'assets/novel_covers/image.png',
                width: double.infinity,
                cacheWidth: 720,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _libraryStore.addListener(_onStoreChanged);
    if (widget.resumeProgress) {
      _restoreProgress();
    } else if (_currentChapter > 1) {
      final requestedChapter = _currentChapter;
      _currentChapter = 1;
      _persistProgress(1);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _changeChapter(requestedChapter);
      });
    } else {
      _persistProgress(_currentChapter);
    }
  }

  void _onStoreChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _restoreProgress() async {
    try {
      await _libraryStore.load();
      final savedChapter = _libraryStore.lastReadChapter(widget.title);
      if (!mounted) return;
      if (savedChapter == null) {
        _persistProgress(_currentChapter);
        return;
      }
      final chapter = savedChapter.clamp(1, _totalChapters).toInt();
      await _changeChapter(chapter);
    } catch (error, stackTrace) {
      debugPrint('Failed to restore reading progress: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> _persistProgress(int chapter) async {
    try {
      await _libraryStore.saveProgress(widget.title, chapter);
    } catch (error, stackTrace) {
      debugPrint('Failed to save reading progress: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Progres baca gagal disimpan.')),
      );
    }
  }

  Future<void> _changeChapter(int newChapter) async {
    if (newChapter < 1 || newChapter > _totalChapters) return;
    if (newChapter < _currentChapter) {
      try {
        await _libraryStore.markPreviousChapterAccessible(
          widget.title,
          newChapter,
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
        chapter: newChapter,
      );
      if (!chapterAccessGranted || !mounted) return;
    }
    if (!mounted) return;
    setState(() => _currentChapter = newChapter);
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
    _persistProgress(newChapter);
  }

  @override
  void dispose() {
    _libraryStore.removeListener(_onStoreChanged);
    _scrollController.dispose();
    super.dispose();
  }

  ({Color bg, Color surface, Color text, Color secondary}) _readerPalette() {
    return switch (_libraryStore.readerTheme) {
      'sepia' => (
        bg: const Color(0xFFF4ECD8),
        surface: const Color(0xFFE9DEC3),
        text: const Color(0xFF3B2F2F),
        secondary: const Color(0xFF6B5950),
      ),
      'light' => (
        bg: const Color(0xFFFAFAFA),
        surface: const Color(0xFFECECEC),
        text: const Color(0xFF1F1F1F),
        secondary: const Color(0xFF616161),
      ),
      _ => (
        bg: AppTheme.background,
        surface: AppTheme.cardColor,
        text: Colors.white70,
        secondary: AppTheme.textSecondary,
      ),
    };
  }

  void _showReaderSettings() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final fontSize = _libraryStore.readerFontSize;
            final theme = _libraryStore.readerTheme;
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pengaturan Tampilan Baca',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text(
                          'Ukuran Huruf',
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                        const Spacer(),
                        Text(
                          '${fontSize.round()} pt',
                          style: const TextStyle(
                            color: AppTheme.accentGold,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: fontSize,
                      min: 13,
                      max: 24,
                      divisions: 11,
                      activeColor: AppTheme.accentGold,
                      onChanged: (value) async {
                        await _libraryStore.updateReaderPreferences(
                          fontSize: value,
                        );
                        setModalState(() {});
                      },
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tema Latar',
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildThemeOption(
                          label: 'Gelap',
                          value: 'dark',
                          current: theme,
                          previewColor: AppTheme.background,
                          onSelect: () async {
                            await _libraryStore.updateReaderPreferences(
                              theme: 'dark',
                            );
                            setModalState(() {});
                          },
                        ),
                        const SizedBox(width: 10),
                        _buildThemeOption(
                          label: 'Sepia',
                          value: 'sepia',
                          current: theme,
                          previewColor: const Color(0xFFF4ECD8),
                          onSelect: () async {
                            await _libraryStore.updateReaderPreferences(
                              theme: 'sepia',
                            );
                            setModalState(() {});
                          },
                        ),
                        const SizedBox(width: 10),
                        _buildThemeOption(
                          label: 'Terang',
                          value: 'light',
                          current: theme,
                          previewColor: const Color(0xFFFAFAFA),
                          onSelect: () async {
                            await _libraryStore.updateReaderPreferences(
                              theme: 'light',
                            );
                            setModalState(() {});
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildThemeOption({
    required String label,
    required String value,
    required String current,
    required Color previewColor,
    required VoidCallback onSelect,
  }) {
    final isSelected = value == current;
    return Expanded(
      child: InkWell(
        onTap: onSelect,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.inputColor.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppTheme.accentGold : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: previewColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white24),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? AppTheme.accentGold : Colors.white,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showChapterList() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SizedBox(
          height: 400,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                child: const Text(
                  'Daftar Bab',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(color: Colors.grey),
              Expanded(
                child: ListView.builder(
                  itemCount: _totalChapters,
                  itemBuilder: (context, index) {
                    final chapterNum = index + 1;
                    final isCurrent = chapterNum == _currentChapter;
                    final chapter = _chapterData(chapterNum);
                    final isUnlocked = _libraryStore.isChapterUnlocked(
                      widget.title,
                      chapterNum,
                    );
                    return ListTile(
                      onTap: () {
                        Navigator.pop(context);
                        _changeChapter(chapterNum);
                      },
                      title: Text(
                        'Bab $chapterNum: ${chapter['title']}',
                        style: TextStyle(
                          color: isCurrent ? AppTheme.accentGold : Colors.white,
                          fontWeight: isCurrent
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      trailing: isCurrent && isUnlocked
                          ? const Icon(
                              Icons.play_arrow,
                              color: AppTheme.accentGold,
                            )
                          : isUnlocked
                          ? const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textSecondary,
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${ReadingLibraryStore.chapterUnlockCost}',
                                  style: const TextStyle(
                                    color: AppTheme.accentGold,
                                    fontSize: 12,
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
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentData = _chapterData(_currentChapter);
    final chapterContent = currentData['content']!;
    final illustration = currentData['illustration'];
    final palette = _readerPalette();
    final isLightBg = _libraryStore.readerTheme != 'dark';
    final titleColor = isLightBg ? palette.text : Colors.white;

    return Scaffold(
      backgroundColor: palette.bg,
      appBar: AppBar(
        backgroundColor: palette.bg,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: titleColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.title,
          style: TextStyle(color: titleColor, fontSize: 16),
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: 'Pengaturan baca',
            icon: Icon(Icons.text_fields_rounded, color: titleColor, size: 22),
            onPressed: _showReaderSettings,
          ),
          IconButton(
            tooltip: 'Daftar bab',
            icon: Icon(Icons.format_list_bulleted, color: titleColor, size: 24),
            onPressed: _showChapterList,
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: _currentChapter / _totalChapters,
            backgroundColor: palette.surface,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppTheme.accentGold,
            ),
            minHeight: 4,
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 20.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color:
                          (_isVipNovel ? AppTheme.accentGold : AppTheme.primary)
                              .withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _isVipNovel
                              ? Icons.workspace_premium
                              : Icons.menu_book,
                          size: 12,
                          color: _isVipNovel
                              ? AppTheme.accentGold
                              : AppTheme.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _isVipNovel
                              ? 'SERIAL VIP EKSKLUSIF'
                              : 'SERIAL GRATIS',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: _isVipNovel
                                ? AppTheme.accentGold
                                : AppTheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'BAB $_currentChapter',
                    style: TextStyle(
                      color: palette.secondary,
                      fontSize: 14,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currentData['title']!,
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                  _buildChapterIllustration(illustration),
                  const SizedBox(height: 24),
                  Text(
                    chapterContent,
                    style: TextStyle(
                      fontSize: _libraryStore.readerFontSize,
                      color: palette.text,
                      height: 1.8,
                      fontFamily: 'serif',
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          // --- BOTTOM NAVIGASI YANG UDAH DIPERBAIKI (PAKAI EXPANDED BIAR GAK ERROR) ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: palette.surface,
              border: Border(
                top: BorderSide(
                  color: palette.secondary.withValues(alpha: 0.2),
                ),
              ),
            ),
            child: Row(
              children: [
                // Tombol Sebelumnya (Kiri)
                Expanded(
                  child: TextButton(
                    onPressed: _currentChapter > 1
                        ? () => _changeChapter(_currentChapter - 1)
                        : null,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.chevron_left,
                          color: _currentChapter > 1
                              ? titleColor
                              : palette.secondary.withValues(alpha: 0.5),
                        ),
                        const SizedBox(width: 4),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Sebelumnya',
                              style: TextStyle(
                                color: palette.secondary,
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              'Bab ${_currentChapter - 1}',
                              style: TextStyle(
                                color: _currentChapter > 1
                                    ? titleColor
                                    : palette.secondary.withValues(alpha: 0.5),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Tombol Selanjutnya (Kanan)
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: _currentChapter < _totalChapters
                          ? () => _changeChapter(_currentChapter + 1)
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentGold,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Selanjutnya',
                                style: TextStyle(fontSize: 8),
                              ),
                              Text(
                                _libraryStore.isChapterUnlocked(
                                      widget.title,
                                      _currentChapter + 1,
                                    )
                                    ? 'Bab ${_currentChapter + 1}'
                                    : '${ReadingLibraryStore.chapterUnlockCost} Koin',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: _currentChapter < _totalChapters
                                      ? Colors.black
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            _libraryStore.isChapterUnlocked(
                                  widget.title,
                                  _currentChapter + 1,
                                )
                                ? Icons.chevron_right
                                : Icons.lock_outline,
                            size: 16,
                            color: _currentChapter < _totalChapters
                                ? Colors.black
                                : Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
