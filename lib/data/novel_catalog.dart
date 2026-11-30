import 'expanded_novel_data.dart';

export 'expanded_novel_data.dart' show NovelChapter;

class NovelCatalog {
  const NovelCatalog._();

  static const alkimiaTitle = 'Alkimia Jiwa Abadi';

  static const List<Map<String, dynamic>> _originalNovels = [
    {
      'title': alkimiaTitle,
      'author': 'Chen Wei Lin',
      'image': 'assets/novel_covers/alkimia_jiwa_abadi.jpg',
      'genre': 'Kultivasi • Fantasi',
      'rating': '4.9',
      'votes': '3.1k',
      'availableChapters': 20,
      'isVip': true,
      'status': 'Berjalan',
      'synopsis': 'Seorang alkemis muda menemukan rahasia keabadian di dunia yang penuh intrik kekaisaran. Perjalanannya mencari kebenaran membawanya ke pusaran konflik antara faksi-faksi kuno yang menguasai dunia.',
      'content': '''
Di dalam laboratorium bawah tanah yang sunyi, hanya suara tetesan air yang terdengar. Chen Wei berdiri di depan meja batu, menatap cairan biru di dalam tabung reaksi. Selama berbulan-bulan ia mencoba menyempurnakan ramuan itu, berharap dapat menemukan rahasia yang tersembunyi dalam catatan alkimia keluarganya.

"Jika ramuan ini berhasil, aku akan mengubah takdir dunia," bisiknya. Ia menambahkan setetes terakhir. Tabung itu bergetar, lalu cahaya biru menyapu ruangan. Semua botol berdering bersamaan, seolah ada sesuatu yang baru saja terbangun.

Suara kuno bergema di kepalanya: "Kau telah membangunkan yang seharusnya tertidur." Pada telapak tangan Chen Wei muncul tanda berbentuk lingkaran. Jauh di utara, lonceng tua berbunyi tiga kali. Chen Wei belum tahu bahwa seseorang telah merasakan kebangkitannya.
''',
    },
    {
      'title': 'Gadis dari Masa Lalu',
      'author': 'Saras Dewi',
      'image': 'assets/novel_covers/gadis_dari_masa_lalu.jpg',
      'genre': 'Romansa Masa Lalu',
      'rating': '4.8',
      'votes': '1.8k',
      'availableChapters': 20,
      'isVip': false,
      'status': 'Berlanjut',
      'synopsis': 'Sebuah kecelakaan membuat Rania kehilangan ingatannya. Saat ia berusaha mengingat masa lalunya, ia bertemu dengan seorang pria misterius yang mengaku sebagai tunangannya. Namun, ada rahasia gelap di balik hubungan mereka.',
      'content': 'Hujan turun deras di luar jendela kafe. Rania menatap cangkir kopinya yang sudah dingin. Di seberang meja, seorang pria dengan jas hitam tersenyum tipis.\n\n"Kau tidak ingat padaku, Ran?" tanyanya lembut.\n\nRania menggeleng. "Aku bahkan tidak ingat siapa diriku sendiri."\n\nPria itu mengulurkan tangan, menyentuh punggung tangan Rania. "Tidak apa-apa. Aku akan menunggumu mengingat semuanya. Atau... kita bisa memulai dari awal."\n\nNamun, di dalam tas Rania, ada sebuah surat lusuh yang bertuliskan: *Jangan pernah percaya pada pria itu.*',
    },
    {
      'title': 'Penguasa Bayangan',
      'author': 'Arya Ksatria',
      'image': 'assets/novel_covers/penguasa_bayangan.jpg',
      'genre': 'Isekai • Aksi',
      'rating': '4.9',
      'votes': '5.4k',
      'availableChapters': 20,
      'isVip': true,
      'status': 'Berjalan',
      'synopsis': 'Terlahir kembali di dunia pedang dan sihir, Arka menyadari bahwa ia memiliki kekuatan unik: mengendalikan bayangan. Kekuatan ini membuatnya diburu oleh Kekaisaran. Kini ia harus memilih: bersembunyi atau melawan.',
      'content': 'Darah mengalir di jalanan berbatu. Arka berdiri di tengah kekacauan, dikelilingi oleh mayat para prajurit kekaisaran. Bayangannya bergerak sendiri, menari seperti ular hitam di bawah cahaya bulan.\n\n"Kau monster!" teriak seorang prajurit yang tersisa.\n\nArka tersenyum dingin. "Bukan monster. Aku hanya bayangan yang kalian ciptakan sendiri."\n\nDengan satu kibasan tangan, bayangan itu melesat dan menelan prajurit terakhir. Arka melangkah pergi, meninggalkan kota yang terbakar di belakangnya. Ia tahu, perjalanannya baru dimulai.',
    },
    {
      'title': 'Sang Permaisuri Tirani',
      'author': 'Clara V. Estelle',
      'image': 'assets/novel_covers/sang_permaisuri_tirani.jpg',
      'genre': 'Kerajaan • Intrik',
      'rating': '4.7',
      'votes': '2.2k',
      'availableChapters': 20,
      'isVip': true,
      'status': 'Berjalan',
      'synopsis': 'Dijodohkan dengan kaisar kejam, Putri Elena harus bertahan hidup di istana yang penuh intrik. Dengan kecerdasannya, ia perlahan mengubah dirinya dari boneka politik menjadi penguasa sejati yang ditakuti.',
      'content': 'Aula istana sunyi. Elena berdiri di depan singgasana, menatap kaisar yang baru saja mengumumkan hukuman mati bagi menterinya sendiri.\n\n"Kau tidak setuju, Permaisuri?" tanya kaisar, matanya tajam.\n\nElena tersenyum anggun. "Aku hanya berpikir, Yang Mulia... bukankah lebih baik memanfaatkan pengkhianat itu daripada membunuhnya? Ia masih punya informasi berharga."\n\nKaisar terdiam. Seluruh aula menahan napas. Elena tahu, ia baru saja memenangkan satu pertempuran kecil. Tapi perang untuk takhta baru saja dimulai.',
    },
    {
      'title': 'Hujan di Salemba',
      'author': 'Rendi Pratama',
      'image': 'assets/novel_covers/hujan_di_salemba.jpg',
      'genre': 'Kampus • Slice of Life',
      'rating': '4.6',
      'votes': '890',
      'availableChapters': 20,
      'isVip': false,
      'status': 'Tamat',
      'synopsis': 'Kisah cinta dan persahabatan mahasiswa di kampus Salemba. Di tengah tekanan akademik dan dinamika organisasi, mereka belajar arti kedewasaan, kehilangan, dan mimpi yang harus diperjuangkan.',
      'content': 'Hujan mengguyur gedung fakultas. Rian duduk di koridor, memandangi tugas akhirnya yang berantakan. Di sebelahnya, Sinta menyerahkan secangkir kopi hangat.\n\n"Masih stuck?" tanyanya.\n\nRian mengangguk lesu. "Aku rasa aku salah jurusan."\n\nSinta tertawa. "Setiap orang pernah merasa begitu. Tapi ingat, Rian... badai pasti berlalu. Yang penting kau terus berjalan, meski pelan."\n\nRian menatap Sinta. Ada kehangatan yang aneh di dadanya. Mungkin, hujan di Salemba tidak seburuk yang ia bayangkan.',
    },
    {
      'title': 'Kutukan Malam Jumat',
      'author': 'Bagus Santoso',
      'image': 'assets/novel_covers/kutukan_malam_jumat.jpg',
      'genre': 'Horor • Misteri Klenik',
      'rating': '4.8',
      'votes': '1.4k',
      'availableChapters': 20,
      'isVip': true,
      'status': 'Berjalan',
      'synopsis': 'Lima mahasiswa yang iseng mengadakan ritual di sebuah rumah terbengkalai. Sejak malam itu, mereka diteror oleh sosok misterius. Satu per satu dari mereka mulai hilang secara misterius.',
      'content': 'Malam Jumat, pukul 12 malam. Kelima mahasiswa itu berdiri di depan rumah tua yang sudah lama kosong. Lilin-lilin menerangi wajah mereka yang gugup.\n\n"Kita yakin mau lakuin ini?" tanya Dimas.\n\n"Ah, santai aja. Ini cuma mitos," jawab Bagas sambil menyalakan lilin terakhir.\n\nNamun, saat doa terakhir diucapkan, pintu rumah tua itu terbuka sendiri. Angin dingin bertiup, dan terdengar suara tawa anak kecil dari dalam.\n\n"Kita... masuk?" bisik Sarah.\n\nTiba-tiba, seekor tangan putih pucat meraih kaki Sarah dari balik pintu. Sarah menjerit. Malam itu, teror dimulai.',
    },
  ];

  static final List<Map<String, dynamic>> novels = List.unmodifiable([
    ..._originalNovels,
    ...additionalNovelStories.map(
      (story) => Map<String, dynamic>.unmodifiable(story.toNovelMap()),
    ),
  ]);

  static const Map<String, String> _firstChapterTitles = {
    'Gadis dari Masa Lalu': 'Surat di Dalam Tas',
    'Penguasa Bayangan': 'Bayangan yang Menjawab',
    'Sang Permaisuri Tirani': 'Satu Langkah di Balairung',
    'Hujan di Salemba': 'Kopi di Tengah Hujan',
    'Kutukan Malam Jumat': 'Rumah di Ujung Gang',
  };

  static const Map<String, String> _firstChapterIllustrations = {
    'Gadis dari Masa Lalu':
        'assets/story_illustrations/gadis_bab_01_kafe_hujan.png',
    'Penguasa Bayangan':
        'assets/story_illustrations/penguasa_bab_01_bayangan_hidup.png',
    'Sang Permaisuri Tirani':
        'assets/story_illustrations/permaisuri_bab_01_aula_istana.png',
    'Hujan di Salemba':
        'assets/story_illustrations/hujan_bab_01_koridor_kampus.png',
    'Kutukan Malam Jumat':
        'assets/story_illustrations/kutukan_bab_01_rumah_tua.png',
  };

