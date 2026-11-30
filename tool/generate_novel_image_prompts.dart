import 'dart:io';

import 'package:kisahku_app/data/novel_catalog.dart';

const _outputPath = 'NOVEL_IMAGE_PROMPTS_20_NOVELS.md';
const _coverStyle =
    'Buat ilustrasi cover novel webtoon semi-realistis, detail sinematik, '
    'komposisi potret rasio 2:3, satu fokus visual yang kuat dan terbaca pada '
    'layar ponsel. Tanpa tulisan, huruf, logo, bingkai, atau watermark.';
const _chapterStyle =
    'Buat satu ilustrasi bab novel webtoon semi-realistis, detail sinematik, '
    'komposisi potret rasio 3:4. Fokus pada satu momen utama, bukan kolase. '
    'Tanpa tulisan, huruf, logo, bingkai, atau watermark. Jangan mengulang '
    'template potret atau pose yang sama; tafsirkan wajah dan pakaian tokoh '
    'secara bebas untuk ilustrasi ini, dan tampilkan tokoh pendukung bila '
    'mereka hadir dalam adegan.';

const _chapterDirections = [
  'Gunakan bidikan lebar yang menonjolkan lokasi; tempatkan tokoh lebih kecil '
      'di dalam latar berlapis agar suasana dan skala terasa kuat.',
  'Gunakan close-up emosional dengan wajah tidak tepat di tengah frame; '
      'sertakan benda penting adegan sebagai detail foreground.',
  'Gunakan sudut pandang dari belakang bahu salah satu tokoh untuk '
      'menonjolkan lawan bicara atau penemuan di depannya.',
  'Gunakan sudut kamera rendah dengan latar menjulang dan siluet tokoh yang '
      'tegas untuk memberi kesan dramatis.',
  'Gunakan sudut pandang tinggi; susun tokoh dan benda di lokasi agar '
      'membentuk pola visual yang menarik.',
  'Gunakan komposisi asimetris dengan ruang kosong yang bermakna; arahkan '
      'perhatian ke konflik atau rahasia dalam adegan.',
  'Gunakan cahaya dari belakang untuk membentuk siluet yang ekspresif, '
      'namun tetap perlihatkan gerak tubuh dan konteks tempat.',
  'Gunakan komposisi diagonal yang dinamis; tekankan gerakan, arah pandang, '
      'atau perubahan mendadak dalam adegan.',
  'Gunakan bidikan dua tokoh dari samping dengan jarak dan bahasa tubuh '
      'berbeda untuk memperjelas hubungan atau ketegangan mereka.',
  'Bingkai adegan melalui unsur lokasi yang memang sesuai, seperti pintu, '
      'lorong, pepohonan, atau jendela, dengan kedalaman ruang yang jelas.',
  'Letakkan petunjuk atau benda penting dekat kamera, sementara tokoh '
      'bereaksi di bidang tengah atau latar.',
  'Jika adegan memuat beberapa orang, gunakan komposisi kelompok dengan '
      'pose, arah pandang, dan peran yang berbeda-beda.',
  'Gunakan sudut pandang dari belakang tokoh yang sedang memasuki atau '
      'mengamati lokasi; tonjolkan hal yang sedang ia lihat.',
  'Gunakan bidikan medium dengan latar yang tetap kaya detail; biarkan '
      'interaksi antar tokoh menjadi pusat, bukan potret tunggal.',
  'Susun lapisan foreground, tokoh, dan latar dengan jelas; gunakan '
      'perbedaan fokus untuk membangun rasa rahasia.',
  'Manfaatkan garis jalan, rak, pagar, atau arsitektur yang ada di adegan '
      'untuk mengarahkan mata menuju momen utama.',
  'Gunakan profil atau siluet samping dengan ekspresi dan gestur yang '
      'berbeda; beri ruang pada suasana lokasi.',
  'Gunakan sudut pandang dekat permukaan tanah atau meja untuk membuat '
      'benda sekitar terasa besar dan adegan lebih imersif.',
  'Fokuskan detail tangan atau objek yang sedang digunakan, dengan wajah '
      'dan reaksi tokoh lain tetap terbaca di belakangnya.',
  'Gunakan komposisi sinematik berlapis dengan posisi tokoh yang tidak '
      'simetris; pilih fokus utama sesuai kejadian bab ini.',
];

