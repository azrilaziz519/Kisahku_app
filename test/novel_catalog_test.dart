import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kisahku_app/data/novel_catalog.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('catalog chapter counts match the available chapter data', () {
    expect(NovelCatalog.novels, hasLength(26));
    expect(
      NovelCatalog.novels.where((novel) => novel['votes'] == 'Cerita orisinal'),
      hasLength(20),
    );

    for (final novel in NovelCatalog.novels) {
      final title = novel['title'] as String;
      final availableChapters = novel['availableChapters'] as int;

      if (title == NovelCatalog.alkimiaTitle) {
        expect(availableChapters, 20);
        continue;
      }

      final chapters = NovelCatalog.chaptersFor(novel);
      expect(chapters, hasLength(availableChapters), reason: title);
      expect(
        chapters.every((chapter) => chapter.content.trim().isNotEmpty),
        isTrue,
        reason: title,
      );
      if (novel['votes'] != 'Cerita orisinal') {
        expect(chapters, hasLength(20), reason: title);
        expect(
          chapters.every(
            (chapter) => chapter.content.split(RegExp(r'\n\s*\n')).length >= 2,
          ),
          isTrue,
          reason: title,
        );
      }
      if (novel['votes'] == 'Cerita orisinal') {
        expect(chapters, hasLength(20), reason: title);
        expect(
          chapters.every(
            (chapter) => chapter.content.split(RegExp(r'\n\s*\n')).length >= 2,
          ),
          isTrue,
          reason: title,
        );
        expect(
          novel['image'],
          startsWith('assets/novel_covers/'),
          reason: title,
        );
        expect(
          chapters.every(
            (chapter) =>
                chapter.illustration?.startsWith(
                  'assets/story_illustrations/',
                ) ??
                false,
          ),
          isTrue,
          reason: title,
        );
      }
    }
  });

  test('renaming the novel preserves its existing illustration paths', () {
    final novel = NovelCatalog.byTitle('Peta Tanpa Nama');
    final chapters = NovelCatalog.chaptersFor(novel);

    expect(novel['image'], 'assets/novel_covers/kota_yang_mengingat_nama.png');
    expect(
      chapters.first.illustration,
      'assets/story_illustrations/kota_yang_mengingat_nama_bab_01.png',
    );
  });

  test('every novel cover is available as a bundled image asset', () async {
    for (final novel in NovelCatalog.novels) {
      final imagePath = novel['image'] as String;
      if (novel['votes'] == 'Cerita orisinal') continue;
      final imageData = await rootBundle.load(imagePath);
      expect(imageData.lengthInBytes, greaterThan(0), reason: imagePath);
    }
  });
}