  static const Map<String, List<NovelChapter>> _additionalChapters = {
    'Gadis dari Masa Lalu': [
      NovelChapter(
        title: 'Kunci di Balik Cermin',
        illustration: 'assets/story_illustrations/gadis_bab_02_foto_lama.png',
        content: '''
Rania menunggu sampai kafe hampir tutup sebelum membuka surat lusuh itu. Tulisan di dalamnya mirip tulisannya sendiri: "Kalau aku lupa, cari kunci di apartemen lama. Jangan biarkan Arga membawamu ke jembatan."

Arga datang menjemputnya dengan payung hitam. Ia mengaku mereka telah bertunangan, tetapi Rania tidak menemukan cincin atau satu pun foto pertunangan. Keesokan harinya, ia meminta Nisa, sahabat lamanya, menemaninya ke apartemen yang sudah lama terkunci.

Di balik cermin kamar, mereka menemukan sebuah kunci kecil dan foto Rania berdiri di tepi jembatan bersama Arga. Di belakang foto tertulis tanggal malam kecelakaan. Saat melihatnya, suara rem dan hujan deras mendadak terngiang di kepala Rania.
''',
      ),
      NovelChapter(
        title: 'Nama yang Tertinggal',
        illustration:
            'assets/story_illustrations/gadis_bab_03_surat_rahasia.png',
        content: '''
Dengan kunci itu, Rania membuka laci meja yang selama ini macet. Di dalamnya ada salinan laporan kecelakaan dan halaman buku harian. Catatan terakhir menyebutkan bahwa ia pergi ke jembatan sendirian untuk mengakhiri hubungannya dengan Arga.

Arga datang sebelum mereka selesai membaca. Ia tidak menyangkal tulisan itu, tetapi bersikeras bahwa Rania sedang marah dan tidak sungguh-sungguh ingin berpisah. Nisa meminta Arga pergi. Untuk pertama kalinya, Rania merasa ia berhak menentukan siapa yang boleh mendekatinya.

Setelah Arga pergi, sebuah pesan masuk dari nomor tak dikenal: "Kau sudah menemukan suratnya. Sekarang ingat siapa yang mengemudikan mobil malam itu." Rania menatap foto jembatan. Ingatannya belum pulih sepenuhnya, tetapi ia tahu kecelakaan itu bukan sekadar takdir.
''',
      ),
      NovelChapter(
        title: 'Jejak di Jembatan',
        content: '''
Rania dan Nisa kembali ke jembatan pada siang hari. Rania mengenali pagar besi yang penyok dan bekas cat biru pada sisi jalan. Ia mengingat dirinya bertengkar dengan Arga, lalu berjalan pergi sebelum sebuah mobil berhenti mendadak di belakangnya.

Seorang pedagang di dekat jembatan mengenali mobil itu sebagai milik keluarga Arga. Ia tidak melihat siapa yang mengemudi, tetapi mendengar seseorang meminta Rania masuk. Rania mulai yakin ada bagian malam itu yang sengaja disembunyikan.
''',
      ),
      NovelChapter(
        title: 'Saksi dari Seberang Jalan',
        content: '''
Nisa menemukan pemilik warung yang dulu berjaga di seberang jembatan. Perempuan itu ingat melihat Rania berjalan sendirian saat hujan, sementara Arga tiba beberapa menit kemudian bersama seorang pria lain.

Sebelum mereka sempat bertanya lebih jauh, seorang pengendara mengambil foto dari kejauhan. Rania tidak lagi merasa aman di kota itu. Ia meminta Nisa membantunya mencari rekaman kamera toko sebelum seseorang menghapus jejak yang tersisa.
''',
      ),
      NovelChapter(
        title: 'Rekaman yang Terpotong',
        content: '''
Pemilik toko menunjukkan rekaman malam kecelakaan. Gambar buram itu memperlihatkan mobil Arga melaju melewati jembatan, berhenti, lalu mundur beberapa meter. Setelah itu layar mendadak gelap selama hampir satu menit.

Rania mengenali mantel yang dipakainya sendiri di tepi jalan. Ia tidak ingat apa yang terjadi setelahnya, tetapi melihat Arga turun dari mobil dan berbicara dengan seseorang di luar jangkauan kamera. Nisa menyimpan salinannya sebelum rekaman itu menghilang.
''',
      ),
      NovelChapter(
        title: 'Pengakuan Arga',
        content: '''
Arga datang ke apartemen dan meminta bicara tanpa Nisa. Rania menolak pergi berdua dengannya, tetapi bersedia mendengarkan di ruang tamu. Arga akhirnya mengakui bahwa mereka bertengkar malam itu karena ia menyembunyikan keputusan penting tentang keluarga Rania.

Ia mengaku mengemudikan mobil, tetapi bersikeras kecelakaan terjadi saat ia berusaha menghindari seseorang di jalan. Rania melihat ketakutan di wajahnya, namun belum tahu apakah itu penyesalan atau rasa takut terbongkar.
''',
      ),
      NovelChapter(
        title: 'Nama di Laporan Rumah Sakit',
        content: '''
Salinan laporan rumah sakit menyebut seorang pasien lain dibawa dari lokasi yang sama. Namanya, Damar, pernah bekerja untuk ayah Rania dan menghilang setelah kecelakaan. Nisa menemukan alamat lama Damar di pinggir kota.

Rania mulai mengingat suara seseorang yang memanggilnya menjauh dari mobil. Ingatan itu belum utuh, tetapi cukup untuk membuatnya ingin mencari Damar sendiri. Kali ini ia memilih memberi tahu Nisa ke mana ia pergi.
''',
      ),
      NovelChapter(
        title: 'Rumah yang Menyimpan Surat',
        content: '''
Rumah Damar kosong, tetapi kotak surat di beranda dipenuhi amplop yang tidak pernah dikirim. Di dalam salah satunya, Rania menemukan surat tulisan tangannya yang meminta Damar menyimpan bukti tentang perusahaan keluarga.

Sebuah foto lama menunjukkan ayahnya dan ayah Arga berdiri di depan gedung yang sama. Di balik foto tertulis tanggal sebelum kecelakaan. Masa lalu Rania ternyata terhubung dengan rahasia yang jauh lebih besar dari pertunangannya.
''',
      ),
      NovelChapter(
        title: 'Damar Kembali',
        content: '''
Damar muncul saat Rania dan Nisa hendak pergi. Ia menjelaskan bahwa ia menjauh karena mendapat ancaman setelah kecelakaan. Malam itu ia melihat mobil Arga menabrak pembatas setelah Rania turun, lalu membantu membawa Rania ke rumah sakit.

Damar tidak tahu siapa yang menghapus rekaman, tetapi menyimpan salinan dokumen yang ditakuti keluarga Arga. Ia bersedia menyerahkannya jika Rania siap menerima bahwa kecelakaan itu bukan satu-satunya hal yang disembunyikan darinya.
''',
      ),
      NovelChapter(
        title: 'Dokumen Perusahaan',
        content: '''
Dokumen Damar menunjukkan bahwa perusahaan keluarga Rania memalsukan laporan keselamatan sebelum sebuah insiden besar. Ayah Rania berusaha mengungkapnya, sementara keluarga Arga ingin menutup kasus itu agar perusahaan tetap berdiri.

Rania merasa marah karena semua orang memutuskan apa yang boleh ia ketahui. Nisa mengingatkannya bahwa kebenaran tidak menghapus pilihan yang pernah dibuatnya. Rania memilih membaca seluruh berkas sebelum mengambil keputusan.
''',
      ),
      NovelChapter(
        title: 'Ingatan di Tepi Hujan',
        content: '''
Hujan deras membawakan kembali potongan ingatan yang hilang. Rania teringat ia meminta Arga mengantarnya ke jembatan untuk mengambil dokumen dari Damar. Mereka bertengkar saat Arga tahu isi dokumen itu dapat menghancurkan keluarganya.

Rania turun dari mobil dan berjalan menjauh. Arga menyusul, lalu sebuah kendaraan lain melintas terlalu dekat. Benturan itu membuatnya jatuh; suara rem dan kaca pecah kembali memenuhi pikirannya.
''',
      ),
      NovelChapter(
        title: 'Bukti yang Disembunyikan',
        content: '''
Damar mengaku mengambil tas Rania dari lokasi sebelum pihak perusahaan tiba. Di dalamnya tersimpan kartu memori berisi rekaman percakapan ayah Arga dengan seorang pejabat. Ia menyimpannya karena takut, tetapi kini menyerahkan kartu itu kepada Rania.

Rekaman tersebut membuktikan bahwa Arga mengetahui upaya menutup insiden perusahaan. Ia tidak mengatur kecelakaan, namun memilih diam setelahnya. Rania menyadari kebenaran tidak membuat Arga sepenuhnya jahat ataupun sepenuhnya dapat dipercaya.
''',
      ),
      NovelChapter(
        title: 'Pilihan Nisa',
        content: '''
Nisa mendapat tawaran pekerjaan di kota lain dan ragu meninggalkan Rania saat penyelidikan belum selesai. Rania memintanya tidak menunda hidupnya demi menjadi penjaga bagi orang lain.

Mereka berjanji tetap saling mendukung dari mana pun. Nisa membantu mengatur salinan dokumen agar aman, lalu menyerahkan keputusan berikutnya kepada Rania. Untuk pertama kalinya sejak kehilangan ingatan, Rania merasa ia tidak perlu menghadapi masa depan sendirian.
''',
      ),
      NovelChapter(
        title: 'Pertemuan Terakhir dengan Arga',
        content: '''
Rania menemui Arga di kafe yang sama tempat mereka pertama kali bertemu kembali. Ia menunjukkan salinan rekaman dan meminta jawaban tanpa alasan yang dibuat-buat. Arga mengakui ia memilih melindungi keluarganya daripada mengatakan kebenaran.

Ia meminta kesempatan memperbaiki semuanya, tetapi Rania tidak menjanjikan hubungan mereka akan kembali seperti dulu. Ia hanya mengatakan bahwa memaafkan bukan berarti melupakan batas yang telah dilanggar.
''',
      ),
      NovelChapter(
        title: 'Kesaksian Damar',
        content: '''
Damar bersedia memberi kesaksian kepada penyidik. Ia menceritakan bagaimana dokumen keselamatan diubah dan bagaimana tekanan membuatnya menghilang. Rania ikut menyerahkan kartu memori, meski tahu namanya akan ikut terseret dalam kasus itu.

Penyelidikan resmi dibuka kembali. Keluarga Arga membantah tuduhan, tetapi bukti dari beberapa sumber membuat mereka tak bisa lagi mengendalikan cerita. Rania mulai memahami bahwa mengingat masa lalu juga berarti memilih apa yang akan ia lakukan sekarang.
''',
      ),
      NovelChapter(
        title: 'Sidang yang Tertunda',
        content: '''
Sidang pertama ditunda setelah pihak perusahaan meminta waktu untuk memeriksa bukti. Rania kecewa, tetapi ia tidak lagi menganggap penundaan sebagai alasan untuk menyerah. Ia menulis kronologi kejadian dengan kata-katanya sendiri.

Di luar gedung, Arga menunggu tanpa mendekat. Rania melihatnya, lalu memilih berjalan bersama Damar. Keputusan kecil itu terasa seperti langkah pertama untuk mengambil kembali kendali atas hidupnya.
''',
      ),
      NovelChapter(
        title: 'Surat untuk Diri Sendiri',
        content: '''
Rania menemukan surat lain yang pernah ia tulis sebelum kecelakaan. Isinya bukan petunjuk tentang siapa yang harus dipercaya, melainkan pengingat agar ia tidak mengukur dirinya dari ingatan orang lain.

Ia membaca surat itu berkali-kali, kemudian menyimpan salinannya di meja. Masa lalunya mungkin akan terus menyisakan bagian yang kabur, tetapi ia dapat memilih siapa dirinya tanpa menunggu semua jawaban datang.
''',
      ),
      NovelChapter(
        title: 'Kebenaran di Ruang Sidang',
        content: '''
Dalam sidang lanjutan, Damar bersaksi dan rekaman diputar di hadapan semua pihak. Arga mengakui ia mengetahui upaya menutup insiden, tetapi menegaskan ia tidak menyebabkan kecelakaan Rania. Kesaksiannya membuat keluarganya sendiri berbalik menentangnya.

Rania menceritakan apa yang ia ingat tanpa menambah atau mengurangi. Ia tidak tahu keputusan akhir pengadilan, tetapi untuk pertama kalinya kisahnya tidak ditentukan oleh orang lain.
''',
      ),
      NovelChapter(
        title: 'Memulai dari Awal',
        content: '''
Beberapa bulan kemudian, penyelidikan perusahaan berlanjut dan Damar kembali bekerja dengan namanya sendiri. Nisa memulai pekerjaan barunya, sementara Rania mengikuti terapi untuk memulihkan dirinya tanpa memaksa ingatan yang belum kembali.

Arga mengirim surat permintaan maaf tanpa meminta balasan. Rania membacanya, lalu menyimpannya bersama surat lamanya. Ia belum tahu apakah mereka akan bertemu lagi, tetapi kini ia tahu bahwa awal baru tidak harus berarti mengulang hubungan lama.
''',
      ),
    ],
    'Penguasa Bayangan': [
      NovelChapter(
        title: 'Lorong di Bawah Kota',
        illustration:
            'assets/story_illustrations/penguasa_bab_02_lorong_bawah_tanah.png',
        content: '''
Arka meninggalkan jalan yang terbakar sebelum pasukan lain tiba. Bayangannya bergerak lebih dulu, menyusuri celah sempit di antara batu-batu. Ia mengikutinya sampai menemukan pintu besi menuju lorong bawah tanah.

Di sana, seorang anak bernama Jati bersembunyi sambil memeluk liontin kerajaan yang retak. Jati mengatakan para prajurit mencari siapa pun yang pernah melihat seorang perempuan berjubah perak. Gambaran itu membuat Arka teringat pada Rhea, kakaknya yang menghilang bertahun-tahun lalu.

Bayangan Arka menjulur ke arah liontin, lalu menggambar lambang yang sama di lantai. Bukan suara asing yang memanggil dari kegelapan—melainkan suara Rhea, menyebut nama masa kecilnya. Arka sadar kekuatannya menyimpan jejak orang yang pernah menyentuhnya.
''',
      ),
      NovelChapter(
        title: 'Lambang Sang Pemburu',
        illustration:
            'assets/story_illustrations/penguasa_bab_03_lambang_pemburu.png',
        content: '''
Jati membawa Arka ke pintu keluar yang tersembunyi di balik sumur tua. Begitu mereka muncul, seorang pemburu bertopeng sudah menunggu. Ia mengaku tahu tempat Rhea ditahan dan menawarkan untuk mengantar Arka ke sana.

Tawaran itu memiliki harga: Arka harus menyerahkan Jati dan liontinnya. Bayangan di kaki Arka berubah gelisah, tetapi tidak menyerang. Arka memilih melindungi anak itu. Ia membentuk perisai gelap, cukup untuk membuka jalan bagi Jati melarikan diri.

Pemburu itu mundur dan menjatuhkan lencana kekaisaran. Di balik topengnya, Arka melihat tanda yang sama dengan lambang pada liontin. "Kau semakin mirip dengan orang yang kucari," katanya sebelum menghilang. Arka menggenggam lencana itu. Kini ia tahu pengejarannya berhubungan dengan keluarganya sendiri.
''',
      ),
      NovelChapter(
        title: 'Jalan ke Utara',
        content: '''
Arka dan Jati mengikuti lambang pada lencana menuju utara. Mereka menumpang gerobak pedagang yang menghindari jalan utama karena patroli Kekaisaran semakin rapat. Jati bercerita bahwa liontin itu diwariskan ibunya sebelum ia menghilang.

Pada malam hari, bayangan Arka bergerak membentuk peta di tanah. Jalur yang ditunjukkannya berakhir di benteng tua yang tidak tercantum pada peta mana pun.
''',
      ),
      NovelChapter(
        title: 'Benteng Tanpa Panji',
        content: '''
Benteng itu tampak kosong, tetapi pintunya baru saja digunakan. Arka menemukan tanda-tanda bahwa para pemburu membawa tahanan melewati ruang bawah tanah. Jati mengenali pola ukiran pada dinding sebagai lambang keluarga ibunya.

Sebelum mereka sempat mencari jalan masuk, seorang pemanah berjubah abu-abu menghadang. Ia memperkenalkan diri sebagai Mira, mantan prajurit yang membelot setelah melihat daftar tahanan anak-anak.
''',
      ),
      NovelChapter(
        title: 'Tawanan di Bawah Tanah',
        content: '''
Mira membantu mereka memasuki benteng lewat saluran air. Di ruang bawah tanah, Arka menemukan para tahanan yang kehilangan kekuatan karena gelang penekan sihir. Rhea tidak ada di antara mereka, tetapi seorang penjaga mengenali nama itu.

Saat alarm berbunyi, Arka menahan pintu dengan bayangan sementara Mira membebaskan para tahanan. Jati menemukan daftar pemindahan yang menyebut ibu kota sebagai tujuan berikutnya.
''',
      ),
      NovelChapter(
        title: 'Kisah Mira',
        content: '''
Mereka bersembunyi di gua setelah melarikan diri. Mira mengaku pernah mengawal Rhea ke ibu kota, tetapi membiarkannya dibawa karena ancaman terhadap keluarganya. Ia kini membantu Arka bukan untuk menebus semuanya, melainkan karena para tahanan masih membutuhkan pertolongan.

Arka sulit mempercayainya. Jati mengingatkan bahwa setiap orang punya kesempatan memilih langkah berikutnya. Mereka sepakat menuju ibu kota bersama, dengan Mira menunjukkan jalur rahasia.
''',
      ),
      NovelChapter(
        title: 'Kota di Balik Kabut',
        content: '''
Di perbatasan, kabut sihir menutupi kota yang menjadi tempat singgah para pemburu. Bayangan Arka dapat melihat jalan di dalamnya, tetapi setiap kali ia menggunakannya, suara Rhea terdengar semakin jauh.

Mira menemukan lambang pada menara penjaga dan menyadari kota itu dibangun di atas bekas kuil keluarga Arka. Mereka harus mencapai ruang arsip sebelum fajar, saat kabut berubah menjadi dinding yang tak bisa ditembus.
''',
      ),
      NovelChapter(
        title: 'Arsip Keluarga',
        content: '''
Ruang arsip menyimpan catatan tentang kekuatan bayangan yang diwariskan melalui keluarga penjaga gerbang. Arka membaca bahwa kekuatan itu tidak diciptakan untuk menaklukkan, tetapi untuk menahan sesuatu yang berada di balik celah dunia.

Catatan terakhir ditulis oleh ibunya. Ia meminta Rhea membawa liontin ke tempat aman dan memperingatkan Arka agar tidak membuka gerbang demi mencari keluarganya.
''',
      ),
      NovelChapter(
        title: 'Suara dari Liontin',
        content: '''
Liontin Jati menyala saat disentuhkan pada catatan ibunya. Sebuah pesan singkat muncul dalam cahaya: Rhea masih hidup, tetapi gerbang utara mulai retak. Jati mengaku ibunya menitipkan liontin itu kepadanya sebelum menghilang.

Arka berjanji akan membawanya ke tempat aman, tetapi Jati menolak ditinggalkan. Ia ingin membantu menemukan Rhea, bukan hanya menunggu orang lain menentukan nasibnya.
''',
      ),
      NovelChapter(
        title: 'Pengepungan Kota',
        content: '''
Pasukan Kekaisaran mengepung kota setelah mengetahui arsip mereka dibuka. Penduduk terjebak di antara gerbang yang terkunci dan barisan prajurit. Arka bisa melarikan diri, tetapi memilih membantu Mira membuka jalur evakuasi.

Bayangan membentuk jembatan di atas kanal, sementara Jati memandu warga mengikuti cahaya liontin. Mereka berhasil membawa banyak orang keluar sebelum pasukan memasuki alun-alun.
''',
      ),
      NovelChapter(
        title: 'Pilihan Sang Pemburu',
        content: '''
Pemburu bertopeng muncul kembali dan menawarkan pertukaran: Jati ditukar dengan lokasi Rhea. Arka menolak, tetapi pemburu itu membuka topengnya. Ia adalah Kael, sepupu Arka yang selama ini dipercaya hilang dalam perang.

Kael mengaku melayani kaisar karena percaya gerbang dapat mengembalikan keluarganya. Ia membiarkan mereka pergi, namun meminta Arka datang ke utara sebelum bulan purnama.
''',
      ),
      NovelChapter(
        title: 'Menuju Gerbang Utara',
        content: '''
Mira membawa kelompok itu melewati jalur pegunungan menuju gerbang. Sepanjang perjalanan, bayangan Arka menjadi semakin sulit dikendalikan. Ia mulai memahami bahwa kekuatannya merespons rasa takut, bukan hanya kemarahan.

Jati menjaga liontin tetap dekat dengan Arka. Ketika mereka mencapai tebing terakhir, puncak gerbang tampak memancarkan cahaya merah dari balik awan.
''',
      ),
      NovelChapter(
        title: 'Penjaga yang Tersisa',
        content: '''
Di kaki gerbang, mereka bertemu para penjaga yang hidup terasing. Pemimpin mereka adalah Rhea, yang mengenali Arka meski rambutnya kini memutih di sebagian sisi. Ia menjelaskan bahwa gerbang hanya bisa ditutup dari dua sisi.

Rhea menolak membiarkan adiknya mengambil tempatnya. Arka mengatakan ia tidak datang untuk menggantikan siapa pun, melainkan mencari cara agar tak ada lagi yang harus tinggal sendirian menjaga segel.
''',
      ),
      NovelChapter(
        title: 'Rahasia Kael',
        content: '''
Kael datang membawa pasukan, tetapi diam-diam menyerahkan peta ruang inti kepada Jati. Ia mengungkap bahwa kaisar memalsukan janji untuk mengembalikan keluarga mereka. Gerbang hanya akan menelan apa pun yang mendekat.

Kael masih takut kehilangan kesempatan terakhir, namun Jati menunjukkan pesan ibunya yang tersimpan di liontin: jangan korbankan yang hidup demi bayangan masa lalu.
''',
      ),
      NovelChapter(
        title: 'Pertempuran di Celah',
        content: '''
Pasukan menyerbu saat retakan gerbang melebar. Mira memimpin para penjaga membawa warga ke tempat aman, sementara Arka dan Rhea menuju ruang inti. Kael berbalik melawan prajurit yang mencoba memaksa gerbang terbuka.

Makhluk dari balik celah belum terlihat jelas, tetapi suaranya mengguncang batu. Arka membentuk dinding bayangan untuk menahan retakan, sementara Rhea mencari susunan segel pada lantai.
''',
      ),
      NovelChapter(
        title: 'Dua Sisi Bayangan',
        content: '''
Rhea menemukan bahwa gerbang tidak meminta satu penjaga berkorban. Segel membutuhkan dua orang yang memilih bekerja bersama tanpa saling menguasai. Arka dan Rhea menautkan bayangan mereka, membentuk lingkaran di sekitar inti.

Kekuatan itu hampir membuat keduanya kehilangan kendali. Jati menempatkan liontin di celah terakhir, dan cahaya dari dalamnya menstabilkan segel.
''',
      ),
      NovelChapter(
        title: 'Keputusan Kael',
        content: '''
Kaisar tiba di ruang inti dan memerintahkan Kael membuka gerbang sepenuhnya. Kael akhirnya menolak. Ia menyerahkan bukti perintah rahasia kepada Mira dan membantu menahan para prajurit agar Arka dapat menyelesaikan segel.

Kaisar melarikan diri ketika retakan tertutup. Kael terluka, tetapi selamat. Ia meminta maaf kepada Rhea tanpa berharap langsung dimaafkan.
''',
      ),
      NovelChapter(
        title: 'Fajar Tanpa Rantai',
        content: '''
Gerbang kembali sunyi ketika matahari terbit. Para penjaga tidak lagi diwajibkan tinggal di satu sisi; segel dapat dirawat bersama oleh mereka yang bersedia. Mira membawa kesaksian ke kota-kota agar kekuasaan kaisar tidak lagi berdiri di atas ketakutan.

Arka menyerahkan liontin kepada Jati, yang memilih membawanya pulang untuk mencari keluarganya. Rhea berjalan di samping adiknya, bukan di depannya.
''',
      ),
      NovelChapter(
        title: 'Bayangan yang Memilih',
        content: '''
Beberapa bulan kemudian, Arka kembali ke kota yang pernah ia tinggalkan. Ia membantu membangun tempat perlindungan bagi warga yang kehilangan rumah, sementara Mira mengumpulkan para penjaga baru dari berbagai wilayah.

Bayangannya masih bergerak sendiri sesekali, tetapi kini ia tidak takut pada suara itu. Ia memilih menggunakannya untuk menjaga jalan pulang bagi orang lain, bukan menjadi penguasa atas mereka.
''',
      ),
    ],
    'Sang Permaisuri Tirani': [
      NovelChapter(
        title: 'Perjamuan Beracun',
        illustration:
            'assets/story_illustrations/permaisuri_bab_02_perjamuan.png',
        content: '''
Elena menerima undangan makan malam yang hanya mencantumkan namanya dan sang kaisar. Di aula perjamuan, ia melihat seorang pelayan gemetar ketika menuangkan anggur. Aroma pahit yang samar mengingatkannya pada racun yang pernah dipakai di rumah keluarganya.

Tanpa menarik perhatian, Elena menukar cawan mereka saat para pejabat mengangkat gelas. Kaisar tidak meminum anggur itu. Sebaliknya, ia memperhatikan pelayan tersebut dan meminta semua orang tetap duduk sampai pemeriksaan selesai.

Pelayan itu ternyata dipaksa oleh seseorang yang mengancam keluarganya. Sebelum dibawa pergi, ia menyebut nama Lady Meira, penasihat istana yang paling sering mengkritik Elena. Permaisuri tidak langsung menuduhnya. Ia meminta bukti, karena satu tuduhan tanpa bukti bisa menjadi senjata bagi musuh.
''',
      ),
      NovelChapter(
        title: 'Surat dengan Segel Kaisar',
        illustration:
            'assets/story_illustrations/permaisuri_bab_03_surat_segel.png',
        content: '''
Elena menemui Lady Meira di ruang arsip dan menunjukkan catatan pengiriman anggur. Meira membantah terlibat, lalu memperlihatkan surat yang memerintahkannya mengubah daftar pelayan. Surat itu membawa segel kaisar, tetapi tanda tangannya terasa janggal.

Elena membawa surat tersebut kepada kaisar. Ia mengakui tidak pernah menulisnya dan mengusulkan kerja sama: Elena menyelidiki siapa yang memalsukan perintah, sementara ia menjaga agar istana tidak geger oleh rumor.

Mereka menemukan bahwa tinta pada surat berasal dari kantor sekretaris kerajaan. Namun, lemari catatan di sana sudah dikosongkan malam sebelumnya. Di antara laci yang terbuka, Elena menemukan selembar daftar nama. Namanya berada paling atas, dengan catatan kecil: "singkirkan sebelum sidang musim semi."
''',
      ),
      NovelChapter(
        title: 'Daftar Nama',
        content: '''
Elena membawa daftar nama dari ruang sekretaris ke kediamannya sebelum siapa pun menyadari dokumen itu hilang. Nama-nama di sana termasuk pejabat yang mendukung penyelidikan dan beberapa pelayan yang pernah bekerja untuk keluarganya.

Ia meminta Lady Meira memeriksa catatan tanpa melibatkan pengawal istana. Di balik daftar itu, mereka menemukan lambang kecil milik Dewan Mahkota, tanda bahwa pemalsuan segel melibatkan orang yang lebih tinggi dari sekretaris.
''',
      ),
      NovelChapter(
        title: 'Saksi yang Menghilang',
        content: '''
Pelayan yang membantu Elena mengungkap perjamuan beracun tidak muncul saat dipanggil. Kamar kecilnya sudah kosong, tetapi jendela menunjukkan bekas tali yang baru dilepas. Elena menyadari seseorang berusaha membungkam saksi.

Ia menunda menghadiri rapat dewan dan mencari pelayan itu di dapur lama. Di sana, sebuah catatan tersembunyi meminta Elena datang sendiri ke kapel timur sebelum malam.
''',
      ),
      NovelChapter(
        title: 'Kapel Timur',
        content: '''
Elena menemukan pelayan tersebut di kapel, ditemani seorang penjaga yang mengaku menerima perintah dari Dewan Mahkota. Pelayan itu mengatakan ia melihat sekretaris menyerahkan segel kepada seseorang berjubah putih.

Sebelum Elena mendapat nama, langkah kaki terdengar di lorong. Mereka keluar melalui pintu samping dan membawa saksi ke tempat aman. Elena memutuskan bahwa penyelidikan harus dibuka di hadapan kaisar, bukan dilakukan diam-diam lagi.
''',
      ),
      NovelChapter(
        title: 'Sidang Dewan',
        content: '''
Elena meminta sidang khusus dan menghadirkan bukti pemalsuan surat. Para bangsawan menuduhnya mengancam kestabilan istana, tetapi kaisar memberinya waktu untuk membuktikan siapa yang menyalahgunakan segel.

Lady Meira mengungkap bahwa beberapa anggota dewan mengubah perintah pajak dan mengirim hasilnya kepada keluarga bangsawan. Intrik racun hanyalah cara untuk mengalihkan perhatian dari pencurian yang lebih besar.
''',
      ),
      NovelChapter(
        title: 'Perjanjian yang Retak',
        content: '''
Kaisar mengakui ia sudah lama menerima laporan tentang penyalahgunaan pajak, tetapi menunda tindakan agar dukungan politiknya tidak runtuh. Elena menegurnya karena keputusan itu membuat rakyat menanggung akibatnya.

Mereka membuat kesepakatan terbuka: bukti akan diumumkan, dan setiap pejabat berhak membela diri. Elena menolak menjadi alat untuk membersihkan nama kaisar; ia akan menyelidiki semua pihak, termasuk dirinya sendiri.
''',
      ),
      NovelChapter(
        title: 'Pesta Topeng',
        content: '''
Dewan mengadakan pesta topeng untuk menyambut utusan kerajaan tetangga. Elena hadir dengan pakaian sederhana dan bergerak di antara para tamu, mendengarkan percakapan tentang pengiriman uang dan daftar pelayan.

Ia menemukan seorang pejabat membawa segel cadangan. Sebelum dapat mengejarnya, musik berhenti dan semua topeng menoleh kepadanya. Seseorang telah menyebarkan kabar bahwa Elena berencana menggulingkan kaisar.
''',
      ),
      NovelChapter(
        title: 'Tuduhan terhadap Permaisuri',
        content: '''
Surat palsu ditemukan di kamar Elena, berisi rencana untuk mengambil alih takhta. Ia tidak menyangkal bahwa ia mengumpulkan bukti, tetapi menunjukkan perbedaan tinta dan segel pada dokumen itu.

Kaisar menawarkan perlindungan pribadi, namun Elena meminta sidang terbuka. Ia tahu tuduhan itu dibuat agar dirinya tampak bersembunyi di balik kuasa suaminya.
''',
      ),
      NovelChapter(
        title: 'Kesaksian Meira',
        content: '''
Lady Meira bersaksi bahwa ia melihat sekretaris memasuki kamar Elena pada malam surat palsu dibuat. Kesaksiannya membuat para bangsawan mempertanyakan isi laporan resmi. Meira juga mengakui pernah menahan informasi karena takut kehilangan kedudukannya.

Elena tidak menutup-nutupi kesalahan Meira, tetapi meminta sidang menilai bukti, bukan hubungan pribadi mereka. Persahabatan mereka berubah menjadi kerja sama yang lebih jujur.
''',
      ),
      NovelChapter(
        title: 'Ruang Segel',
        content: '''
Elena dan kaisar memeriksa ruang penyimpanan segel kerajaan. Mereka menemukan catatan peminjaman yang ditulis ulang dan sebuah cetakan lilin tersembunyi di bawah meja. Jejaknya mengarah pada kepala pengawal istana.

Kepala pengawal mengaku meminjamkan segel atas perintah seorang anggota dewan. Ia bersedia menyebut nama itu jika keluarganya dijamin aman dari pembalasan.
''',
      ),
      NovelChapter(
        title: 'Harga Sebuah Kesetiaan',
        content: '''
Nama yang disebut kepala pengawal adalah Pangeran Varian, sepupu kaisar yang memimpin Dewan Mahkota. Varian menuduh pengawal itu berbohong dan mengancam akan menghukum seluruh keluarganya.

Elena meminta pengawal dan keluarganya dipindahkan ke tempat aman sebelum sidang berikutnya. Ia tahu perlindungan itu dapat dianggap sebagai campur tangan, tetapi menolak membiarkan saksi dibayar dengan keselamatan orang yang mereka cintai.
''',
      ),
      NovelChapter(
        title: 'Surat dari Provinsi',
        content: '''
Utusan dari provinsi membawa laporan bahwa pajak tambahan membuat beberapa desa kehilangan persediaan musim dingin. Elena melihat cap pejabat yang sama pada surat-surat pengiriman dan menyadari dampak intrik istana telah menjangkau jauh dari tembok kerajaan.

Ia mengirim pemeriksa independen dan meminta laporan disampaikan langsung kepada dewan. Kaisar setuju, meski hal itu berarti mengakui kelalaiannya sendiri di hadapan rakyat.
''',
      ),
      NovelChapter(
        title: 'Varian Membalas',
        content: '''
Varian membalas dengan membekukan anggaran rumah tangga permaisuri dan memerintahkan para pelayan dipindahkan. Elena tetap menghadiri rapat tanpa pengiring, membawa salinan laporan provinsi yang tidak dapat dibantah.

Di luar balairung, rakyat berkumpul menuntut penjelasan tentang pajak. Elena menyadari tekanan publik dapat membuat dewan panik, tetapi juga membuka kesempatan bagi suara yang selama ini diabaikan.
''',
      ),
      NovelChapter(
        title: 'Balairung Terbuka',
        content: '''
Elena mengusulkan sidang terbuka agar utusan desa dapat menyampaikan kesaksian. Varian menolak karena menganggap urusan negara bukan tontonan rakyat. Kaisar akhirnya mendukung usul itu dan mengundang para saksi ke balairung.

Para bangsawan duduk tanpa tirai pemisah. Seorang petani menjelaskan bagaimana pungutan tambahan merampas benih mereka. Untuk pertama kalinya, keputusan istana harus dijawab langsung kepada orang yang menanggung akibatnya.
''',
      ),
      NovelChapter(
        title: 'Rahasia Sang Kaisar',
        content: '''
Kaisar mengakui ia pernah menandatangani perintah pajak tanpa membaca lampiran yang diubah. Ia menerima tanggung jawab atas kelalaiannya dan menyerahkan catatan pribadi untuk diperiksa.

Elena menghargai pengakuan itu, tetapi menegaskan bahwa kata-kata saja tidak cukup. Mereka menyusun pengembalian pajak dan pembatasan wewenang Dewan Mahkota, sementara penyelidikan terhadap Varian terus berjalan.
''',
      ),
      NovelChapter(
        title: 'Perebutan Segel',
        content: '''
Varian mencoba mengambil segel kerajaan dari ruang arsip sebelum sidang akhir. Kepala pengawal yang kini dilindungi menghalangi jalannya dan meminta bantuan. Elena tiba bersama Meira, membawa daftar peminjaman asli.

Varian tidak ditangkap dalam perkelahian; ia memilih menyerah setelah menyadari para pejabat lain menolak mendukungnya. Ia tetap menyangkal sebagian tuduhan, tetapi segel dan catatan memberi penyidik bukti yang cukup.
''',
      ),
      NovelChapter(
        title: 'Keputusan di Hadapan Rakyat',
        content: '''
Sidang akhir memutuskan Varian dan para pejabat yang terlibat harus diadili. Kaisar mengumumkan pengembalian pungutan dan pembentukan dewan pemeriksa yang mencakup wakil provinsi.

Elena menolak gelar baru yang akan memberinya kuasa tanpa pengawasan. Ia memilih mengubah aturan agar keputusan kerajaan dapat diperiksa, termasuk keputusan yang dibuat olehnya.
''',
      ),
      NovelChapter(
        title: 'Permaisuri yang Memilih',
        content: '''
Beberapa musim kemudian, istana tidak lagi menjadi tempat yang sunyi dan tertutup. Meira memimpin arsip terbuka, sementara para utusan desa datang membawa laporan dan usulan langsung.

Elena tetap berdiri di sisi kaisar, tetapi bukan sebagai bayangannya. Ia membangun kewenangannya lewat keputusan yang dapat dipertanggungjawabkan. Takhta itu masih penuh bahaya, namun kini lebih banyak orang dapat melihat siapa yang menggerakkan kekuasaan.
''',
      ),
    ],
    'Hujan di Salemba': [
      NovelChapter(
        title: 'Pengumuman Beasiswa',
        illustration:
            'assets/story_illustrations/hujan_bab_02_papan_beasiswa.png',
        content: '''
Rian hampir mengabaikan pengumuman beasiswa penelitian di papan fakultas. Tenggatnya tinggal tiga hari, sementara bab terakhir tugas akhirnya belum selesai. Sinta membaca syaratnya dan langsung menyusun daftar hal yang harus mereka periksa.

Mereka menghabiskan sore di perpustakaan, membandingkan data dan memperbaiki kesimpulan. Di sela pekerjaan, Sinta bercerita bahwa ia mendapat tawaran pertukaran mahasiswa ke Makassar. Rian tersenyum dan mengucapkan selamat, meski tiba-tiba koridor terasa lebih sepi.

"Aku belum memutuskan," kata Sinta. "Aku ingin tahu apakah kamu akan menyelesaikan tugasmu tanpa harus kuingatkan." Rian tertawa kecil. Untuk pertama kalinya sejak lama, tugas akhir itu terasa seperti sesuatu yang bisa ia tuntaskan.
''',
      ),
      NovelChapter(
        title: 'Janji di Koridor',
        illustration:
            'assets/story_illustrations/hujan_bab_03_janji_koridor.png',
        content: '''
Pada hari presentasi, hujan kembali turun di Salemba. Rian berdiri di depan dosen penguji dengan tangan dingin, tetapi seluruh data dan jawabannya sudah ia siapkan. Sinta menunggu di luar ruangan sambil membawa dua cangkir kopi.

Presentasi berjalan lebih baik dari yang ia takutkan. Rian mendapat kesempatan mengirim penelitiannya untuk seleksi beasiswa. Setelah keluar, ia berterima kasih kepada Sinta karena telah menemaninya, bukan karena tugasnya selesai, melainkan karena ia tidak lagi merasa harus menghadapi semuanya sendirian.

Sinta mengatakan ia menerima pertukaran mahasiswa itu dan akan kembali semester depan. Mereka berjanji tetap bertukar kabar, tanpa membuat janji yang tidak bisa ditepati. Hujan reda ketika mereka berjalan menuju gerbang kampus, dan Rian tahu persahabatan mereka baru saja memasuki babak baru.
''',
      ),
      NovelChapter(
        title: 'Kabar dari Makassar',
        content: '''
Sinta mulai mengurus dokumen pertukaran mahasiswa, sementara Rian menyelesaikan revisi tugas akhir. Mereka membuat daftar hal yang ingin dilakukan sebelum semester berakhir, tetapi beberapa rencana batal karena jadwal mereka semakin padat.

Rian belajar tidak menganggap setiap perpisahan sebagai akhir. Ia mengirimkan hasil revisinya kepada Sinta, lalu meminta pendapatnya karena ia memang menghargai cara Sinta membaca data.
''',
      ),
      NovelChapter(
        title: 'Ruang Baca yang Sepi',
        content: '''
Tanpa Sinta di meja biasanya, Rian merasa perpustakaan lebih luas dan lebih sunyi. Ia hampir mengirim pesan untuk mengeluh, tetapi memilih menyelesaikan satu bagian tugas sebelum membuka ponsel.

Di sela buku referensi, ia menemukan catatan kecil Sinta berisi daftar sumber yang mungkin berguna. Rian tersenyum dan melanjutkan pekerjaannya sendiri, sadar dukungan tidak selalu berarti seseorang harus duduk di sampingnya.
''',
      ),
      NovelChapter(
        title: 'Presentasi Kedua',
        content: '''
Dosen pembimbing meminta Rian mempresentasikan ulang temuannya di depan kelompok riset. Kali ini ia berbicara lebih tenang dan mampu menjelaskan kelemahan penelitiannya tanpa merasa gagal.

Seorang mahasiswa lain mengajukan pertanyaan tajam, dan Rian mencatatnya sebagai masukan. Setelah sesi selesai, ia mengirim kabar kepada Sinta. Balasan singkatnya membuat Rian lega, meski ia tahu keberhasilannya adalah hasil usahanya sendiri.
''',
      ),
      NovelChapter(
        title: 'Hari Terakhir Semester',
        content: '''
Kampus dipenuhi mahasiswa yang mengemasi buku dan mengucapkan selamat tinggal. Rian membantu Sinta membawa kardus kecil ke halte, sementara hujan tipis membasahi halaman Salemba.

Mereka tidak membuat janji berlebihan. Sinta berkata ia akan mengirim cerita tentang kota barunya, dan Rian berjanji menyelesaikan penelitian tanpa menunggu pujian siapa pun.
''',
      ),
      NovelChapter(
        title: 'Kota yang Berbeda',
        content: '''
Pesan pertama Sinta dari Makassar berisi foto langit sore dan cerita tentang kampus barunya. Rian membalas dengan foto koridor Salemba yang sedang direnovasi. Jarak membuat percakapan mereka berubah, tetapi tidak menghapus keakraban.

Rian mulai membantu dosen mengolah data penelitian. Ia belajar menyusun jadwal yang masuk akal dan berhenti mengerjakan semuanya semalam sebelum tenggat.
''',
      ),
      NovelChapter(
        title: 'Batas Waktu',
        content: '''
Beberapa berkas penelitian Rian tertunda karena ia menerima terlalu banyak pekerjaan tambahan. Ia malu mengakui kesulitan itu kepada pembimbing, tetapi akhirnya meminta tenggat yang realistis dan menjelaskan alasannya.

Pembimbingnya tidak marah; ia membantu Rian memprioritaskan bagian yang penting. Rian mengerti bahwa menjadi dewasa bukan berarti selalu sanggup sendiri, melainkan berani meminta bantuan sebelum semuanya runtuh.
''',
      ),
      NovelChapter(
        title: 'Panggilan Malam',
        content: '''
Sinta menelepon larut malam setelah mengalami minggu yang melelahkan. Ia merasa asing di kota baru dan takut pilihannya mengecewakan keluarga. Rian mendengarkan tanpa buru-buru menawarkan solusi.

Mereka bertukar cerita sampai hujan di Salemba reda. Sinta kemudian berkata bahwa ia mulai menemukan teman-teman baru. Rian senang mendengarnya, meski sadar hubungan mereka sedang berubah menjadi sesuatu yang belum punya nama.
''',
      ),
      NovelChapter(
        title: 'Kesempatan Penelitian',
        content: '''
Dosen pembimbing menawarkan Rian kesempatan menjadi asisten penelitian setelah membaca revisinya. Tawaran itu menarik, tetapi ia khawatir akan menunda kelulusan. Ia meminta waktu untuk menilai beban kerja dan tujuan yang ingin dicapai.

Rian membuat daftar pilihan bersama teman sekelompok, bukan meminta Sinta memutuskan untuknya. Ia akhirnya menerima pekerjaan itu dengan batas jam yang jelas.
''',
      ),
      NovelChapter(
        title: 'Surat yang Tak Terkirim',
        content: '''
Saat membersihkan tas lama, Rian menemukan catatan yang pernah ia tulis untuk Sinta tetapi tidak pernah diberikan. Isinya penuh pujian dan rasa takut kehilangan persahabatan mereka.

Ia tidak mengirimkannya begitu saja. Rian menyadari perasaannya perlu disampaikan dengan jujur, bukan dijadikan beban bagi Sinta yang sedang jauh dan sibuk.
''',
      ),
      NovelChapter(
        title: 'Kepulangan Sementara',
        content: '''
Sinta pulang untuk libur singkat dan mereka bertemu lagi di koridor kampus. Banyak hal terasa sama, tetapi cerita mereka kini dipenuhi pengalaman yang tidak mereka alami bersama.

Rian mengajak Sinta berjalan ke kedai kopi lama. Mereka berbicara tentang rasa canggung dan perubahan, lalu tertawa saat menyadari mereka masih bisa saling mengganggu seperti dulu.
''',
      ),
      NovelChapter(
        title: 'Percakapan Tanpa Hujan',
        content: '''
Di sebuah sore cerah, Rian akhirnya mengatakan bahwa ia menyukai Sinta lebih dari sekadar teman. Ia menegaskan tidak meminta jawaban cepat dan tidak ingin menghalangi rencana pertukarannya.

Sinta berterima kasih atas kejujurannya. Ia mengaku juga menyimpan perasaan, tetapi belum tahu bagaimana menjalani hubungan dari jarak jauh. Mereka sepakat tidak perlu memberi nama pada semuanya hari itu.
''',
      ),
      NovelChapter(
        title: 'Pilihan Sinta',
        content: '''
Sinta mendapat kesempatan memperpanjang pertukarannya satu semester. Ia bimbang karena keluarganya berharap ia pulang, sementara dirinya ingin menyelesaikan proyek yang baru dimulai.

Rian tidak memintanya memilih demi hubungan mereka. Mereka membicarakan kekhawatiran masing-masing dan mencari cara menjaga komunikasi tanpa menjadikan pesan harian sebagai kewajiban.
''',
      ),
      NovelChapter(
        title: 'Sidang Akhir',
        content: '''
Rian menjalani sidang tugas akhir dengan catatan penelitian yang rapi dan jawaban yang jujur. Ia tidak mengetahui semua hal, tetapi mampu menjelaskan apa yang belum berhasil ia buktikan.

Para penguji meluluskan penelitiannya dengan revisi kecil. Sinta menyaksikan melalui panggilan video dari Makassar dan mengangkat secangkir kopi sebagai ucapan selamat.
''',
      ),
      NovelChapter(
        title: 'Jeda yang Jujur',
        content: '''
Beberapa minggu kemudian, komunikasi mereka menjadi jarang karena jadwal yang padat. Rian mulai khawatir, tetapi ia bertanya langsung daripada menebak-nebak dari pesan singkat.

Sinta mengatakan ia membutuhkan waktu untuk fokus pada proyeknya. Mereka sepakat mengambil jeda tanpa saling menyalahkan. Rian menggunakan waktu itu untuk mencari pekerjaan dan membangun rutinitas baru.
''',
      ),
      NovelChapter(
        title: 'Kembali ke Salemba',
        content: '''
Sinta kembali ke Salemba setelah proyeknya selesai. Ia menemukan Rian di koridor yang sama, kini sedang membantu mahasiswa baru menata proposal penelitian.

Mereka membicarakan jeda yang mereka ambil dan mengakui bahwa jarak sempat membuat mereka takut. Tidak ada janji besar, hanya keinginan mencoba lagi dengan lebih terbuka.
''',
      ),
      NovelChapter(
        title: 'Kopi untuk Dua Orang',
        content: '''
Rian dan Sinta kembali duduk di dekat jendela kampus. Kali ini mereka membicarakan rencana masing-masing dengan lebih jelas: Rian akan mulai bekerja, sementara Sinta ingin menyelesaikan proyek penelitian sebelum menentukan langkah berikutnya.

Mereka sepakat menjalani hubungan perlahan, bukan karena takut kesepian, tetapi karena ingin saling mengenal dalam kehidupan yang terus berubah.
''',
      ),
      NovelChapter(
        title: 'Langit Setelah Hujan',
        content: '''
Hujan turun ketika Rian dan Sinta berjalan keluar kampus, tetapi mereka tidak lagi berlindung di koridor yang sama. Mereka berbagi payung kecil dan tertawa saat sepatu mereka terkena genangan.

Salemba tetap sibuk, tugas dan masalah tidak menghilang. Namun mereka belajar bahwa kedewasaan bukan akhir dari kebingungan; itu adalah keberanian melangkah sambil tetap saling memberi ruang.
''',
      ),
    ],
    'Kutukan Malam Jumat': [
      NovelChapter(
        title: 'Enam Kursi Kosong',
        illustration:
            'assets/story_illustrations/kutukan_bab_02_enam_kursi.png',
        content: '''
Dimas menarik Sarah menjauh dari pintu dan memanggil Naya serta Wira. Mereka berlima mundur ke ruang tengah. Pintu rumah tertutup sendiri, sementara tawa anak kecil terdengar dari lantai atas.

Bagas menyalakan senter dan menemukan ruang makan dengan enam kursi. Debu menutupi semuanya kecuali satu kursi yang tampak baru saja digunakan. Di atas meja ada kamera lama. Saat Wira memutarnya, rekaman memperlihatkan lima orang memasuki rumah—tetapi ada bayangan keenam yang berjalan di antara mereka.

Mereka ingin keluar lewat pintu depan, namun lorong yang tadi mereka lewati kini berujung pada ruang makan yang sama. Naya menemukan tulisan di bawah meja: "Jangan jawab jika ada yang memanggil namamu." Tepat setelah ia membacanya, suara dari lantai atas memanggil, "Naya."
''',
      ),
      NovelChapter(
        title: 'Rekaman Terakhir',
        illustration:
            'assets/story_illustrations/kutukan_bab_03_rekaman_lama.png',
        content: '''
Naya hampir menjawab, tetapi Sarah menutup mulutnya dan menggeleng. Mereka bergerak bersama menuju jendela samping. Di luar, lampu jalan terlihat dekat, namun setiap kali mereka melangkah, rumah itu terasa semakin panjang.

Bagas menemukan kaset kecil di dalam kamera. Rekamannya menunjukkan sekelompok mahasiswa lain bertahun-tahun lalu melakukan ritual yang sama. Salah satu dari mereka menghilang, dan lima orang sisanya bersumpah tidak akan kembali. Di akhir rekaman terdengar suara: "Kalian masih kurang satu."

Wira memecahkan jendela dengan kursi. Mereka berhasil keluar dan berlari sampai ke jalan besar. Saat menghitung teman-temannya, Dimas menyadari Naya tidak ada. Ponsel Sarah bergetar. Sebuah video baru muncul, memperlihatkan mereka berdiri di luar rumah—dengan enam bayangan yang jatuh ke arah berbeda.
''',
      ),
      NovelChapter(
        title: 'Enam Bayangan',
        content: '''
Sarah memutar video itu berkali-kali di kantor polisi. Bayangan keenam selalu muncul di antara mereka, meski tak seorang pun terlihat berdiri di sana. Petugas menganggapnya gangguan cahaya, tetapi Sarah mengenali suara Naya yang terdengar di akhir rekaman.

Dimas bersikeras kembali ke rumah tua. Wira menolak sampai mereka menemukan cara memutuskan hubungan dengan tempat itu. Di dalam kaset, terdengar alamat sebuah sekolah lama yang pernah terbakar.
''',
      ),
      NovelChapter(
        title: 'Sekolah yang Ditutup',
        content: '''
Kelima mahasiswa mengunjungi sekolah itu pada siang hari. Bangunannya telah ditutup bertahun-tahun, namun ruang arsipnya masih menyimpan buku kehadiran kelas. Mereka menemukan nama seorang murid yang hilang pada malam kebakaran.

Di halaman terakhir tertulis tanggal yang sama dengan malam rumah tua mulai dihantui. Saat Sarah menyentuh tinta yang pudar, ia mendengar ketukan tiga kali dari dalam lemari terkunci.
''',
      ),
      NovelChapter(
        title: 'Nama Keenam',
        content: '''
Lemari arsip berisi foto kelas dengan enam mahasiswa, bukan lima. Nama murid yang hilang adalah Naya—bukan teman mereka, melainkan seseorang yang memiliki nama sama. Dimas merasa petunjuk itu terlalu tepat untuk kebetulan.

Wira menemukan catatan penjaga sekolah yang menyebut rumah tua sebagai tempat para murid berkumpul setelah kebakaran. Mereka memutuskan mencari keluarga korban sebelum kembali ke sana.
''',
      ),
      NovelChapter(
        title: 'Keluarga Penjaga',
        content: '''
Seorang perempuan tua bernama Bu Ratih mengaku pernah mengurus sekolah tersebut. Ia menceritakan kebakaran yang menewaskan seorang murid, sementara teman-temannya berbohong tentang kejadian malam itu karena takut dituduh.

Bu Ratih memberi mereka kunci ruang bawah tanah rumah tua. Ia memperingatkan bahwa tempat itu hanya akan terbuka bagi orang yang menyebut nama korban tanpa mencoba menggantikannya.
''',
      ),
      NovelChapter(
        title: 'Kembali ke Rumah Tua',
        content: '''
Mereka kembali saat matahari belum terbenam. Kunci Bu Ratih membuka pintu belakang, dan suara langkah terdengar dari lantai atas. Kali ini mereka tidak berpencar; Sarah memimpin kelompok dengan kamera menyala.

Tangga menuju ruang bawah tanah tersembunyi di balik lemari. Di dindingnya tergores enam garis, lalu satu nama yang hampir terhapus.
''',
      ),
      NovelChapter(
        title: 'Ruang Bawah Tanah',
        content: '''
Ruang bawah tanah dipenuhi barang-barang sekolah yang hangus pada satu sisi. Wira menemukan buku harian murid yang meninggal, sementara Dimas melihat bayangan bergerak di balik dinding meski tidak ada cahaya di sana.

Buku itu menceritakan bahwa teman-temannya berjanji menemuinya, tetapi tidak pernah datang. Suara Naya terdengar dari lorong, meminta mereka mengulang janji tersebut.
''',
      ),
      NovelChapter(
        title: 'Janji yang Dilanggar',
        content: '''
Sarah membaca halaman terakhir dengan suara pelan. Pada malam kebakaran, murid itu menunggu di rumah tua setelah teman-temannya berjanji akan membawanya keluar dari sekolah. Mereka pergi karena ketakutan dan tidak pernah kembali.

Pintu ruang bawah tanah tertutup sendiri. Dimas mengaku bahwa dalam rekaman lama, ia mendengar suara meminta seseorang tinggal sebagai pengganti. Mereka harus mencari cara menutup tempat itu tanpa mengorbankan siapa pun.
''',
      ),
      NovelChapter(
        title: 'Suara di Dalam Kamera',
        content: '''
Kamera Sarah merekam suara berbeda dari yang mereka dengar. Saat diputar ulang, suara itu menyebut nama penjaga sekolah yang dahulu mengunci pintu: Pak Seno. Bu Ratih mengenalnya sebagai orang yang masih tinggal di desa.

Mereka keluar sebelum malam semakin larut. Di layar kamera, bayangan keenam kini berdiri di belakang Wira, mengangkat tangan seolah menunjuk jalan pulang.
''',
      ),
      NovelChapter(
        title: 'Pak Seno',
        content: '''
Pak Seno awalnya menyangkal pernah mengunci pintu sekolah. Setelah Sarah menyebut nama murid yang meninggal, ia terdiam dan mengakui menutup gerbang karena mendapat perintah dari kepala sekolah.

Ia tidak tahu bahwa murid itu masih berada di dalam. Sejak malam itu, ia mendengar ketukan di jendela rumahnya. Ia menyimpan kunci ruang penjaga yang mungkin membuka pintu terakhir.
''',
      ),
      NovelChapter(
        title: 'Kunci Terakhir',
        content: '''
Kunci Pak Seno cocok dengan pintu kecil di belakang ruang bawah tanah. Di baliknya terdapat buku daftar murid asli dan sebuah lonceng sekolah yang hangus. Wira menyadari bunyi lonceng itulah yang selalu terdengar dalam rekaman.

Mereka membawa bukti itu ke Bu Ratih. Ia menjelaskan bahwa nama korban harus dibacakan di halaman sekolah, bukan di rumah tua, agar peristiwa itu diingat sebagai kejadian nyata dan bukan kutukan.
''',
      ),
      NovelChapter(
        title: 'Malam Pengakuan',
        content: '''
Pak Seno bersedia datang bersama mereka dan menyampaikan pengakuan di halaman sekolah. Ia meminta maaf kepada keluarga korban, mengakui bahwa ia memilih patuh daripada memeriksa keadaan murid-murid di dalam.

Angin membawa bau asap yang tidak ada sumbernya. Di jendela gedung, enam sosok berdiri diam. Sarah mengangkat kamera dan melihat satu bayangan mulai memudar.
''',
      ),
      NovelChapter(
        title: 'Panggilan Naya',
        content: '''
Suara Naya memanggil dari dalam gedung. Sarah ingin menjawab, tetapi Dimas mengingatkan pesan di bawah meja: jangan menjawab panggilan dari rumah tua. Mereka tetap menyebut nama korban dengan jelas dan menceritakan janji yang dilanggar.

Pintu sekolah terbuka. Dari dalam terdengar langkah kecil berjalan menjauh, bukan mendekat. Mereka mengikuti suara itu sampai aula yang dipenuhi kursi kosong.
''',
      ),
      NovelChapter(
        title: 'Aula yang Terbakar',
        content: '''
Aula tampak utuh, tetapi dindingnya dipenuhi bayangan api. Di tengah ruangan, sosok murid itu berdiri dengan seragam lama dan menatap mereka tanpa wajah yang jelas. Bu Ratih membacakan catatan kehadiran, satu nama demi satu.

Pak Seno mengulang pengakuannya. Bayangan itu berhenti bergerak ketika nama korban disebut lengkap, lalu menunjuk ke pintu keluar yang sebelumnya tidak ada.
''',
      ),
      NovelChapter(
        title: 'Lima Kesaksian',
        content: '''
Dimas, Sarah, Bagas, Wira, dan Naya satu per satu menceritakan apa yang mereka alami sejak ritual. Mereka tidak menyebut diri sebagai pahlawan; mereka mengakui rasa ingin tahu dan keputusan ceroboh yang membawa mereka ke rumah itu.

Kamera menangkap suara enam orang, meski hanya lima mahasiswa yang berdiri. Bu Ratih mengatakan saksi yang hilang akhirnya didengar.
''',
      ),
      NovelChapter(
        title: 'Pintu yang Terbuka',
        content: '''
Pintu aula membuka ke halaman sekolah. Mereka keluar bersama dan melihat cahaya fajar di atas pagar. Untuk pertama kalinya, bayangan mereka hanya berjumlah lima.

Pak Seno menyerahkan kunci kepada Bu Ratih dan berjanji bersaksi kepada keluarga korban. Rumah tua itu tidak runtuh, tetapi jendelanya kini gelap dan tidak lagi memantulkan sosok keenam.
''',
      ),
      NovelChapter(
        title: 'Rekaman Tanpa Suara',
        content: '''
Beberapa minggu kemudian, Sarah memeriksa kamera. Video dari malam terakhir masih ada, tetapi bagian suara hanya berisi hujan dan napas mereka. Tidak ada panggilan, tawa, atau langkah tambahan.

Dimas ingin menghapus semuanya. Sarah menyimpan satu salinan untuk keluarga korban dan menghapus sisanya. Mereka sepakat tidak menjadikan teror itu cerita untuk mencari perhatian.
''',
      ),
      NovelChapter(
        title: 'Malam Jumat Terakhir',
        content: '''
Pada malam Jumat berikutnya, mereka berlima berkumpul di rumah Bagas, bukan untuk ritual, tetapi untuk memastikan semua orang pulang dengan aman. Tidak ada lilin atau tantangan; hanya makanan hangat dan cerita tentang kehidupan setelah kejadian.

Saat tengah malam, terdengar satu ketukan dari luar. Mereka saling pandang, lalu membuka pintu bersama. Hanya angin yang menggerakkan ranting pohon. Untuk pertama kalinya, mereka memilih tidak membiarkan ketakutan menentukan apa yang mereka lihat.
''',
      ),
    ],
  };

