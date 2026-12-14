import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:kisahku_app/data/novel_catalog.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('contains all novels with their expected chapter counts', () {
    expect(NovelCatalog.novels, hasLength(10));
    final first = NovelCatalog.findByTitle('Takdir di Dunia yang Terulang');
    final second = NovelCatalog.findByTitle('Bintang yang Jatuh untuk Kita');
    final third = NovelCatalog.findByTitle('Tidak Ada Jalan Keluar');
    final fourth = NovelCatalog.findByTitle('Raja Terakhir dari Dunia Kelam');
    final fifth = NovelCatalog.findByTitle('Sebelum Kita Menjadi Asing');
    final sixth = NovelCatalog.findByTitle(
      'Seribu Musim untuk Memahami Manusia',
    );
    final seventh = NovelCatalog.findByTitle('Sebelum Lagu Terakhir Berakhir');
    final eighth = NovelCatalog.findByTitle('HEROES: Dewa di Mata Manusia');
    final ninth = NovelCatalog.findByTitle('Pemuda Biasa dari Lunaris');
    final tenth = NovelCatalog.findByTitle(
      'THE LAST VERDICT: Penghakiman Terakhir',
    );
    expect(first, isNotNull);
    expect(second, isNotNull);
    expect(third, isNotNull);
    expect(fourth, isNotNull);
    expect(fifth, isNotNull);
    expect(sixth, isNotNull);
    expect(seventh, isNotNull);
    expect(eighth, isNotNull);
    expect(ninth, isNotNull);
    expect(tenth, isNotNull);
    expect(NovelCatalog.chaptersFor(first!), hasLength(10));
    expect(NovelCatalog.chaptersFor(second!), hasLength(10));
    expect(NovelCatalog.chaptersFor(third!), hasLength(10));
    expect(NovelCatalog.chaptersFor(fourth!), hasLength(10));
    expect(NovelCatalog.chaptersFor(fifth!), hasLength(10));
    expect(NovelCatalog.chaptersFor(sixth!), hasLength(10));
    expect(NovelCatalog.chaptersFor(seventh!), hasLength(10));
    expect(NovelCatalog.chaptersFor(eighth!), hasLength(10));
    expect(NovelCatalog.chaptersFor(ninth!), hasLength(10));
    expect(NovelCatalog.chaptersFor(tenth!), hasLength(10));
  });

  test('loads the submitted cover and first chapter illustrations', () async {
    final novel = NovelCatalog.findByTitle('Takdir di Dunia yang Terulang')!;
    final chapters = NovelCatalog.chaptersFor(novel);

    final cover = await rootBundle.load(novel['image'] as String);
    expect(cover.lengthInBytes, greaterThan(0));

    expect(
      chapters[0].illustration,
      'assets/story_illustrations/takdir_di_dunia_yang_terulang_bab_01.png',
    );
    final firstIllustration = await rootBundle.load(chapters[0].illustration!);
    expect(firstIllustration.lengthInBytes, greaterThan(0));
    expect(
      chapters.skip(1).every((chapter) => chapter.illustration == null),
      isTrue,
    );

    final second = NovelCatalog.findByTitle('Bintang yang Jatuh untuk Kita')!;
    final secondCover = await rootBundle.load(second['image'] as String);
    expect(secondCover.lengthInBytes, greaterThan(0));
    final secondChapters = NovelCatalog.chaptersFor(second);
    expect(
      secondChapters.every((chapter) => chapter.illustration == null),
      isTrue,
    );

    final third = NovelCatalog.findByTitle('Tidak Ada Jalan Keluar')!;
    final thirdCover = await rootBundle.load(third['image'] as String);
    expect(thirdCover.lengthInBytes, greaterThan(0));
    final thirdChapters = NovelCatalog.chaptersFor(third);
    expect(
      thirdChapters[0].illustration,
      'assets/story_illustrations/tidak_ada_jalan_keluar_bab_01.png',
    );
    final thirdIllustration = await rootBundle.load(
      thirdChapters[0].illustration!,
    );
    expect(thirdIllustration.lengthInBytes, greaterThan(0));
    expect(
      thirdChapters.skip(1).every((chapter) => chapter.illustration == null),
      isTrue,
    );

    final fourth = NovelCatalog.findByTitle('Raja Terakhir dari Dunia Kelam')!;
    final fourthChapters = NovelCatalog.chaptersFor(fourth);
    expect(
      fourth['image'],
      'assets/novel_covers/raja_terakhir_dari_dunia_kelam.png',
    );
    expect(
      fourthChapters[0].illustration,
      'assets/story_illustrations/raja_terakhir_dari_dunia_kelam_bab_01.png',
    );
    expect(
      fourthChapters[3].illustration,
      'assets/story_illustrations/raja_terakhir_dari_dunia_kelam_bab_04.png',
    );
    expect(
      fourthChapters[7].illustration,
      'assets/story_illustrations/raja_terakhir_dari_dunia_kelam_bab_08.png',
    );
    final fourthCover = await rootBundle.load(fourth['image'] as String);
    expect(fourthCover.lengthInBytes, greaterThan(0));
    for (final index in [0, 3, 7]) {
      final illustration = await rootBundle.load(
        fourthChapters[index].illustration!,
      );
      expect(illustration.lengthInBytes, greaterThan(0));
    }
    expect(
      fourthChapters
          .asMap()
          .entries
          .where((entry) => ![0, 3, 7].contains(entry.key))
          .every((entry) => entry.value.illustration == null),
      isTrue,
    );

    final fifth = NovelCatalog.findByTitle('Sebelum Kita Menjadi Asing')!;
    expect(
      fifth['image'],
      'assets/novel_covers/sebelum_kita_menjadi_asing.png',
    );
    final fifthCover = await rootBundle.load(fifth['image'] as String);
    expect(fifthCover.lengthInBytes, greaterThan(0));
    final fifthChapters = NovelCatalog.chaptersFor(fifth);
    expect(
      fifthChapters[9].illustration,
      'assets/story_illustrations/sebelum_kita_menjadi_asing_bab_10.png',
    );
    final fifthIllustration = await rootBundle.load(
      fifthChapters[9].illustration!,
    );
    expect(fifthIllustration.lengthInBytes, greaterThan(0));
    expect(
      fifthChapters.take(9).every((chapter) => chapter.illustration == null),
      isTrue,
    );

    final sixth = NovelCatalog.findByTitle(
      'Seribu Musim untuk Memahami Manusia',
    )!;
    expect(
      sixth['image'],
      'assets/novel_covers/seribu_musim_untuk_memahami_manusia.png',
    );
    final sixthCover = await rootBundle.load(sixth['image'] as String);
    expect(sixthCover.lengthInBytes, greaterThan(0));
    final sixthChapters = NovelCatalog.chaptersFor(sixth);
    expect(
      sixthChapters[9].illustration,
      'assets/story_illustrations/seribu_musim_untuk_memahami_manusia_bab_10.png',
    );
    final sixthIllustration = await rootBundle.load(
      sixthChapters[9].illustration!,
    );
    expect(sixthIllustration.lengthInBytes, greaterThan(0));
    expect(
      sixthChapters.take(9).every((chapter) => chapter.illustration == null),
      isTrue,
    );

    final seventh = NovelCatalog.findByTitle('Sebelum Lagu Terakhir Berakhir')!;
    expect(
      seventh['image'],
      'assets/novel_covers/sebelum_lagu_terakhir_berakhir.png',
    );
    final seventhCover = await rootBundle.load(seventh['image'] as String);
    expect(seventhCover.lengthInBytes, greaterThan(0));
    final seventhChapters = NovelCatalog.chaptersFor(seventh);
    expect(seventhChapters[0].title, 'Kereta Terakhir yang Terlewat');
    expect(
      seventhChapters[0].illustration,
      'assets/story_illustrations/sebelum_lagu_terakhir_berakhir_bab_01.png',
    );
    expect(
      seventhChapters[9].illustration,
      'assets/story_illustrations/sebelum_lagu_terakhir_berakhir_bab_10.png',
    );
    for (final index in [0, 9]) {
      final illustration = await rootBundle.load(
        seventhChapters[index].illustration!,
      );
      expect(illustration.lengthInBytes, greaterThan(0));
    }
    expect(
      seventhChapters
          .asMap()
          .entries
          .where((entry) => ![0, 9].contains(entry.key))
          .every((entry) => entry.value.illustration == null),
      isTrue,
    );

    final eighth = NovelCatalog.findByTitle('HEROES: Dewa di Mata Manusia')!;
    expect(
      eighth['image'],
      'assets/novel_covers/heroes_dewa_di_mata_manusia.png',
    );
    final eighthCover = await rootBundle.load(eighth['image'] as String);
    expect(eighthCover.lengthInBytes, greaterThan(0));
    final eighthChapters = NovelCatalog.chaptersFor(eighth);
    expect(
      eighthChapters[0].illustration,
      'assets/story_illustrations/heroes_dewa_di_mata_manusia_bab_01.png',
    );
    final eighthIllustration = await rootBundle.load(
      eighthChapters[0].illustration!,
    );
    expect(eighthIllustration.lengthInBytes, greaterThan(0));
    expect(
      eighthChapters.skip(1).every((chapter) => chapter.illustration == null),
      isTrue,
    );

    final ninth = NovelCatalog.findByTitle('Pemuda Biasa dari Lunaris')!;
    expect(ninth['image'], 'assets/novel_covers/pemuda_biasa_dari_lunaris.png');
    final ninthCover = await rootBundle.load(ninth['image'] as String);
    expect(ninthCover.lengthInBytes, greaterThan(0));
    final ninthChapters = NovelCatalog.chaptersFor(ninth);
    expect(
      ninthChapters.every((chapter) => chapter.illustration == null),
      isTrue,
    );

    final tenth = NovelCatalog.findByTitle(
      'THE LAST VERDICT: Penghakiman Terakhir',
    )!;
    expect(
      tenth['image'],
      'assets/novel_covers/the_last_verdict_penghakiman_terakhir.png',
    );
    final tenthCover = await rootBundle.load(tenth['image'] as String);
    expect(tenthCover.lengthInBytes, greaterThan(0));
    final tenthChapters = NovelCatalog.chaptersFor(tenth);
    expect(
      tenthChapters.every((chapter) => chapter.illustration == null),
      isTrue,
    );
  });
}
