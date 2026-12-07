import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kisahku_app/data/novel_catalog.dart';
import 'package:kisahku_app/widgets/novel_cover_image.dart';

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

  test('uses the available cover and preserves illustration paths', () async {
    final novel = NovelCatalog.byTitle('Peta Tanpa Nama');
    final chapters = NovelCatalog.chaptersFor(novel);

    expect(novel['image'], 'assets/novel_covers/peta_tanpa_nama.png');
    final coverData = await rootBundle.load(novel['image'] as String);
    expect(coverData.lengthInBytes, greaterThan(0));
    expect(chapters.take(8).map((chapter) => chapter.illustration), [
      'assets/story_illustrations/kota_yang_mengingat_nama_bab_01.png',
      'assets/story_illustrations/kota_yang_mengingat_nama_bab_02.png',
      'assets/story_illustrations/kota_yang_mengingat_nama_bab_03.png',
      'assets/story_illustrations/kota_yang_mengingat_nama_bab_04.png',
      'assets/story_illustrations/peta_tanpa_nama_bab_05.jpg',
      'assets/story_illustrations/peta_tanpa_nama_bab_06.jpg',
      'assets/story_illustrations/peta_tanpa_nama_bab_07.jpg',
      'assets/story_illustrations/peta_tanpa_nama_bab_08.jpg',
    ]);
    for (final chapter in chapters.take(8)) {
      final illustrationData = await rootBundle.load(chapter.illustration!);
      expect(illustrationData.lengthInBytes, greaterThan(0));
    }
    for (final chapter in chapters.skip(4).take(4)) {
      final illustrationData = await rootBundle.load(chapter.illustration!);
      final codec = await ui.instantiateImageCodec(
        illustrationData.buffer.asUint8List(),
      );
      final frame = await codec.getNextFrame();
      expect(frame.image.width, 896);
      expect(frame.image.height, 1200);
      frame.image.dispose();
      codec.dispose();
    }
  });

  test('uses its own bundled cover for each generated story', () async {
    final novel = NovelCatalog.byTitle('Penjaga Gerbang Embun');

    expect(novel['image'], 'assets/novel_covers/penjaga_gerbang_embun.png');
    final coverData = await rootBundle.load(novel['image'] as String);
    expect(coverData.lengthInBytes, greaterThan(0));
  });

  test(
    'all generated stories have distinct bundled covers and illustrations',
    () async {
      final stories = NovelCatalog.novels.where(
        (novel) => novel['votes'] == 'Cerita orisinal',
      );
      final coverPaths = <String>{};
      final illustrationPaths = <String>{};

      for (final novel in stories) {
        final title = novel['title'] as String;
        final cover = novel['image'] as String;
        expect(coverPaths.add(cover), isTrue, reason: title);
        expect((await rootBundle.load(cover)).lengthInBytes, greaterThan(0));

        for (final chapter in NovelCatalog.chaptersFor(novel)) {
          final illustration = chapter.illustration;
          expect(illustration, isNotNull, reason: title);
          expect(illustrationPaths.add(illustration!), isTrue, reason: title);
          expect(
            (await rootBundle.load(illustration)).lengthInBytes,
            greaterThan(0),
            reason: illustration,
          );
        }
      }

      expect(coverPaths, hasLength(20));
      expect(illustrationPaths, hasLength(400));
    },
  );

  testWidgets('shows bundled artwork when the requested cover is missing', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: NovelCoverImage(
          imageUrl: 'assets/novel_covers/cover_not_generated.png',
          fallbackTitle: 'Cerita Uji',
        ),
      ),
    );
    await tester.pumpAndSettle();

    final fallbackImages = tester.widgetList<Image>(
      find.byWidgetPredicate((widget) {
        if (widget is! Image) return false;
        final provider = widget.image;
        final imageProvider = provider is ResizeImage
            ? provider.imageProvider
            : provider;
        return imageProvider is AssetImage &&
            imageProvider.assetName == 'assets/novel_covers/image.png';
      }),
    );
    expect(fallbackImages, hasLength(1));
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