  static const List<NovelChapter> _alkimiaChapters = [
    NovelChapter(
      title: 'Awal Mula',
      illustration:
          'assets/story_illustrations/alkimia_bab_01_laboratorium.jpg',
      content: '''
Di dalam laboratorium bawah tanah yang sunyi, hanya suara tetesan air yang terdengar. Chen Wei berdiri di depan meja batu, menatap cairan biru di dalam tabung reaksi. Selama berbulan-bulan ia mencoba menyempurnakan ramuan itu, berharap dapat menemukan rahasia yang tersembunyi dalam catatan alkimia keluarganya.

"Jika ramuan ini berhasil, aku akan mengubah takdir dunia," bisiknya. Ia menambahkan setetes terakhir. Tabung itu bergetar, lalu cahaya biru menyapu ruangan. Semua botol berdering bersamaan, seolah ada sesuatu yang baru saja terbangun.

Suara kuno bergema di kepalanya: "Kau telah membangunkan yang seharusnya tertidur." Pada telapak tangan Chen Wei muncul tanda berbentuk lingkaran. Jauh di utara, lonceng tua berbunyi tiga kali. Chen Wei belum tahu bahwa seseorang telah merasakan kebangkitannya.
''',
    ),
    NovelChapter(
      title: 'Pertemuan',
      illustration: 'assets/story_illustrations/alkimia_bab_02_pertemuan.jpg',
      content: '''
Pagi itu, Chen Wei menyusuri pasar sambil menyembunyikan telapak tangannya di balik lengan jubah. Tanda biru di kulitnya kadang berdenyut, terutama setiap kali ia melewati kios yang menjual benda-benda kuno. Ia berusaha terlihat biasa, tetapi pikirannya terus kembali pada suara dari laboratorium.

Di tikungan pasar, ia tidak sengaja menabrak seorang perempuan berjubah hitam. Sebuah bungkusan jatuh dari tangan perempuan itu. Saat Chen Wei membantu mengambilnya, perempuan itu melihat tanda di telapak tangannya dan segera menarik tangannya sendiri.

"Kau bukan sekadar alkemis," bisiknya. Namanya Lyra. Sebelum Chen Wei sempat bertanya, ia menunjuk dua orang berjubah merah yang mengamati mereka dari seberang jalan. "Kalau ingin tahu siapa yang memburumu, ikut denganku. Sekarang."
''',
    ),
    NovelChapter(
      title: 'Rahasia Terungkap',
      illustration:
          'assets/story_illustrations/alkimia_bab_03_rahasia_terungkap.jpg',
      content: '''
Lyra membawa Chen Wei ke sebuah penginapan kecil yang hampir kosong. Setelah memastikan tidak ada orang di dekat mereka, ia menjelaskan bahwa tanda di tangan Chen Wei adalah lambang Alkimia Jiwa—ilmu kuno yang dapat menghubungkan energi manusia dengan alam.

"Kekaisaran melarang ilmu itu karena mereka takut kehilangan kendali," kata Lyra. Ia pernah menjadi penjaga gerbang utara, tempat sebuah celah gelap mulai terbuka. Segel gerbang melemah setiap kali energi Alkimia Jiwa digunakan untuk tujuan serakah.

Chen Wei tidak langsung mempercayainya. Namun, Lyra menunjukkan pecahan segel yang berdenyut sama seperti tanda di tangannya. Jika celah itu terbuka, katanya, seluruh wilayah utara akan menjadi jalan bagi makhluk dari dunia lain. Chen Wei akhirnya setuju membantu—dengan syarat Lyra menjelaskan semuanya, bukan hanya bagian yang menguntungkan dirinya.
''',
    ),
    NovelChapter(
      title: 'Bahaya Mengintai',
      illustration: 'assets/story_illustrations/alkimia_bab_04_pelarian.jpg',
      content: '''
Malam itu, bunyi genting bergeser membangunkan Chen Wei. Dari celah jendela ia melihat bayangan melintasi atap. Seseorang berhenti tepat di atas kamarnya, lalu menurunkan tali tipis yang ujungnya memancarkan cahaya merah.

"Pemburu Kekaisaran," gumamnya. Chen Wei memasukkan catatan alkimia ke dalam tas dan mengoleskan ramuan pelindung pada lengannya. Ia tidak sempat membawa banyak barang. Saat pintu rumah didobrak, ia melompat keluar melalui jendela belakang.

Hujan menelan suara langkahnya, tetapi cahaya merah terus mengikuti dari belakang. Di ujung gang, Lyra menunggunya dengan kuda dan sebuah peta lusuh. Mereka meninggalkan kota menuju hutan terlarang, sementara pemburu itu menemukan tanda biru yang tertinggal di ambang jendela.
''',
    ),
    NovelChapter(
      title: 'Pelarian',
      illustration:
          'assets/story_illustrations/alkimia_bab_05_pelarian_hutan.jpg',
      content: '''
Chen Wei dan Lyra memasuki hutan terlarang ketika malam semakin pekat. Akar-akar besar menutup jalan, dan cahaya bulan hanya jatuh dalam garis-garis tipis di antara dedaunan. Lyra memperingatkannya agar tidak menggunakan ramuan sembarangan; hutan itu menyimpan energi yang dapat memperkuat maupun melukai pemakainya.

Teriakan pemburu terdengar dari belakang. Sebuah panah api melesat melewati bahu Chen Wei dan menghantam batang pohon. Ia berguling, lalu membuka buku kuno yang sejak tadi dibawanya. Simbol di halamannya menyala, tetapi ia tidak tahu cara membacanya.

Tanpa berpikir panjang, Chen Wei menempelkan telapak tangannya pada halaman. Cahaya biru membentuk perisai tipis yang menahan serangan berikutnya. Buku itu berbisik dalam bahasa yang tidak ia kenal, lalu menampilkan satu kalimat: "Lindungi kehidupan, bukan kekuasaan."
''',
    ),
    NovelChapter(
      title: 'Kekuatan Baru',
      illustration:
          'assets/story_illustrations/alkimia_bab_06_kekuatan_baru.jpg',
      content: '''
Perisai itu mulai retak. Chen Wei berusaha berdiri, tetapi tubuhnya kehabisan tenaga. Ketika pemburu mengangkat senjata untuk serangan terakhir, rasa takutnya berubah menjadi tekad: ia tidak akan membiarkan Lyra atau siapa pun menjadi korban karena dirinya.

Cahaya cyan menyala dari kedua tangannya. Tanah bergetar dan akar-akar pohon muncul, melilit senjata para pemburu tanpa melukai mereka. Serangan berhenti seketika. Hutan menjadi sunyi, seakan menunggu keputusan Chen Wei.

"Kekuatan macam apa ini?" tanyanya. Lyra keluar dari balik pepohonan. "Bukan kekuatan untuk menaklukkan. Itu adalah Alkimia Jiwa yang sebenarnya." Ia mengaku pernah melihat tanda itu pada penjaga gerbang terdahulu. Chen Wei mulai mengerti bahwa rahasia keluarganya jauh lebih tua daripada yang ia bayangkan.
''',
    ),
    NovelChapter(
      title: 'Pengkhianatan',
      illustration:
          'assets/story_illustrations/alkimia_bab_07_pengkhianatan.jpg',
      content: '''
Lyra membawa Chen Wei ke perkemahan rahasia para pemberontak yang tersembunyi di lembah. Mereka berharap mendapat tempat beristirahat dan informasi tentang gerbang utara. Namun, para penjaga langsung mengarahkan tombak saat melihat tanda biru di tangan Chen Wei.

Seorang pemimpin tua bernama Han melangkah maju. "Kau membawa Alkimia Jiwa ke sini? Kau sudah mengkhianati kami, Lyra!" tuduhnya. Lyra menjelaskan bahwa Chen Wei menyelamatkan mereka dari para pemburu, tetapi Han tidak mau mendengar.

Sebelum pertengkaran membesar, seorang penjaga menemukan lambang Kekaisaran di dekat jalur masuk—tanda bahwa seseorang telah mengirim lokasi mereka. Han memerintahkan semua orang bersiap pindah. Untuk pertama kalinya, ia meminta Chen Wei membantu menjaga warga dan anak-anak di perkemahan, meski belum mempercayainya.
''',
    ),
    NovelChapter(
      title: 'Pertempuran Pertama',
      illustration:
          'assets/story_illustrations/alkimia_bab_08_pertempuran.jpg',
      content: '''
Serangan datang sebelum fajar. Pasukan Kekaisaran menerobos sisi timur lembah, sementara api merah menyala di antara pepohonan. Para pemberontak berusaha membawa warga keluar melalui terowongan sempit. Han tetap di garis depan untuk menahan pasukan.

Chen Wei tidak menyerang membabi buta. Ia mengangkat buku kuno dan membentuk dinding akar untuk melindungi jalur evakuasi. Ketika seorang prajurit terjebak di bawah reruntuhan, ia bahkan menghentikan serangan sejenak untuk menolongnya. Keputusan itu membuat para pemberontak mulai melihatnya dengan cara berbeda.

Lyra menghadapi kapten pasukan yang membawa pecahan segel gerbang. Cahaya biru dan merah bertabrakan di atas hutan. Chen Wei menyadari bahwa musuh mereka bukan hanya ingin menangkapnya—mereka sedang mengumpulkan energi untuk membuka gerbang utara.
''',
    ),
    NovelChapter(
      title: 'Titik Balik',
      illustration:
          'assets/story_illustrations/alkimia_bab_09_titik_balik.jpg',
      content: '''
Pertempuran berakhir ketika kapten Kekaisaran menarik pasukannya, tetapi lembah tidak kembali seperti semula. Tenda-tenda rusak dan banyak pemberontak terluka. Han termasuk di antara mereka yang tidak berhasil diselamatkan. Sebelum mengembuskan napas terakhir, ia menyerahkan lencana pemimpin kepada Lyra dan meminta Chen Wei menjaga orang-orang yang tersisa.

Chen Wei duduk di dekat api kecil, menatap tangannya yang masih bersinar redup. Ia tidak merasa seperti pahlawan. Ia hanya tahu bahwa jika mereka terus bersembunyi, serangan berikutnya akan menelan lebih banyak korban.

"Aku tidak akan lari lagi," katanya. "Aku akan mencari tahu siapa yang membuka gerbang itu dan menghentikannya." Lyra mengangguk, tetapi wajahnya menyimpan kecemasan. Pecahan segel yang mereka rebut mulai berdenyut, menunjuk ke arah ibu kota Kekaisaran.
''',
    ),
    NovelChapter(
      title: 'Keputusan Akhir',
      illustration: 'assets/story_illustrations/alkimia_bab_10_keputusan.jpg',
      content: '''
Setelah beberapa hari menyusuri jalur pegunungan, Chen Wei dan Lyra tiba di puncak yang menghadap ibu kota. Menara-menara kota berkilau di bawah matahari senja, sementara di balik temboknya berdiri istana yang menguasai seluruh wilayah.

Pecahan segel di tangan Lyra memancarkan cahaya yang sama dengan tanda Chen Wei. Suara kuno kembali terdengar: gerbang utara dan takhta Kekaisaran terikat oleh satu sumber energi. Jika penguasa kota mengaktifkannya, celah itu akan terbuka sepenuhnya.

"Kau siap?" tanya Lyra. Chen Wei memandang kota itu, lalu menggenggam buku kunonya. "Kita masuk untuk mencari kebenaran, bukan membalas dendam." Mereka mulai menuruni gunung saat cahaya biru dan emas menyatu di telapak tangannya. Di dalam ibu kota, seseorang telah menunggu kedatangan mereka.
''',
    ),
    NovelChapter(
      title: 'Gerbang Ibu Kota',
      content: '''
Chen Wei dan Lyra memasuki ibu kota lewat gerbang barat bersama rombongan pedagang. Tanda biru di telapak Chen Wei meredup setiap kali mereka melewati menara penjaga, seolah kota itu menyerap kekuatannya.

Di penginapan, mereka bertemu Mei, penyalin arsip yang mengenali lambang pada pecahan segel. Mei mengatakan dokumen tentang gerbang disimpan di perpustakaan istana, tetapi halaman terakhirnya baru saja dipindahkan.
''',
    ),
    NovelChapter(
      title: 'Arsip yang Hilang',
      content: '''
Mei membantu mereka menyelinap ke ruang arsip pada malam hari. Rak yang seharusnya menyimpan catatan gerbang telah dikosongkan, tetapi debu menunjukkan sebuah buku tebal dipindahkan ke ruang kerja penasihat kekaisaran.

Chen Wei menemukan potongan halaman terselip di bawah meja. Di sana tertulis bahwa segel dapat diperkuat tanpa pengorbanan, asalkan tiga sumber energi diseimbangkan bersama.
''',
    ),
    NovelChapter(
      title: 'Kesaksian dari Penjara',
      content: '''
Mei menunjukkan jalan menuju penjara lama tempat seorang alkemis bernama Yun ditahan. Yun pernah bekerja bersama keluarga Chen Wei dan mengetahui asal-usul buku kuno itu. Ia mengatakan ramuan pertama Chen Wei membangunkan segel, bukan kekuatan yang jahat.

Sebelum Yun dapat menjelaskan lebih jauh, para penjaga menemukan mereka. Chen Wei memilih membuka sel untuk semua tahanan, meski itu membuat pelarian mereka jauh lebih sulit.
''',
    ),
    NovelChapter(
      title: 'Nama Keluarga',
      content: '''
Yun membawa mereka ke rumah tua di pinggir kota. Di sana ia mengungkap bahwa keluarga Chen Wei pernah menjadi penjaga keseimbangan gerbang. Catatan itu disembunyikan setelah kaisar terdahulu mencoba memakai energi gerbang untuk memperpanjang kekuasaannya.

Chen Wei marah karena keluarganya membiarkan rahasia itu diwariskan tanpa penjelasan. Yun mengakui ia berjanji menjaga buku tersebut, tetapi gagal melindunginya ketika istana mulai memburu para alkemis.
''',
    ),
    NovelChapter(
      title: 'Tiga Sumber Energi',
      content: '''
Halaman yang mereka selamatkan menjelaskan tiga sumber segel: akar kehidupan, cahaya bulan, dan kehendak manusia. Chen Wei memahami bahwa kekuatannya hanya satu bagian; gerbang tidak dapat ditutup dengan memaksakan kehendak seorang penjaga.

Lyra mengusulkan meminta bantuan warga dan pemberontak yang pernah mereka lindungi. Mei khawatir mereka tidak akan percaya kepada alkemis yang baru saja membebaskan tahanan istana.
''',
    ),
    NovelChapter(
      title: 'Kota yang Bersiap',
      content: '''
Kabar tentang gerbang yang retak menyebar setelah lonceng utara berbunyi dari kejauhan. Para pedagang menutup kios, sementara penjaga istana mengunci pintu kota. Chen Wei dan Lyra mengumpulkan warga di halaman kuil lama.

Mereka tidak menjanjikan kemenangan. Chen Wei menunjukkan tanda di tangannya dan menceritakan kesalahan yang pernah dibuat keluarganya. Beberapa orang pergi, tetapi banyak yang memilih membantu mengevakuasi penduduk dari distrik utara.
''',
    ),
    NovelChapter(
      title: 'Pengakuan Lyra',
      content: '''
Lyra akhirnya menceritakan bahwa ia dahulu menerima perintah untuk membawa Chen Wei kepada Kekaisaran. Ia menolak setelah melihat segel gerbang melemah, tetapi tidak pernah berani mengakui bahwa pertemuan mereka bukan kebenaran yang kebetulan.

Chen Wei merasa dikhianati, namun ia juga mengingat semua pilihan Lyra sejak mereka bertemu. Ia meminta waktu untuk memaafkan, bukan karena ingin menghukumnya, tetapi karena kepercayaan harus dibangun kembali dengan jujur.
''',
    ),
    NovelChapter(
      title: 'Serangan ke Menara',
      content: '''
Penasihat Luo mengirim pasukan ke menara segel untuk mengambil pecahan terakhir. Para pemberontak menahan gerbang kota, sementara Mei memandu warga ke tempat aman. Chen Wei dan Lyra memasuki menara melalui saluran air.

Di puncak, mereka menemukan pecahan segel telah dipasang pada mesin yang mengalirkan energi ke istana. Cahaya merah menyebar di dinding. Luo berdiri di dekat kendali, yakin ia dapat memerintah makhluk di balik gerbang.
''',
    ),
    NovelChapter(
      title: 'Kebenaran Sang Kaisar',
      content: '''
Kaisar tiba dan memerintahkan Luo menghentikan mesin. Ia mengakui pernah menyetujui penelitian itu karena takut kehilangan takhta, lalu membiarkan orang lain menanggung akibatnya. Luo menolak dan mengaktifkan segel sepenuhnya.

Chen Wei mengajak warga yang berkumpul di bawah menara menyebutkan apa yang ingin mereka lindungi, bukan siapa yang harus mereka taklukkan. Cahaya dari suara-suara itu menahan retakan cukup lama bagi Lyra untuk memutus aliran mesin.
''',
    ),
    NovelChapter(
      title: 'Segel yang Baru',
      content: '''
Mesin berhenti, tetapi gerbang belum tertutup. Chen Wei menggunakan Alkimia Jiwa untuk menyatukan akar yang tumbuh dari batu, cahaya dari pecahan segel, dan kekuatan warga yang berdiri bersamanya. Ia tidak memerintah energi itu; ia membiarkan setiap bagian menemukan keseimbangannya.

Retakan menghilang saat fajar. Luo ditahan untuk diadili, sementara kaisar menyerahkan wewenang kepada dewan yang diawasi rakyat. Chen Wei dan Lyra memilih tinggal untuk membantu membangun kembali menara, bukan sebagai penguasa, melainkan penjaga yang dapat dimintai pertanggungjawaban.
''',
    ),
  ];

  static List<NovelChapter> chaptersFor(Map<String, dynamic> novel) {
    final title = novel['title'];
    if (title == alkimiaTitle) return _alkimiaChapters;
    final chapterData = novel['chapterData'];
    if (chapterData is List<NovelChapter>) {
      return chapterData;
    }

    if (title is! String || novel['content'] is! String) {
      throw const FormatException('Novel chapter data is invalid.');
    }

    final additionalChapters = _additionalChapters[title];
    final firstChapterTitle = _firstChapterTitles[title];
    if (additionalChapters == null || firstChapterTitle == null) {
      throw StateError('No chapters are defined for "$title".');
    }

    return [
      NovelChapter(
        title: firstChapterTitle,
        content: novel['content'] as String,
        illustration: _firstChapterIllustrations[title],
      ),
      ...additionalChapters,
    ];
  }

  static Map<String, dynamic>? findByTitle(String title) {
    for (final novel in novels) {
      if (novel['title'] == title) return novel;
    }
    return null;
  }

  static Map<String, dynamic> byTitle(String title) => novels.firstWhere(
    (novel) => novel['title'] == title,
    orElse: () => throw StateError('Novel "$title" is not in the catalog.'),
  );
}
