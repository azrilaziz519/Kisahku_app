import 'package:flutter/material.dart';

class ReaderScreen extends StatefulWidget {
  final String title;
  final String content;

  const ReaderScreen({super.key, required this.title, required this.content});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  final Color bgColor = const Color(0xFF121212);
  final Color cardColor = const Color(0xFF1E1E1E);
  final Color goldColor = const Color(0xFFFFB300);
  final Color primaryPurple = const Color(0xFFB39DDB);

  int _currentChapter = 1;
  final int _totalChapters = 10;

  final List<Map<String, String>> _chaptersData = [
    {
      'title': 'Awal Mula',
      'content': 'Di dalam laboratorium bawah tanah yang sunyi, hanya ada suara tetesan air dan aroma belerang yang menyengat. Chen Wei, pemuda berbakat itu, menatap cairan biru di dalam tabung reaksi.\n\n"Jika ramuan ini berhasil, aku akan mengubah takdir dunia," bisiknya.\n\nTiba-tiba, tabung itu bergetar hebat. Cahaya terang menyilaukan matanya, dan sebuah suara kuno bergema di kepalanya: "Kau telah membangunkan yang seharusnya tertidur."',
    },
    {
      'title': 'Pertemuan',
      'content': 'Pagi itu, matahari belum sepenuhnya terbit. Chen Wei berjalan menyusuri pasar kota sambil menyembunyikan tangannya yang mulai mengeluarkan aura biru aneh.\n\nDi sudut pasar, ia tak sengaja menabrak seorang gadis misterius yang mengenakan jubah hitam. "Kau... bukan manusia biasa," bisik gadis itu sambil menatap mata Chen Wei tajam.\n\nChen Wei tersentak. Ini pertama kalinya ada orang yang menyadari rahasianya.',
    },
    {
      'title': 'Rahasia Terungkap',
      'content': 'Gadis itu bernama Lyra. Ia mengaku sebagai penjaga gerbang kuno. "Kekuatan yang kau miliki, Alkimia Jiwa, adalah kekuatan terlarang," jelas Lyra di sebuah kedai kopi yang sepi.\n\n"Kekaisaran akan memburumu jika tahu. Tapi, kau adalah harapan terakhir untuk menutup celah iblis di utara."\n\nChen Wei mengepalkan tangannya. Ia sadar, hidupnya tidak akan pernah tenang lagi.',
    },
    {
      'title': 'Bahaya Mengintai',
      'content': 'Malam itu, Chen Wei terbangun karena mendengar suara langkah kaki di atap rumahnya. Ia melirik ke luar jendela, dan melihat bayangan hitam bergerak cepat.\n\n"Pemburu Kekaisaran," gumamnya.\n\nDengan sigap, ia menggunakan ramuan pelindung dan melompat keluar jendela, memulai pelarian pertamanya di bawah guyuran hujan deras.',
    },
    {
      'title': 'Pelarian',
      'content': 'Chen Wei berlari masuk ke hutan terlarang di pinggir kota. Di sana, cahaya bulan menembus dedaunan, memberi kekuatan pada ramuan alkimianya.\n\nNamun, sang pemburu tidak menyerah. Sebuah panah api melesat ke arahnya. Chen Wei berguling ke samping, dan dengan cepat merapal sihir pertahanan dari buku kuno yang ia bawa.',
    },
    {
      'title': 'Kekuatan Baru',
      'content': 'Di ambang kematian, Chen Wei merasakan aliran energi yang luar biasa dari dalam dirinya. Tangannya bersinar terang, dan tiba-tiba, akar-akar pohon di sekitarnya bangkit dan menyerang para pemburu.\n\n"Kekuatan... macam apa ini?" bisiknya takjub. Lyra muncul dari balik bayangan. "Itu adalah wujud aslimu, Chen Wei."',
    },
    {
      'title': 'Pengkhianatan',
      'content': 'Lyra membawa Chen Wei ke perkemahan rahasia para pemberontak. Namun, sesampainya di sana, sambutan mereka dingin. Salah satu pemberontak, seorang pria tua, menunjuk Chen Wei.\n\n"Kau membawa Alkimia Jiwa ke sini? Kau sudah mengkhianati kami, Lyra!"\n\nTernyata, ada mata-mata di antara mereka.',
    },
    {
      'title': 'Pertempuran Pertama',
      'content': 'Pertempuran pecah di tengah hutan. Pasukan Kekaisaran berhasil menemukan lokasi perkemahan. Chen Wei, yang baru saja menguasai kekuatan barunya, harus bertarung melindungi orang-orang yang tadinya membencinya.\n\nCahaya biru dan merah saling bertabrakan di langit malam. Ini adalah ujian pertama Chen Wei sebagai seorang legenda.',
    },
    {
      'title': 'Titik Balik',
      'content': 'Setelah pertempuran sengit, Chen Wei berhasil mengusir pasukan Kekaisaran. Namun, harga yang harus dibayar mahal. Banyak pemberontak tewas, termasuk pria tua yang menuduhnya.\n\nSambil menatap reruntuhan perkemahan, Chen Wei bersumpah: "Aku tidak akan bersembunyi lagi. Aku akan merebut kembali takhta ini!"',
    },
    {
      'title': 'Keputusan Akhir',
      'content': 'Di babak akhir ini, Chen Wei berdiri di atas puncak gunung. Lyra berdiri di sampingnya. Mereka menatap kota Kekaisaran yang megah di kejauhan.\n\n"Siap untuk babak baru?" tanya Lyra.\n\nChen Wei tersenyum tipis, aura emas dan biru menyelimuti tubuhnya. "Ayo kita akhiri tirani ini."\n\n(Bab 10 selesai. Nantikan kelanjutannya!)',
    },
  ];

