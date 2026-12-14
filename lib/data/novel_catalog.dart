import 'expanded_novel_data.dart';

export 'expanded_novel_data.dart' show NovelChapter;

class NovelCatalog {
  const NovelCatalog._();

  static const alkimiaTitle = 'Alkimia Jiwa Abadi';

  static final List<Map<String, dynamic>> novels = List.unmodifiable([
    for (final story in additionalNovelStories)
      Map<String, dynamic>.unmodifiable(story.toNovelMap()),
  ]);

  static List<NovelChapter> chaptersFor(Map<String, dynamic> novel) {
    final chapterData = novel['chapterData'];
    if (chapterData is List<NovelChapter>) {
      return chapterData;
    }
    return const <NovelChapter>[];
  }

  static Map<String, dynamic>? findByTitle(String title) {
    for (final novel in novels) {
      if (novel['title'] == title) return novel;
    }
    return null;
  }

  static Map<String, dynamic> byTitle(String title) =>
      findByTitle(title) ?? <String, dynamic>{};
}