String _firstParagraph(String content) =>
    content.split(RegExp(r'\n\s*\n')).first.trim();

void main() {
  final novels = NovelCatalog.novels
      .where((novel) => novel['votes'] == 'Cerita orisinal')
      .toList();
  if (novels.length != 20) {
    throw StateError('Expected 20 new novels, found ${novels.length}.');
  }

  final document = StringBuffer('''
# Prompt Gambar AI — 20 Novel KisahKu

Dokumen ini berisi 20 prompt cover dan 400 prompt ilustrasi bab. Prompt dibuat
dari judul, sinopsis, dan isi bab pada katalog aktif. Hasil gambar belum
dibuat oleh aplikasi ini; gunakan prompt untuk membuat gambar PNG.

## Panduan ilustrasi

1. Prompt bab memakai isi bab sebagai konteks; pilih satu momen kuat dan
   jangan gabungkan beberapa waktu menjadi kolase.
2. Setiap bab memiliki arahan sudut pandang dan komposisi yang berbeda.
   Jangan mengulang potret protagonis dengan pose yang sama.
3. Tidak perlu memakai cover sebagai referensi karakter. Tafsirkan tampilan
   tokoh secara bebas dan tampilkan tokoh pendukung yang ada di adegan.
4. Simpan PNG dengan nama dan lokasi persis yang tertera di atas prompt.
5. Cover berasio potret 2:3; ilustrasi bab berasio potret 3:4.

''');

  var imageCount = 0;
  for (var novelIndex = 0; novelIndex < novels.length; novelIndex++) {
    final novel = novels[novelIndex];
    final title = novel['title'] as String;
    final author = novel['author'] as String;
    final genre = novel['genre'] as String;
    final synopsis = novel['synopsis'] as String;
    final coverPath = novel['image'] as String;
    final chapters = NovelCatalog.chaptersFor(novel);

    document
      ..writeln('## $title')
      ..writeln()
      ..writeln('### Cover — `$coverPath`')
      ..writeln()
      ..writeln('```text')
      ..writeln(
        '$_coverStyle Novel "$title" karya $author, bergenre $genre. '
        'Premis cerita: $synopsis Adegan pembuka: '
        '${_firstParagraph(chapters.first.content)} '
        'Tampilkan protagonis dan konflik utama dengan suasana yang sesuai '
        'cerita. Jangan tampilkan judul novel sebagai teks.',
      )
      ..writeln('```')
      ..writeln();
    imageCount++;

    for (var index = 0; index < chapters.length; index++) {
      final chapter = chapters[index];
      final imagePath = chapter.illustration;
      if (imagePath == null) {
        throw StateError('Missing illustration path: $title, chapter $index.');
      }

      document
        ..writeln('### Bab ${index + 1} — ${chapter.title}')
        ..writeln()
        ..writeln('`$imagePath`')
        ..writeln()
        ..writeln('```text')
        ..writeln(
          '$_chapterStyle '
          '${_chapterDirections[(index + novelIndex * 7) % _chapterDirections.length]} '
          'Novel "$title", bab ${index + 1} "${chapter.title}", genre $genre. '
          'Konteks isi bab: '
          '${chapter.content.replaceAll(RegExp(r'\s+'), ' ').trim()} '
          'Pilih satu momen paling kuat dari konteks tersebut dan gambarkan '
          'aksi serta tokoh yang benar-benar ada di momen itu.',
        )
        ..writeln('```')
        ..writeln();
      imageCount++;
    }
  }

  if (imageCount != 420) {
    throw StateError('Expected 420 image prompts, generated $imageCount.');
  }
  File(_outputPath).writeAsStringSync(document.toString());
  stdout.writeln('Generated $imageCount prompts in $_outputPath');
}