  void _changeChapter(int newChapter) {
    if (newChapter >= 1 && newChapter <= _totalChapters) {
      setState(() {
        _currentChapter = newChapter;
      });
    }
  }

  void _showChapterList() {
    showModalBottomSheet(
      context: context,
      backgroundColor: cardColor,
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
                    return ListTile(
                      onTap: () {
                        Navigator.pop(context);
                        _changeChapter(chapterNum);
                      },
                      title: Text(
                        'Bab $chapterNum: ${_chaptersData[index]['title']}',
                        style: TextStyle(
                          color: isCurrent ? goldColor : Colors.white,
                          fontWeight: isCurrent
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      trailing: isCurrent
                          ? const Icon(
                              Icons.play_arrow,
                              color: Color(0xFFFFB300),
                            )
                          : null,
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
    final currentData = _chaptersData[_currentChapter - 1];

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.format_list_bulleted,
              color: Colors.white,
              size: 24,
            ),
            onPressed: _showChapterList,
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: _currentChapter / _totalChapters,
            backgroundColor: cardColor,
            valueColor: AlwaysStoppedAnimation<Color>(goldColor),
            minHeight: 4,
          ),
          Expanded(
            child: SingleChildScrollView(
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
                      color: primaryPurple.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.menu_book,
                          size: 12,
                          color: Colors.purpleAccent,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'SERIAL VIP EKSKLUSIF',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: primaryPurple,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'BAB $_currentChapter',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currentData['title']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    currentData['content']!,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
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
              color: cardColor,
              border: Border(top: BorderSide(color: Colors.grey.shade900)),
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
                              ? Colors.white
                              : Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Sebelumnya',
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              'Bab ${_currentChapter - 1}',
                              style: TextStyle(
                                color: _currentChapter > 1
                                    ? Colors.white
                                    : Colors.grey,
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
                        backgroundColor: goldColor,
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
                                'Bab ${_currentChapter + 1}',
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
                            Icons.chevron_right,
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
