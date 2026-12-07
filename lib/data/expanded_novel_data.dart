class NovelChapter {
  const NovelChapter({
    required this.title,
    required this.content,
    this.illustration,
  });

  final String title;
  final String content;
  final String? illustration;
}

class NovelStory {
  const NovelStory({
    required this.title,
    required this.author,
    required this.genre,
    required this.synopsis,
    required this.isVip,
    required this.chapters,
    this.assetSlugOverride,
    this.coverAssetSlugOverride,
  });

  final String title;
  final String author;
  final String genre;
  final String synopsis;
  final bool isVip;
  final List<NovelChapter> chapters;
  final String? assetSlugOverride;
  final String? coverAssetSlugOverride;

  String get assetSlug =>
      assetSlugOverride ??
      title
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
          .replaceAll(RegExp(r'^_+|_+$'), '');

  Map<String, dynamic> toNovelMap() => {
    'title': title,
    'author': author,
    'image': 'assets/novel_covers/${coverAssetSlugOverride ?? assetSlug}.png',
    'genre': genre,
    'rating': 'Baru',
    'votes': 'Cerita orisinal',
    'availableChapters': chapters.length,
    'isVip': isVip,
    'status': 'Tamat',
    'synopsis': synopsis,
    'content': chapters.first.content,
    'chapterData': [
      for (var index = 0; index < chapters.length; index++)
        NovelChapter(
          title: chapters[index].title,
          content: chapters[index].content,
          illustration:
              chapters[index].illustration ??
              'assets/story_illustrations/${assetSlug}_bab_${(index + 1).toString().padLeft(2, '0')}.png',
        ),
    ],
  };
}

const List<NovelStory> additionalNovelStories = [
  NovelStory(
    title: 'Peta Tanpa Nama',
    assetSlugOverride: 'kota_yang_mengingat_nama',
    coverAssetSlugOverride: 'peta_tanpa_nama',
    author: 'Nara Wisesa',
    genre: 'Fantasi • Misteri',
    synopsis: 'Juru tulis muda menemukan kota yang menghapus nama warganya dari ingatan. Untuk menghentikan kutukan, ia harus menulis kembali sejarah yang sengaja disembunyikan.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Peta Tanpa Nama',
        illustration:
            'assets/story_illustrations/kota_yang_mengingat_nama_bab_01.png',
        content: '''Laras menemukan peta tua di meja kerja ayahnya, dengan satu kota yang namanya sengaja dikikis. Saat ia menyebut nama itu, semua jam di rumah berhenti serentak.

Di balik peta terselip catatan ayahnya: jangan datang sendirian. Laras tetap berangkat, membawa pena warisan yang tintanya berkilau setiap kali mendekati rahasia.''',
      ),
      NovelChapter(
        title: 'Gerbang yang Berbisik',
        illustration:
            'assets/story_illustrations/kota_yang_mengingat_nama_bab_02.png',
        content: '''Kota itu berdiri di balik hutan, tersembunyi oleh kabut dan pagar batu. Penjaga gerbang menatap Laras lama-lama, lalu bertanya siapa namanya seolah jawaban itu berbahaya.

Ketika Laras menyebutnya, penjaga tersebut mengulang nama itu berkali-kali agar tidak lupa. Ia mengizinkan Laras masuk sebelum lonceng kota berbunyi.''',
      ),
      NovelChapter(
        title: 'Penduduk yang Lupa',
        illustration:
            'assets/story_illustrations/kota_yang_mengingat_nama_bab_03.png',
        content: '''Di pasar, orang-orang memperkenalkan diri dengan warna pakaian dan pekerjaan, bukan nama. Mereka takut kehilangan kata terakhir yang membuat mereka merasa sebagai diri sendiri.

Laras bertemu Jati, pembuat jam yang masih mengingat semua orang. Ia menyimpan buku kecil berisi nama-nama yang perlahan menghilang dari batu nisan.''',
      ),
      NovelChapter(
        title: 'Tinta dari Sumur',
        illustration:
            'assets/story_illustrations/kota_yang_mengingat_nama_bab_04.png',
        content: '''Jati membawa Laras ke sumur tua di alun-alun. Airnya hitam seperti tinta, dan setiap pantulannya menunjukkan wajah orang yang pernah dilupakan kota.

Pena Laras bergerak sendiri, menulis satu nama di permukaan air. Dari dasar sumur terdengar ketukan tiga kali, seperti seseorang meminta dibebaskan.''',
      ),
      NovelChapter(
        title: 'Rumah Arsip',
        illustration: 'assets/story_illustrations/peta_tanpa_nama_bab_05.jpg',
        content: '''Mereka menyelinap ke rumah arsip yang telah dikunci selama puluhan tahun. Rak-raknya kosong, tetapi debu menyimpan bekas ribuan buku yang pernah diambil.

Di ruang bawah tanah, Laras menemukan halaman ayahnya. Ia pernah tinggal di kota ini dan menulis nama seseorang yang tidak ingin disebut siapa pun.''',
      ),
      NovelChapter(
        title: 'Nama Sang Penjaga',
        illustration: 'assets/story_illustrations/peta_tanpa_nama_bab_06.jpg',
        content: '''Penjaga gerbang mengaku namanya Sura, lalu tersentak karena sudah puluhan tahun tidak mengucapkannya. Ia menjelaskan bahwa kota kehilangan nama setelah seorang wali mencoba menghapus perang dari sejarah.

Sura tidak tahu siapa yang mengajarinya menjaga gerbang. Laras menulis namanya pada secarik kertas, dan untuk sesaat penjaga itu menangis lega.''',
      ),
      NovelChapter(
        title: 'Kamar yang Dikunci',
        illustration: 'assets/story_illustrations/peta_tanpa_nama_bab_07.jpg',
        content: '''Jejak ayah membawa Laras ke rumah kecil di ujung jalan. Di sana, sebuah kamar dikunci dari luar, sementara suara seseorang memanggil nama Laras dari balik pintu.

Jati menahan tangannya agar tidak membuka. Suara itu milik ibunya, yang sudah meninggal sebelum Laras cukup besar untuk mengingat wajahnya.''',
      ),
      NovelChapter(
        title: 'Surat Ayah',
        illustration: 'assets/story_illustrations/peta_tanpa_nama_bab_08.jpg',
        content: '''Laras menemukan surat ayahnya di sela papan lantai. Ia menulis bahwa kutukan tidak mengambil nama, melainkan membuat warga setuju untuk melupakan kesalahan mereka sendiri.

Ayah Laras pernah membantu wali kota menghapus nama para korban kebakaran. Penanya menyimpan daftar asli yang dapat membuktikan semuanya.''',
      ),
      NovelChapter(
        title: 'Lonceng Ketujuh',
        content: '''Lonceng kota hanya berbunyi enam kali setiap senja. Malam itu, bunyi ketujuh mengguncang jendela dan membuat warga berhenti di tengah jalan.

Nama-nama mulai terlepas dari ingatan mereka. Jati lupa nama adiknya sendiri, sementara tinta pada pena Laras berubah merah dan menuntunnya ke menara lonceng.''',
      ),
      NovelChapter(
        title: 'Tangga Menara',
        content: '''Di dalam menara, Laras dan Jati menemukan daftar nama yang dicoret dengan tinta serupa. Setiap nama diikuti tanggal kebakaran besar yang tak tercatat di buku sejarah.

Penjaga Sura muncul dan mengakui ia membakar arsip demi melindungi wali kota. Ia meminta Laras membawa daftar itu ke alun-alun, meski kebenaran dapat menghancurkan kota.''',
      ),
      NovelChapter(
        title: 'Pengakuan Sura',
        content: '''Sura menceritakan bahwa ia kehilangan keluarganya dalam kebakaran. Wali kota menawarkan keselamatan dengan syarat para penyintas sepakat melupakan siapa yang bertanggung jawab.

Ia menerima karena takut kehilangan semua yang tersisa. Kini ia menyerahkan kunci menara kepada Laras dan memilih menghadapi warga dengan nama aslinya.''',
      ),
      NovelChapter(
        title: 'Wali Kota Tanpa Bayangan',
        content: '''Wali kota menyambut Laras di balai kota yang penuh cermin. Namun bayangannya tidak tampak di mana pun, seolah ia telah lama menghapus dirinya dari sejarah.

Ia menuduh Laras hendak memecah kedamaian. Laras menjawab bahwa damai yang dibangun dari nama korban hanyalah cara lain untuk mengubur mereka.''',
      ),
      NovelChapter(
        title: 'Buku yang Terbakar',
        content: '''Wali kota membakar buku catatan sebelum Laras dapat meraihnya. Api berwarna biru menjalar tanpa panas, tetapi setiap halaman yang lenyap membuat satu warga kehilangan ingatan.

Jati menyelamatkan sampul buku dan menyerahkannya kepada Laras. Di balik kulitnya terdapat tulisan kecil: nama para korban disimpan di bawah batu pertama alun-alun.''',
      ),
      NovelChapter(
        title: 'Batu Pertama',
        content: '''Mereka menggali alun-alun di tengah malam dan menemukan kotak berisi lencana para korban. Setiap lencana terukir nama serta pesan terakhir yang tak pernah sampai kepada keluarga.

Warga datang membawa lentera. Mereka mengenali benda-benda itu, meski belum mampu mengingat orang yang memilikinya.''',
      ),
      NovelChapter(
        title: 'Suara Para Korban',
        content: '''Saat Laras membacakan nama dari lencana, angin membawa suara-suara yang lama terkunci. Warga mulai mengingat malam kebakaran dan pintu yang sengaja ditutup dari luar.

Wali kota memerintahkan penjaga menangkap Laras. Sura menolak, lalu menyebut nama para korban dengan lantang untuk pertama kalinya.''',
      ),
      NovelChapter(
        title: 'Pilihan Jati',
        content: '''Jati menyadari nama adiknya ada di daftar korban, tetapi ia tidak mengingat wajahnya. Laras menawarkan untuk berhenti membaca agar ia tidak dipaksa menerima duka.

Jati memilih mendengar sampai akhir. Ingatan tentang sebuah lagu pengantar tidur kembali, dan ia menyanyikannya sambil membantu Laras menata lencana.''',
      ),
      NovelChapter(
        title: 'Sidang di Alun-alun',
        content: '''Warga berkumpul dan meminta wali kota menjelaskan kebakaran. Ia mengakui keputusan menutup pintu, tetapi mengklaim tindakannya menyelamatkan lebih banyak orang.

Sura bersaksi tentang perintah yang ia jalankan. Laras tidak meminta balas dendam; ia meminta nama setiap korban dipahat kembali.''',
      ),
      NovelChapter(
        title: 'Pena yang Retak',
        content: '''Pena Laras retak ketika ia menulis nama terakhir. Kutukan melawan, menarik setiap huruf dari batu dan mengaburkan ingatan warga sekali lagi.

Ayah Laras muncul dari kerumunan, mengakui ia membuat pena itu untuk menebus kesalahannya. Ia meminta putrinya menyelesaikan tulisan bersama dirinya.''',
      ),
      NovelChapter(
        title: 'Nama yang Kembali',
        content: '''Laras dan ayahnya menulis nama-nama korban di batu alun-alun. Warga mengulang setiap nama, satu demi satu, sampai lonceng berbunyi tanpa menghapus siapa pun.

Bayangan kembali ke tubuh wali kota. Ia menyerahkan jabatan dan menerima pengadilan, sementara Sura berdiri di gerbang dengan kepala tegak.''',
      ),
      NovelChapter(
        title: 'Kota Mengingat',
        content: '''Kota membuka arsip dan membangun taman kecil untuk para korban. Jati mengukir nama adiknya pada jam yang ia perbaiki, agar waktu tidak lagi menghapus cerita.

Laras menyimpan peta ayahnya, kini penuh nama. Di gerbang, Sura menyambutnya sebagai warga, bukan orang asing; kota itu akhirnya mengingat dirinya sendiri.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Penjaga Gerbang Embun',
    author: 'Mira Andalas',
    genre: 'Fantasi • Petualangan',
    synopsis: 'Seorang penjaga muda mewarisi gerbang yang menghubungkan desa-desa di pegunungan. Saat embun berhenti turun, ia menelusuri sumber sihir dan menemukan janji lama keluarganya.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Pagi Tanpa Embun',
        content: '''Setiap pagi, embun menyelimuti ladang Desa Arunika. Namun pada hari ulang tahun Nara, daun-daun tetap kering dan sumur tua memantulkan langit berwarna tembaga.

Neneknya memberikan sebuah kunci perunggu. "Gerbang di puncak hanya terbuka untuk penjaganya," katanya, lalu meminta Nara membawa air terakhir dari mata air.''',
      ),
      NovelChapter(
        title: 'Kunci Perunggu',
        content: '''Nara mendaki sebelum matahari terbenam. Kunci itu terasa hangat setiap kali ia mendekati jalur yang tertutup semak, seakan menunjukkan jalan yang tidak ada di peta.

Di puncak ia menemukan lengkungan batu tanpa pintu. Ketika kunci diputar di udara, embun berkumpul membentuk gerbang dan sebuah suara memanggilnya masuk.''',
      ),
      NovelChapter(
        title: 'Desa di Balik Kabut',
        content: '''Di seberang gerbang terdapat desa lain yang sama-sama kehilangan embun. Penduduknya menyimpan kendi kosong dan menolak menyebut nama penjaga terdahulu.

Nara bertemu Banyu, pengantar air yang kehilangan adiknya saat kabut terakhir turun. Ia bersedia menunjukkan jalur menuju menara sumber, asal Nara berjanji tidak menutup gerbang lagi.''',
      ),
      NovelChapter(
        title: 'Menara Mata Air',
        content: '''Menara itu berdiri di antara dua lembah, dikelilingi saluran batu yang mengering. Pada dindingnya terukir lambang dua keluarga yang pernah menjaga mata air bersama.

Nara mengenali satu lambang dari cincin neneknya. Di bawahnya terukir kalimat: air mengalir hanya ketika kedua penjaga berbagi beban.''',
      ),
      NovelChapter(
        title: 'Janji yang Patah',
        content: '''Banyu mengaku keluarganya dulu menjaga sisi gerbang yang lain. Leluhurnya pergi setelah penjaga Arunika mengambil seluruh air untuk menyelamatkan desanya sendiri.

Nara ingin menyangkal, tetapi buku catatan keluarga membenarkan kisah itu. Ia meminta maaf atas nama keluarganya dan menawarkan untuk mencari saluran yang hilang bersama Banyu.''',
      ),
      NovelChapter(
        title: 'Sungai Bawah Tanah',
        content: '''Mereka mengikuti suara air sampai ke gua sempit. Di sana, aliran jernih tertahan oleh batu besar yang penuh ukiran tangan manusia.

Ketika Nara menyentuhnya, ia melihat kenangan dua penjaga yang bertengkar. Kunci perunggu membelah menjadi dua, memberi Nara dan Banyu masing-masing satu bagian.''',
      ),
      NovelChapter(
        title: 'Penjaga Kedua',
        content: '''Banyu menolak menyebut dirinya penjaga karena keluarganya pernah meninggalkan tugas. Namun pecahan kunci di tangannya berdenyut mengikuti langkah Nara.

Di desa, seorang anak jatuh sakit karena kekeringan. Banyu akhirnya menerima pecahan itu, dan gerbang kembali tampak di dinding gua.''',
      ),
      NovelChapter(
        title: 'Suara dari Sumur',
        content: '''Nara mendengar suara neneknya dari sumur desa seberang. Suara itu memintanya pulang dan mengunci gerbang sebelum sesuatu yang berbahaya keluar.

Banyu curiga pesan itu bukan berasal dari nenek. Mereka memeriksa batu sumur dan menemukan ukiran yang sama dengan menara, mengarah ke lembah terlarang.''',
      ),
      NovelChapter(
        title: 'Lembah Terlarang',
        content: '''Kabut kelabu menggantung di lembah yang tak pernah disentuh matahari. Mereka menemukan pilar-pilar patah dan jejak air yang mengalir ke bawah tanah.

Di antara reruntuhan, Nara melihat bayangan besar bergerak di balik kabut. Ia tidak menyerang, hanya menjaga sebuah mata air yang telah ditutup dengan rantai.''',
      ),
      NovelChapter(
        title: 'Raksasa Embun',
        content: '''Makhluk itu memperkenalkan diri sebagai Ranu, penjaga lama mata air. Ia menutup aliran setelah manusia mencoba membagi air dengan paksa dan merusak gerbang.

Nara dan Banyu menjelaskan bahwa mereka ingin memulihkan janji, bukan mengambil kuasa. Ranu memberi mereka satu malam untuk membuktikan bahwa kedua desa bersedia berbagi.''',
      ),
      NovelChapter(
        title: 'Kendi Terakhir',
        content: '''Ranu meminta mereka membawa kendi terakhir ke kedua desa tanpa menumpahkan setetes pun. Perjalanan melewati lereng licin dan jembatan rapuh menguji kepercayaan mereka.

Saat Nara terpeleset, Banyu menahan kendi dan menariknya ke tempat aman. Mereka tiba dengan air masih utuh, tetapi warga mulai berebut sebelum penjelasan selesai.''',
      ),
      NovelChapter(
        title: 'Dua Desa',
        content: '''Nara membagi air ke dalam dua wadah dan mengundang para tetua kedua desa untuk menyaksikan. Sebagian warga menolak, takut pihak lain menerima lebih banyak.

Banyu menyerahkan bagian keluarganya terlebih dahulu. Kejujuran itu membuat warga Arunika mengakui kesalahan lama dan menawarkan tenaga untuk memperbaiki saluran.''',
      ),
      NovelChapter(
        title: 'Badai di Puncak',
        content: '''Langit tiba-tiba gelap ketika mereka kembali ke gerbang. Angin menyeret kabut ke arah desa, membawa ranting dan debu ke jalan-jalan.

Ranu menjelaskan bahwa mata air tidak dapat dibuka selama gerbang retak. Nara dan Banyu harus berdiri pada dua sisi lengkungan sambil menyelaraskan pecahan kunci.''',
      ),
      NovelChapter(
        title: 'Dua Bagian Kunci',
        content: '''Pecahan kunci bergetar, tetapi Nara dan Banyu memiliki ingatan berbeda tentang cara menggunakannya. Nara ingin memutar, sementara Banyu ingin menariknya keluar.

Mereka mendengar suara nenek Nara dalam kenangan lama: kedua penjaga harus memilih bersama. Mereka berhenti berdebat dan menyentuhkan pecahan kunci pada saat yang sama.''',
      ),
      NovelChapter(
        title: 'Harga Sebuah Gerbang',
        content: '''Gerbang terbuka, tetapi arus embun mengalir terlalu deras dan mengancam menenggelamkan desa. Nara menyadari seseorang harus menahan pintu dari dalam.

Banyu hendak mengambil tempatnya, namun Nara menolak mengulang pengorbanan sepihak leluhur mereka. Mereka membagi tugas: Banyu menjaga aliran, Nara membuka saluran ke ladang.''',
      ),
      NovelChapter(
        title: 'Saluran yang Hilang',
        content: '''Nara mengikuti saluran batu menuju ladang kering. Di bawah tanah, ia menemukan pintu air yang tertutup akar dan sisa-sisa alat yang pernah dipakai keluarganya.

Ia memotong akar satu demi satu sementara Banyu menahan arus. Ketika pintu bergerak, air mengalir ke dua desa tanpa meluap.''',
      ),
      NovelChapter(
        title: 'Janji di Hadapan Ranu',
        content: '''Ranu menguji warga dengan meminta mereka menyusun aturan pembagian air sendiri. Kedua desa berdebat, lalu sepakat menjaga aliran secara bergiliran dan membuka catatan penggunaan.

Nara menuliskan janji itu pada batu menara. Banyu menambahkan lambang keluarganya di samping lambang Arunika, memulihkan ikatan yang lama terputus.''',
      ),
      NovelChapter(
        title: 'Jejak Matahari',
        content: '''Setelah air mengalir, Nara melihat garis cahaya bergerak ke arah lereng timur. Banyu menemukan tanda ukiran yang mengarah ke saluran kedua, tersembunyi di bawah akar tua.

Mereka memutuskan memeriksa jalur itu sebelum menutup gerbang. Di balik akar, sebuah pintu batu menunggu untuk dibuka bersama.''',
      ),
      NovelChapter(
        title: 'Embun Kembali',
        content: '''Pagi berikutnya, embun turun perlahan di kedua desa. Anak-anak menadahnya dengan telapak tangan, sementara para tetua membuka saluran dan memastikan air terbagi merata.

Nara menerima kabar bahwa neneknya telah pulih. Ia memahami pesan dari sumur berasal dari bayangan gerbang, lalu memutuskan menjaga jalur bersama Banyu.''',
      ),
      NovelChapter(
        title: 'Penjaga Bersama',
        content: '''Nara dan Banyu memperbaiki menara mata air dan membuat jalur aman melewati lembah. Ranu kembali menjadi penjaga, tetapi kali ini manusia ikut bertanggung jawab.

Saat embun menyentuh kunci perunggu, kedua bagiannya menyatu kembali. Gerbang tetap terbuka, bukan sebagai jalan untuk menguasai, melainkan pengingat bahwa dua desa hanya bertahan jika saling menjaga.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Surat Terakhir di Stasiun Senja',
    author: 'Dina Prameswari',
    genre: 'Romansa • Drama',
    synopsis: 'Dua sahabat lama kembali bertemu di stasiun kecil yang akan ditutup. Surat-surat yang tak pernah terkirim membantu mereka berdamai dengan pilihan dan perasaan masa lalu.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Kereta Pukul Lima',
        content: '''Alya kembali ke kota kecilnya untuk mengurus rumah nenek. Di stasiun Senja, ia melihat Bima, sahabat yang dulu pergi tanpa pamit, berdiri di bawah papan jadwal yang hampir pudar.

Kereta terakhir tiba terlambat seperti biasa. Bima menyapa seolah tahun-tahun yang hilang hanya jeda singkat, tetapi Alya masih menyimpan tiket yang pernah ia tinggalkan.''',
      ),
      NovelChapter(
        title: 'Kotak Surat Biru',
        content: '''Petugas stasiun memberi Alya kotak surat biru yang ditemukan saat ruang arsip dibersihkan. Isinya surat-surat lama tanpa perangko, semuanya ditulis dengan tulisan tangan Bima.

Bima meminta Alya tidak membacanya dulu. Ia ingin menjelaskan, tetapi kereta datang dan membawa pergi satu-satunya kesempatan untuk berbicara tenang.''',
      ),
      NovelChapter(
        title: 'Jadwal yang Dihapus',
        content: '''Stasiun akan ditutup dalam sebulan dan jadwal keberangkatan dicoret satu per satu. Alya membantu petugas mendata barang lama, sementara Bima memperbaiki jam dinding yang berhenti.

Di balik jam ditemukan foto mereka saat sekolah. Di belakangnya tertulis tanggal keberangkatan Bima, sehari setelah ayahnya jatuh sakit.''',
      ),
      NovelChapter(
        title: 'Surat Pertama',
        content: '''Alya akhirnya membuka surat paling lama. Bima menulis bahwa ia ingin berpamitan, tetapi takut membuat Alya memilih antara mimpinya dan keluarganya.

Ia membaca surat itu berulang kali, mencoba mengingat hari ketika Bima pergi. Yang ia ingat hanya ruang tunggu kosong dan janji yang tidak pernah dijelaskan.''',
      ),
      NovelChapter(
        title: 'Kafe Peron Dua',
        content: '''Mereka bertemu di kafe peron dua yang dulu menjadi tempat belajar. Bima bercerita bahwa ia pulang untuk merawat ayahnya, lalu tidak tahu cara kembali menjadi sahabat.

Alya mengaku menafsirkan kepergiannya sebagai penolakan. Mereka tertawa kecil saat menyadari sama-sama menunggu pihak lain memulai percakapan.''',
      ),
      NovelChapter(
        title: 'Hari Terakhir Pak Seno',
        content: '''Pak Seno, kepala stasiun, mengumumkan bahwa ia pensiun sebelum jalur ditutup. Ia menyerahkan buku catatan keberangkatan kepada Alya, penuh nama orang yang pernah singgah.

Bima menemukan nama ibunya di halaman lama. Ternyata Pak Seno menyimpan surat titipan yang ibunya kirim saat Bima masih sekolah.''',
      ),
      NovelChapter(
        title: 'Pesan dari Ibu',
        content: '''Surat itu berisi pesan singkat dari ibu Bima, meminta Pak Seno menyampaikan bahwa ia bangga pada putranya. Bima menyimpan surat tersebut tanpa pernah tahu ibunya sempat mengirimnya.

Alya menemani Bima duduk di bangku peron. Ia tidak berusaha menghibur dengan kata-kata; ia hanya tinggal sampai kereta berikutnya tiba.''',
      ),
      NovelChapter(
        title: 'Kota yang Berubah',
        content: '''Mereka berjalan menyusuri kota dan menemukan toko buku tempat mereka dulu bertukar novel. Pemiliknya akan pindah karena jalan utama segera dibangun ulang.

Alya menyadari banyak hal berubah tanpa menunggu mereka. Bima menawarkan bantuan mengemas buku, dan untuk pertama kalinya sejak pulang ia merasa menjadi bagian kota lagi.''',
      ),
      NovelChapter(
        title: 'Surat yang Tak Selesai',
        content: '''Di kotak biru, Alya menemukan surat tanpa akhir. Kalimat terakhirnya terhenti setelah Bima menulis, "Jika kau bertanya apakah aku ingin tinggal..."

Bima mengaku menulisnya malam sebelum berangkat, tetapi ayahnya membutuhkan bantuan dan ia pergi tanpa sempat menyelesaikan. Alya menyimpan surat itu, bukan sebagai jawaban, melainkan pertanyaan yang masih terbuka.''',
      ),
      NovelChapter(
        title: 'Peta Jalur Lama',
        content: '''Pak Seno menunjukkan peta jalur lama yang menghubungkan stasiun dengan desa pesisir. Pemerintah ingin menutupnya karena penumpang sedikit, padahal warga masih bergantung pada kereta pagi.

Alya mengusulkan pameran cerita stasiun sebelum penutupan. Bima menghubungi teman-teman lama untuk membantu, meski belum tahu apakah ia akan menetap.''',
      ),
      NovelChapter(
        title: 'Pameran Kenangan',
        content: '''Warga membawa tiket, foto, dan cerita perjalanan untuk pameran. Alya menata surat-surat yang telah mendapat izin, sementara Bima memperbaiki papan jadwal.

Seorang perempuan tua mengenali tulisan pada amplop dan menyebut nama ibu Bima. Rupanya ia pernah menitipkan surat balasan yang tidak pernah sampai.''',
      ),
      NovelChapter(
        title: 'Balasan yang Hilang',
        content: '''Perempuan itu memberikan salinan surat yang selama ini tersimpan di rumahnya. Ibu Bima menulis bahwa ia ingin anaknya tetap mengejar sekolah, meski keluarga sedang kesulitan.

Bima menyadari ia pergi karena merasa harus, bukan karena diminta. Alya menggenggam tangannya ketika ia membaca kalimat itu dalam diam.''',
      ),
      NovelChapter(
        title: 'Rencana Alya',
        content: '''Alya mendapat tawaran pekerjaan di kota lain yang selama ini ia impikan. Ia belum menjawab karena takut meninggalkan rumah nenek sebelum semua urusan selesai.

Bima menyarankan agar ia tidak mengorbankan kesempatan hanya demi menjaga kenangan. Alya membalas bahwa ia ingin memilih karena dirinya sendiri, bukan karena rasa bersalah.''',
      ),
      NovelChapter(
        title: 'Kereta yang Terlewat',
        content: '''Bima tertidur di ruang arsip setelah bekerja semalaman dan melewatkan kereta menuju kota tempat ia bekerja. Ia mengira kejadian itu pertanda buruk, namun Alya mengingatkan bahwa satu kereta bukan seluruh masa depan.

Ia menghubungi kantornya dan meminta waktu untuk menyelesaikan urusan ayah. Untuk pertama kalinya, Bima meminta sesuatu tanpa merasa harus meminta maaf.''',
      ),
      NovelChapter(
        title: 'Malam di Peron',
        content: '''Hujan deras membuat listrik stasiun padam. Alya dan Bima menyalakan lampu darurat, lalu membaca surat-surat yang tidak pernah mereka kirim satu sama lain.

Mereka menemukan banyak kalimat serupa: rindu, takut, dan harapan untuk bertemu lagi. Alya bertanya apakah Bima masih ingin tinggal, dan ia menjawab bahwa ia sedang belajar memilihnya.''',
      ),
      NovelChapter(
        title: 'Hari Penutupan',
        content: '''Hari penutupan stasiun tiba, tetapi warga memenuhi peron untuk perjalanan terakhir. Pak Seno membunyikan lonceng keberangkatan dan menyerahkan kunci ruang arsip kepada Alya.

Bima memutuskan kembali ke kota untuk menyelesaikan pekerjaannya dari jarak jauh. Ia dan Alya sepakat tidak membuat janji besar, hanya saling mengabari dengan jujur.''',
      ),
      NovelChapter(
        title: 'Perjalanan Terakhir',
        content: '''Kereta bergerak perlahan meninggalkan stasiun Senja. Alya berdiri di dekat jendela bersama Bima, memandangi bangku dan papan jadwal yang pernah menyimpan banyak rahasia.

Di dalam kotak biru, mereka meletakkan surat-surat yang telah dibalas. Tak semua pertanyaan terjawab, tetapi tak ada lagi yang harus disembunyikan.''',
      ),
      NovelChapter(
        title: 'Surat untuk Esok',
        content: '''Alya memutuskan menerima pekerjaan barunya dan membantu merawat rumah nenek dari jauh. Bima mendukung pilihannya, sementara ia mengatur waktu pulang lebih sering.

Mereka menulis surat baru di kursi kereta, kali ini dengan alamat tujuan yang jelas. Alya merasa masa depan tidak menghapus masa lalu; ia hanya memberi ruang untuk cerita selanjutnya.''',
      ),
      NovelChapter(
        title: 'Stasiun Baru',
        content: '''Beberapa bulan kemudian, jalur kereta dibuka kembali sebagai layanan komunitas setelah warga mengajukan rencana baru. Alya pulang pada akhir pekan dan menemukan Bima membantu Pak Seno mengatur jadwal.

Mereka berjalan menyusuri peron yang kini ramai. Bima mengulurkan surat terakhir, bukan untuk berpamitan, melainkan mengajak Alya membangun hidup yang tidak menahan siapa pun.''',
      ),
      NovelChapter(
        title: 'Senja yang Sama',
        content: '''Matahari turun di balik rel saat kereta terakhir tiba. Alya dan Bima berdiri berdampingan, tidak lagi bersembunyi di balik surat yang belum terkirim.

Mereka tahu jalan hidup masih dapat membawa mereka ke kota berbeda. Kali ini, setiap perpisahan akan disertai kata-kata, dan setiap kepulangan menjadi pilihan yang mereka buat bersama.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Sumpah Pendekar Terakhir',
    author: 'Bima Adikara',
    genre: 'Wuxia • Aksi',
    synopsis: 'Murid terakhir perguruan kecil berusaha menyatukan para pendekar setelah kitab jurus pusaka dicuri. Ia harus membuktikan bahwa kehormatan lebih kuat daripada dendam.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Perguruan Sunyi',
        content: '''Raka kembali ke Perguruan Awan setelah gurunya wafat. Aula latihan kosong, dan kitab pusaka yang menjadi kebanggaan mereka telah dicuri.

Di lantai, ia menemukan bekas tapak menuju hutan. Gurunya meninggalkan catatan pendek: jangan mengejar kitab sebelum kau tahu siapa yang benar-benar membutuhkannya.''',
      ),
      NovelChapter(
        title: 'Jejak di Bambu',
        content: '''Raka mengikuti jejak di hutan bambu dan menemukan gelang murid perguruan lawan. Pemiliknya, Sari, mengaku sedang mencari kitab yang sama untuk menyelamatkan adiknya.

Raka menolak mempercayainya, tetapi membiarkannya berjalan bersama. Mereka sepakat tidak menghunus senjata sebelum mengetahui siapa pencurinya.''',
      ),
      NovelChapter(
        title: 'Tantangan di Jembatan',
        content: '''Sekelompok pendekar menghadang mereka di jembatan batu. Pemimpinnya menuduh Raka membawa kitab dan menuntut duel untuk mengembalikan kehormatan perguruan.

Raka menolak bertarung demi nama. Ia mengalihkan serangan untuk menyelamatkan seorang pedagang yang jatuh ke sungai, membuat lawannya kehilangan alasan untuk menyerang.''',
      ),
      NovelChapter(
        title: 'Surat Sang Guru',
        content: '''Di penginapan, Raka membaca surat gurunya yang diselipkan dalam sarung pedang. Guru itu mengaku pernah mengajarkan jurus terlarang kepada seorang murid yang kini menjadi pemimpin sekte.

Nama murid itu adalah Damar. Raka mengingatnya sebagai kakak seperguruan yang pergi setelah berselisih tentang penggunaan kitab.''',
      ),
      NovelChapter(
        title: 'Kota Para Pendekar',
        content: '''Raka dan Sari tiba di kota yang dipenuhi perguruan. Setiap kelompok menuduh yang lain mencuri kitab, sementara para pedagang menjual kabar palsu.

Mereka menemukan adik Sari bekerja di klinik dan menerima obat dari tabib asing. Tabib itu memiliki lambang sekte Damar di balik lengan bajunya.''',
      ),
      NovelChapter(
        title: 'Jurus yang Dilarang',
        content: '''Tabib mengaku obat itu berasal dari Damar, tetapi tidak mengetahui kitab pusaka. Ia memperingatkan bahwa sekte tersebut mengumpulkan jurus untuk menguasai jalur perdagangan.

Raka mencoba mengingat jurus terlarang yang diajarkan gurunya. Ia sadar jurus itu tidak dirancang untuk menyerang, melainkan menahan banyak lawan tanpa melukai mereka.''',
      ),
      NovelChapter(
        title: 'Malam di Rumah Teh',
        content: '''Mereka mengintai rumah teh tempat utusan Damar bertemu para pemimpin perguruan. Raka mendengar rencana agar setiap kelompok saling menyerang sebelum sekte mengambil alih.

Sari tertangkap saat mencoba mengambil surat. Raka bisa mengejar utusan atau menyelamatkannya; ia memilih menyelamatkan, membiarkan bukti dibawa pergi.''',
      ),
      NovelChapter(
        title: 'Saudara yang Hilang',
        content: '''Sari mengaku pernah meninggalkan perguruan demi mencari obat adiknya. Ia merasa berutang kepada Damar karena sekte itu membantu, meski kini ia melihat harga yang harus dibayar.

Raka tidak menghakiminya. Ia berkata bahwa sumpah bukan rantai, dan seseorang berhak mengubah pilihan ketika mengetahui kebenaran.''',
      ),
      NovelChapter(
        title: 'Lembah Kabut',
        content: '''Petunjuk dari tabib membawa mereka ke lembah tempat Damar menyimpan para murid. Mereka menemukan latihan keras dan persediaan senjata, tetapi tak ada tanda kitab.

Di dinding gua terukir lambang guru Raka. Damar mungkin tidak mencuri kitab untuk dirinya; ia sedang mencari sesuatu yang disembunyikan gurunya.''',
      ),
      NovelChapter(
        title: 'Rahasia Kitab Pusaka',
        content: '''Damar muncul dan mengaku mengambil kitab sebelum jatuh ke tangan para pemimpin tamak. Ia ingin menghancurkan halaman jurus yang dapat dipakai untuk mencederai banyak orang.

Raka menuntut kitab dikembalikan. Damar menolak, sebab ia percaya satu-satunya cara mencegah penyalahgunaan adalah melenyapkan semua pengetahuan.''',
      ),
      NovelChapter(
        title: 'Duel Tanpa Pemenang',
        content: '''Raka menantang Damar bukan untuk merebut kitab, melainkan meminta kesempatan menjelaskan. Duel mereka berlangsung cepat, namun keduanya menahan serangan terakhir.

Saat pedang bersentuhan, Raka mengenali pola jurus gurunya. Damar menyadari Raka tidak datang untuk membalas dendam, dan pertarungan berhenti sebelum salah satu terluka.''',
      ),
      NovelChapter(
        title: 'Serangan Sekte',
        content: '''Pemimpin sekte mengirim pasukan ke lembah setelah mendengar Damar menyimpan kitab. Para murid terjebak di antara dua kelompok pendekar yang saling curiga.

Raka menggunakan jurus penahan untuk melindungi mereka, sementara Sari mengatur jalan keluar. Damar memilih menyerahkan diri agar anak buahnya dapat pergi.''',
      ),
      NovelChapter(
        title: 'Aliansi yang Rapuh',
        content: '''Raka meminta para perguruan bekerja sama menghadapi sekte. Mereka setuju hanya setelah ia menyerahkan kitab, tetapi Damar mengungkap bahwa kitab tidak pernah berada di lembah.

Kitab disembunyikan gurunya di kuil gunung, dan hanya murid dari dua perguruan yang dapat membukanya. Sari dan Raka harus memimpin kelompok yang belum saling percaya.''',
      ),
      NovelChapter(
        title: 'Kuil di Puncak',
        content: '''Pendakian menuju kuil menguji kesabaran mereka. Para pendekar dari perguruan berbeda berbagi bekal dan membantu yang terluka, perlahan melihat satu sama lain sebagai manusia.

Di gerbang kuil terdapat dua tempat untuk meletakkan senjata. Mereka harus masuk tanpa membawa pedang, meninggalkan kebanggaan yang selama ini mereka jaga.''',
      ),
      NovelChapter(
        title: 'Catatan Sang Guru',
        content: '''Di balik altar kuil, Raka menemukan catatan terakhir gurunya. Guru itu menulis bahwa kitab pusaka hanya boleh dibuka setelah para pendekar bersedia duduk tanpa senjata.

Damar mengakui ia belum pernah membaca pesan tersebut. Mereka membawa catatan itu ke halaman dan meminta semua kelompok mendengarkan sebelum melanjutkan pertikaian.''',
      ),
      NovelChapter(
        title: 'Isi Kitab',
        content: '''Kitab itu berisi catatan para guru, bukan jurus rahasia. Halaman terakhir mengajarkan cara menghentikan serangan dengan memahami tujuan lawan sebelum membalas.

Damar terdiam membaca tulisan gurunya sendiri. Ia sadar ia mencuri kitab karena takut, sementara ketakutannya mendorong sekte melakukan pengejaran.''',
      ),
      NovelChapter(
        title: 'Pengkhianat di Dalam',
        content: '''Seorang tetua perguruan mengaku mengirim kabar kepada sekte demi menjaga wilayahnya. Ia tidak menyangka Damar akan dituduh dan para murid terancam.

Raka menawarkan pengadilan terbuka setelah ancaman selesai. Para pendekar setuju menahan amarah dan menyiapkan pertahanan bersama.''',
      ),
      NovelChapter(
        title: 'Pertempuran di Gerbang',
        content: '''Sekte menyerbu kuil saat fajar. Raka memimpin barisan, meminta tiap perguruan menjaga satu jalur dan tidak mengejar lawan yang mundur.

Sari melindungi adiknya dan para tabib. Damar menghadapi pemimpin sekte, tetapi meletakkan pedangnya ketika melihat lawan terluka.''',
      ),
      NovelChapter(
        title: 'Sumpah Baru',
        content: '''Pemimpin sekte kehilangan dukungan setelah anak buahnya menolak melanjutkan pertempuran. Para perguruan menahannya untuk diadili, bukan dibunuh.

Raka dan Damar berdamai tanpa menghapus kesalahan masa lalu. Mereka sepakat menjaga kitab sebagai catatan bersama, bukan milik satu perguruan.''',
      ),
      NovelChapter(
        title: 'Perguruan Terbuka',
        content: '''Raka membuka kembali Perguruan Awan untuk murid dari berbagai daerah. Sari menjadi pengajar, sementara adiknya pulih dan membantu mengurus klinik.

Kitab pusaka disalin agar tak seorang pun dapat menguasainya sendirian. Raka mengingat sumpah gurunya dan memahami bahwa pendekar terakhir bukan yang paling kuat, melainkan yang memilih menghentikan dendam.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Akademi Sihir Sagara',
    author: 'Kirana Maheswari',
    genre: 'Fantasi • Akademi',
    synopsis: 'Murid beasiswa tanpa sihir diterima di akademi terapung Sagara. Ia menemukan bahwa badai yang mengancam sekolah berasal dari rahasia para pendirinya.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Surat Penerimaan',
        content: '''Mira menerima surat dari Akademi Sagara, sekolah yang mengapung di atas laut. Ia tidak memiliki sihir, tetapi surat itu memanggil namanya dan meminta datang sebelum bulan purnama.

Ibunya ingin ia menolak. Mira berangkat juga, membawa kompas tua milik ayahnya yang hilang di laut bertahun-tahun lalu.''',
      ),
      NovelChapter(
        title: 'Kapal Tanpa Layar',
        content: '''Kapal akademi bergerak tanpa layar, dituntun cahaya biru di bawah permukaan air. Mira bertemu Toma, murid yang mengendalikan angin tetapi takut pada badai.

Saat gelombang besar menghantam, kompas Mira berputar dan menunjukkan jalur aman. Para guru heran, sebab alat itu seharusnya hanya menunjuk utara.''',
      ),
      NovelChapter(
        title: 'Asrama Karang',
        content: '''Mira ditempatkan di asrama karang bersama murid dari berbagai pulau. Teman sekamarnya, Lani, memamerkan sihir air dan bertanya bagaimana Mira bisa lolos seleksi.

Mira mengaku tidak tahu. Malam itu, ia mendengar suara dari dinding karang yang menyebut nama ayahnya.''',
      ),
      NovelChapter(
        title: 'Kelas Pertama',
        content: '''Guru sihir dasar meminta setiap murid menyalakan bola cahaya. Semua berhasil kecuali Mira, yang hanya melihat bayangan arus berputar di telapak tangannya.

Alih-alih mengeluarkannya, guru itu memberinya tugas memetakan aliran sihir sekolah. Kompas ayahnya kembali bergerak ketika didekatkan ke peta.''',
      ),
      NovelChapter(
        title: 'Peta yang Bergerak',
        content: '''Garis pada peta berubah setiap malam, menunjukkan lorong yang tidak ada di denah resmi. Mira dan Lani mengikuti salah satu jalur hingga menemukan pintu menuju ruang mesin.

Di sana, mereka mendengar bunyi retakan dari dasar laut. Sebuah lambang pada pintu cocok dengan ukiran di belakang kompas.''',
      ),
      NovelChapter(
        title: 'Ruang Mesin',
        content: '''Toma membantu mereka masuk ke ruang mesin yang dilarang. Kristal besar di tengahnya menahan sekolah tetap terapung, tetapi cahayanya semakin redup.

Mira menyentuh kristal dan melihat kenangan seorang penjaga yang mengorbankan kompas untuk menyelamatkan akademi. Penjaga itu memakai wajah ayahnya.''',
      ),
      NovelChapter(
        title: 'Ujian Arus',
        content: '''Ujian praktik mengharuskan murid melewati lorong air berputar. Toma kehilangan kendali saat mendengar gemuruh badai, sementara arus mengancam menyeretnya.

Mira membaca pola ombak dari kompas dan menunjukkan celah aman. Toma berhasil keluar, tetapi salah satu guru memperingatkan Mira agar tidak mencampuri urusan sihir.''',
      ),
      NovelChapter(
        title: 'Nama di Arsip',
        content: '''Lani menyelinap ke arsip dan menemukan catatan bahwa ayah Mira pernah menjadi penjaga kristal. Namanya dicoret setelah ia membawa kompas keluar dari akademi.

Mira merasa keluarganya menyembunyikan sesuatu. Ia menulis kepada ibunya, namun surat balasan meminta agar ia tidak mencari jawaban di laut.''',
      ),
      NovelChapter(
        title: 'Badai Mendekat',
        content: '''Awan hitam menutup langit meski ramalan cuaca menyatakan laut tenang. Kristal ruang mesin berdenyut, dan kapal-kapal kecil mulai kehilangan arah.

Kepala akademi menyebutnya badai biasa. Mira melihat pusaran yang sama pada peta bergerak dan menyadari sekolah sedang menuju pusat badai.''',
      ),
      NovelChapter(
        title: 'Rahasia Pendiri',
        content: '''Di ruang arsip tersembunyi, Mira menemukan jurnal pendiri akademi. Kristal itu berasal dari makhluk laut purba yang dijanjikan akan dilepaskan setelah sekolah aman.

Para pendiri memutuskan menahan makhluk tersebut selamanya demi menjaga pulau-pulau. Kini ikatannya melemah, sementara akademi memilih menutup informasi.''',
      ),
      NovelChapter(
        title: 'Panggilan dari Laut',
        content: '''Mira bermimpi berdiri di dasar laut bersama seekor paus bercahaya. Makhluk itu tidak meminta dibebaskan, hanya meminta para penjaga berhenti mengambil tenaganya tanpa izin.

Ketika terbangun, ia menemukan kompas ayahnya menunjuk ke bawah kapal. Toma dan Lani berjanji membantu menyampaikan kebenaran kepada murid lain.''',
      ),
      NovelChapter(
        title: 'Sidang Murid',
        content: '''Mira meminta kepala akademi membuka jurnal pendiri di depan seluruh murid. Ia menunjukkan kristal yang retak dan menjelaskan bahwa sihir sekolah berasal dari perjanjian yang dilupakan.

Sebagian murid menuduhnya mengancam keselamatan mereka. Toma membela Mira dan mengakui ketakutannya sendiri pada badai.''',
      ),
      NovelChapter(
        title: 'Jalur ke Dasar',
        content: '''Mira, Toma, dan Lani mengikuti kompas melalui lorong servis menuju dasar laut. Pakaian sihir mereka hanya memberi waktu sebentar sebelum tekanan air terlalu kuat.

Mereka menemukan rantai cahaya yang melilit paus purba. Setiap kali kristal akademi menyala, rantai itu menarik energi dari makhluk tersebut.''',
      ),
      NovelChapter(
        title: 'Pilihan Kepala Akademi',
        content: '''Kepala akademi menyusul dan mengaku leluhurnya mengikat paus itu setelah badai besar menghancurkan pulau. Ia takut melepaskannya akan mengulang bencana.

Mira menunjukkan bahwa badai sekarang justru terjadi karena ikatan dipaksa terlalu lama. Kepala akademi bersedia membantu, tetapi meminta rencana yang tidak membahayakan murid.''',
      ),
      NovelChapter(
        title: 'Jaringan Cahaya',
        content: '''Lani menghubungkan kristal kecil dari setiap asrama menjadi jaringan baru. Toma mengatur arus angin agar energi sekolah menyebar, bukan ditarik dari paus.

Rantai mulai melonggar, tetapi satu simpul tetap terkunci pada kompas Mira. Ia sadar ayahnya meninggalkan alat itu sebagai kunci untuk perjanjian terakhir.''',
      ),
      NovelChapter(
        title: 'Kompas Ayah',
        content: '''Mira memutar jarum kompas mengikuti arus, bukan arah mata angin. Ukiran pada tutupnya terbuka dan menampilkan pesan ayahnya: laut bukan milik siapa pun.

Ia mengucapkan janji baru di hadapan paus, menawarkan kerja sama dan bukan pengekangan. Makhluk itu menjawab dengan cahaya yang mengalir ke seluruh jaringan.''',
      ),
      NovelChapter(
        title: 'Badai Terakhir',
        content: '''Badai mencapai akademi ketika simpul terakhir terlepas. Ombak mengangkat sekolah tinggi, dan murid-murid bekerja bersama untuk menjaga kapal tetap seimbang.

Toma menuntun angin dengan tenang. Mira mengarahkan jaringan cahaya, sementara kepala akademi membuka semua pintu agar energi laut mengalir bebas.''',
      ),
      NovelChapter(
        title: 'Sekolah di Pantai',
        content: '''Akademi turun perlahan ke teluk yang aman. Paus berenang mengitari sekolah sebelum pergi ke laut lepas, meninggalkan jejak cahaya di permukaan.

Para guru mengakui kesalahan para pendiri dan menyusun pelajaran baru tentang perjanjian. Mira tetap tidak memakai sihir seperti murid lain, tetapi kini ia memahami arus yang menghubungkan mereka.''',
      ),
      NovelChapter(
        title: 'Surat untuk Ibu',
        content: '''Ibunya datang mengunjungi Mira dan menceritakan bahwa ayahnya pergi untuk mencari cara memulihkan perjanjian. Ia tidak kembali, tetapi meninggalkan kompas sebagai warisan, bukan beban.

Mira memaafkan ibunya karena merahasiakan kisah itu. Mereka sepakat menjaga ingatan tentang ayah tanpa menjadikan kepergiannya sebagai larangan untuk bermimpi.''',
      ),
      NovelChapter(
        title: 'Arus Baru',
        content: '''Mira menjadi penjaga hubungan akademi dan masyarakat pesisir. Toma mengajar navigasi badai, sementara Lani memimpin pemulihan terumbu karang.

Setiap pagi, kompas menunjuk arah berbeda sesuai perubahan arus. Mira tersenyum; ia akhirnya tahu bahwa kekuatannya bukan mengendalikan laut, melainkan mendengarkannya.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Reinkarnasi di Dunia Tanpa Matahari',
    author: 'Damar Prakoso',
    genre: 'Isekai • Fantasi',
    synopsis: 'Seorang penjaga mercusuar terbangun di dunia yang kehilangan matahari. Dengan kemampuan membaca cahaya kecil, ia memimpin kelompok pengelana mencari penyebab malam abadi.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Terbangun di Salju Hitam',
        content: '''Reno terbangun di hamparan salju hitam dengan ingatan tentang mercusuar dan badai. Langit di atasnya gelap, tetapi sebuah cahaya kecil berdenyut di telapak tangannya.

Seorang gadis bernama Sera menemukannya dan berkata matahari sudah lama padam. Reno mengikuti rombongan menuju kota terakhir yang masih memiliki api.''',
      ),
      NovelChapter(
        title: 'Kota Lentera',
        content: '''Kota itu menyalakan ribuan lentera agar tanaman tidak mati. Penjaganya meminta Reno menyerahkan cahaya di tangannya, karena semua energi asing dianggap berbahaya.

Sera menyembunyikannya di rumah kaca. Di sana, benih yang disentuh Reno tumbuh satu daun kecil, sesuatu yang belum pernah terjadi sejak malam abadi dimulai.''',
      ),
      NovelChapter(
        title: 'Benih dari Utara',
        content: '''Daun kecil itu memiliki pola seperti peta. Para tetua menyebutnya benih utara, peninggalan penjaga matahari yang hilang.

Reno ingin mencari asalnya, meski belum paham bagaimana ia berpindah dunia. Sera dan mekanik tua bernama Oru memilih ikut, membawa lentera yang hampir kehabisan minyak.''',
      ),
      NovelChapter(
        title: 'Jalan Tanpa Fajar',
        content: '''Mereka menyeberangi dataran dengan mengikuti jamur bercahaya. Setiap malam, bayangan bergerak menjauhi cahaya dan berbisik memakai suara orang yang mereka rindukan.

Reno mendengar suara ibunya, tetapi ia terus berjalan. Ia belajar bahwa cahaya di tangannya menguat saat ia mengingat alasan untuk bertahan.''',
      ),
      NovelChapter(
        title: 'Kampung yang Membeku',
        content: '''Di kampung utara, penduduk berlindung di bawah tanah. Mereka menolak membantu karena percaya perjalanan Reno akan membawa makhluk gelap ke rumah mereka.

Sera memperbaiki pemanas kampung dan mendapatkan kepercayaan warga. Seorang anak menyerahkan pecahan kaca yang memantulkan warna keemasan.''',
      ),
      NovelChapter(
        title: 'Kaca Matahari',
        content: '''Oru mengenali pecahan itu sebagai bagian lensa mercusuar purba. Lensa tersebut tersebar setelah matahari padam dan mungkin dapat memusatkan kembali cahaya.

Catatan di baliknya menyebut sebuah observatorium di puncak. Reno menyadari desain mercusuar di dunianya mirip bangunan yang digambarkan pada catatan.''',
      ),
      NovelChapter(
        title: 'Serigala Bayangan',
        content: '''Serigala gelap mengepung rombongan saat mereka melewati celah gunung. Reno memancarkan cahaya, tetapi makhluk itu hanya mundur sesaat sebelum kembali.

Sera melihat serigala terluka oleh rantai yang menempel di kakinya. Mereka memotong rantai, dan hewan itu membawa mereka menuju jalur aman.''',
      ),
      NovelChapter(
        title: 'Observatorium Runtuh',
        content: '''Observatorium di puncak telah runtuh, menyisakan kubah retak yang menghadap langit kosong. Di bawah puing, mereka menemukan lensa kedua dan peta jalur menuju menara pusat.

Ukiran di dinding menyebut nama penjaga terakhir: Aksa, orang yang membuka gerbang ke dunia lain. Reno merasa nama itu pernah ia dengar dalam mimpi.''',
      ),
      NovelChapter(
        title: 'Kenangan Aksa',
        content: '''Saat menyentuh lensa, Reno melihat kenangan Aksa. Penjaga itu membuka gerbang demi menyelamatkan dunia, tetapi cahaya yang dipinjam tak pernah dikembalikan.

Reno memahami bahwa ia mungkin reinkarnasi Aksa. Ia menolak menerima kesalahan tanpa tahu seluruh cerita dan memilih mencari catatan di menara pusat.''',
      ),
      NovelChapter(
        title: 'Kota di Bawah Es',
        content: '''Jalur menuju menara melewati kota yang tertimbun es. Di ruang arsip, Sera menemukan catatan bahwa para penjaga pernah menyimpan sebagian cahaya di bumi untuk menghindari perang.

Oru menyadari matahari tidak padam; cahayanya tersegel di bawah kota. Mereka harus membuka segel tanpa membanjiri dunia dengan panas.''',
      ),
      NovelChapter(
        title: 'Sang Penjaga Tidur',
        content: '''Di ruang terdalam, seorang penjaga tidur di dalam kristal. Ia terbangun dan menyebut Reno sebagai Aksa, lalu menuduhnya meninggalkan tugas.

Reno mengakui kenangan yang ia lihat, tetapi bukan semua pilihan Aksa. Penjaga itu akhirnya mendengar penjelasan dan memberi mereka kunci menuju ruang segel.''',
      ),
      NovelChapter(
        title: 'Kunci Tiga Cahaya',
        content: '''Kunci memerlukan tiga sumber cahaya: lentera kota, benih utara, dan cahaya Reno. Sera menyumbangkan lentera terakhir, walau itu membuat kota asal mereka kehilangan penerangan.

Oru menanam benih di celah batu dan merawatnya dengan sisa air. Tunasnya tumbuh, memancarkan cahaya hijau yang menyatu dengan kunci.''',
      ),
      NovelChapter(
        title: 'Pintu di Bawah Dunia',
        content: '''Pintu segel terbuka ke ruang luas yang berisi bola cahaya redup. Bayangan berkumpul di sekelilingnya, bukan menyerang, melainkan mencoba melindungi cahaya dari tangan manusia.

Reno menyadari makhluk itu adalah penjaga yang berubah setelah terlalu lama terkurung. Ia meminta kelompoknya tidak menyerang.''',
      ),
      NovelChapter(
        title: 'Perjanjian yang Hilang',
        content: '''Penjaga bayangan menunjukkan kenangan bahwa manusia pernah berjanji menjaga cahaya bersama. Para pemimpin kemudian mengambilnya untuk kota masing-masing, memicu perang yang menutup matahari.

Sera menawarkan agar cahaya dibagi ke seluruh wilayah. Penjaga meminta bukti bahwa manusia tidak akan mengulang keserakahan.''',
      ),
      NovelChapter(
        title: 'Sidang Para Kota',
        content: '''Reno mengirim pesan melalui jaringan lensa kepada kota-kota yang masih bertahan. Para pemimpin berkumpul dan mengakui setiap wilayah telah mengambil bagian cahaya untuk dirinya sendiri.

Mereka sepakat membentuk penjaga bersama, dengan catatan penggunaan terbuka. Oru menyusun alat agar aliran cahaya dapat diukur oleh siapa pun.''',
      ),
      NovelChapter(
        title: 'Badai Cahaya',
        content: '''Saat segel dibuka, cahaya memancar terlalu kuat dan mengancam membakar ruang bawah tanah. Reno menahan aliran dengan kedua tangan, sementara Sera mengatur lensa.

Penjaga bayangan membantu menyalurkan energi ke jaringan kota. Semua orang bekerja bersama, menahan diri agar tidak memonopoli satu sumber.''',
      ),
      NovelChapter(
        title: 'Fajar Pertama',
        content: '''Cahaya menyebar ke langit dan menyalakan garis tipis di ufuk. Salju hitam mulai mencair, memperlihatkan tanah yang masih dapat ditanami.

Reno tidak merasa menjadi penyelamat tunggal. Sera, Oru, para kota, dan penjaga bayangan semuanya mengambil bagian untuk mengembalikan fajar.''',
      ),
      NovelChapter(
        title: 'Nama yang Dipilih',
        content: '''Reno menerima kenangan Aksa tanpa membiarkannya menentukan seluruh hidupnya. Ia memilih tetap memakai namanya sendiri dan menceritakan sejarah yang sebenarnya.

Sera kembali ke kota lentera untuk menyalakan rumah kaca. Oru tinggal di menara pusat, merawat jaringan cahaya agar tetap adil.''',
      ),
      NovelChapter(
        title: 'Gerbang Pulang',
        content: '''Di bawah mercusuar tua yang ternyata terhubung dengan dunia ini, Reno menemukan gerbang pulang. Cahaya memanggilnya, tetapi tidak menuntut ia pergi.

Ia memilih tinggal sampai kota-kota mampu menjaga fajar sendiri. Gerbang dibiarkan terbuka sebagai jalur pertukaran, bukan jalan untuk melarikan diri.''',
      ),
      NovelChapter(
        title: 'Matahari Bersama',
        content: '''Musim pertama di bawah matahari baru membawa tantangan dan harapan. Warga menanam kebun, sementara penjaga bayangan belajar hidup tanpa rantai.

Reno berdiri di menara saat cahaya pagi menyentuh wajahnya. Dunia ini tidak lagi menunggu seorang pahlawan; ia belajar menjaga terang bersama-sama.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Kedai Roti Pukul Enam',
    author: 'Ayu Larasati',
    genre: 'Romansa • Slice of Life',
    synopsis: 'Pemilik kedai roti kecil dan pelanggan yang selalu datang pukul enam belajar menghadapi perubahan hidup. Aroma roti, resep keluarga, dan percakapan sederhana mempertemukan mereka.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Pelanggan Pertama',
        content: '''Setiap pagi pukul enam, Nadin membuka kedai peninggalan ibunya. Pelanggan pertamanya selalu datang dengan jaket biru dan memesan roti kayu manis tanpa gula.

Namanya Dito, guru sekolah yang tak pernah terburu-buru. Suatu hari ia meninggalkan buku catatan tertukar dengan resep lama milik Nadin.''',
      ),
      NovelChapter(
        title: 'Resep yang Pudar',
        content: '''Catatan itu berisi cerita murid-murid Dito, sementara resep Nadin terkena noda kopi. Ia mengembalikannya dan meminta maaf karena telah membuka halaman yang seharusnya pribadi.

Dito tidak marah; ia menawarkan membantu menyalin resep agar tidak hilang. Mereka bekerja bersama sebelum kedai dibuka.''',
      ),
      NovelChapter(
        title: 'Roti Kayu Manis',
        content: '''Nadin mencoba membuat roti pesanan Dito tanpa gula, tetapi hasilnya terlalu pahit. Dito bercerita bahwa ia membelinya untuk ibunya yang sedang mengurangi gula.

Mereka mengubah resep dengan kayu manis dan apel. Roti baru itu disukai pelanggan, dan kedai terasa lebih ramai dari biasanya.''',
      ),
      NovelChapter(
        title: 'Surat dari Pemilik Gedung',
        content: '''Pemilik gedung memberi tahu Nadin bahwa sewa akan naik setelah renovasi jalan. Ia tidak mampu membayar jumlah baru dan mulai mempertimbangkan menjual kedai.

Dito mengajak warga membuat pasar kecil di halaman sekolah. Nadin ragu menerima bantuan, takut kedai berubah menjadi tanggung jawab orang lain.''',
      ),
      NovelChapter(
        title: 'Pasar Hari Minggu',
        content: '''Pasar kecil dipenuhi murid dan keluarga. Nadin menjual roti, sementara Dito mengadakan kelas membaca untuk anak-anak.

Seorang mantan pelanggan memberi tahu bahwa ibunya pernah membantu mendirikan pasar yang sama. Nadin mulai melihat kedai sebagai bagian dari lingkungan, bukan usaha yang harus ia tanggung sendiri.''',
      ),
      NovelChapter(
        title: 'Kue yang Gagal',
        content: '''Pesanan besar untuk acara sekolah gagal karena oven tua berhenti bekerja. Nadin panik, tetapi Dito mengajak para murid membantu membentuk roti kecil dengan tangan.

Mereka menyelesaikan pesanan tepat waktu. Kepala sekolah menawarkan pembayaran yang lebih baik dan memperkenalkan Nadin kepada koperasi warga.''',
      ),
      NovelChapter(
        title: 'Hari Tanpa Kedai',
        content: '''Nadin jatuh sakit setelah bekerja tanpa istirahat. Dito menutup kedai sehari dan membagikan roti yang tersisa kepada tetangga.

Saat pulih, Nadin marah karena merasa keputusan itu diambil tanpa izin. Dito meminta maaf dan mereka sepakat tidak menyamakan perhatian dengan hak mengatur.''',
      ),
      NovelChapter(
        title: 'Resep Ibu',
        content: '''Nadin menemukan surat ibunya terselip di buku resep. Ibunya berharap Nadin berani mengubah kedai, bukan sekadar mempertahankan semuanya seperti dulu.

Ia membaca surat itu bersama Dito dan menyadari rasa rindu sering membuatnya takut mencoba hal baru.''',
      ),
      NovelChapter(
        title: 'Tawaran di Kota',
        content: '''Dito menerima tawaran mengajar di sekolah kota selama satu semester. Ia belum menjawab karena ibunya dan murid-muridnya masih membutuhkan dukungan.

Nadin mendorongnya mengambil kesempatan, tetapi ia khawatir kedai akan kehilangan pelanggan pukul enam. Dito berjanji datang kembali setiap akhir pekan.''',
      ),
      NovelChapter(
        title: 'Papan Menu Baru',
        content: '''Nadin memasang menu baru dengan resep ibunya dan ide pelanggan. Ia menambahkan pilihan roti kecil agar harga tetap terjangkau.

Seorang kritikus kuliner datang tanpa pemberitahuan. Roti sederhana Nadin mendapat pujian karena terasa seperti rumah.''',
      ),
      NovelChapter(
        title: 'Jarak Pagi',
        content: '''Dito berangkat mengajar ke kota dan kedai terasa sunyi pukul enam. Nadin memutuskan membuka kelas membuat roti untuk anak-anak di pasar Minggu.

Ia menerima pesan suara dari Dito setiap pagi. Percakapan mereka berubah, tetapi tetap menjadi bagian dari rutinitas.''',
      ),
      NovelChapter(
        title: 'Koperasi Warga',
        content: '''Koperasi menawarkan pinjaman kecil untuk memperbaiki oven dan menahan kenaikan sewa. Nadin membaca semua ketentuan bersama warga sebelum menandatangani.

Mereka menyusun jadwal kerja agar kedai tidak bergantung pada satu orang. Untuk pertama kalinya, Nadin merasa usaha itu memiliki banyak tangan yang menjaganya.''',
      ),
      NovelChapter(
        title: 'Kepulangan Dito',
        content: '''Dito pulang untuk libur singkat dan menemukan kedai berubah dengan mural karya murid-murid. Ia senang, namun diam-diam merasa tak lagi dibutuhkan.

Nadin mengatakan kedai tumbuh karena ia berani pergi, sama seperti Dito. Mereka tertawa, lalu membicarakan masa depan dengan lebih jujur.''',
      ),
      NovelChapter(
        title: 'Roti untuk Ibu',
        content: '''Ibu Dito datang ke kedai dan mencoba resep kayu manis tanpa gula. Ia mengenali rasa yang pernah dibuat suaminya dan membagikan kisah keluarga kepada Nadin.

Dito terkejut melihat ibunya mulai menikmati sarapan bersama orang lain. Ia berterima kasih kepada Nadin tanpa menjadikan kebaikannya sebagai utang.''',
      ),
      NovelChapter(
        title: 'Tawaran Membeli',
        content: '''Pemilik gedung menawarkan menjual ruko kepada Nadin, tetapi harganya terlalu tinggi. Warga mengusulkan membeli bersama sebagai koperasi, agar tempat itu tidak hilang.

Nadin takut kehilangan kendali atas kedai. Mereka menyusun perjanjian yang memastikan resep dan ruang usaha tetap dikelola oleh dirinya.''',
      ),
      NovelChapter(
        title: 'Keputusan Bersama',
        content: '''Rapat warga berlangsung panjang. Nadin menjelaskan risiko dan pembagian tanggung jawab, sementara Dito mendengarkan tanpa mencoba memutuskan untuknya.

Akhirnya koperasi menyetujui pembelian bersama. Nadin menjadi pengelola kedai dengan kontrak jelas dan hak yang disepakati semua pihak.''',
      ),
      NovelChapter(
        title: 'Semester Terakhir',
        content: '''Dito menyelesaikan semester di kota dan menerima tawaran tetap, tetapi memilih mengajar bergantian di dua sekolah. Jadwalnya padat, namun ia ingin dekat dengan keluarganya.

Nadin mendukung keputusan itu dan menyesuaikan jam kelas roti. Mereka mulai belajar menyusun hidup tanpa meminta salah satu berhenti berkembang.''',
      ),
      NovelChapter(
        title: 'Resep untuk Semua',
        content: '''Kedai mengadakan acara berbagi resep, setiap warga membawa satu hidangan keluarga. Nadin menulis semua kisah di buku baru agar resep tidak hanya tersimpan di rumah.

Dito membacakan cerita muridnya tentang aroma roti pagi. Nadin menambahkan halaman kosong untuk cerita yang belum mereka alami.''',
      ),
      NovelChapter(
        title: 'Pukul Enam Bersama',
        content: '''Setahun kemudian, Dito tetap menjadi pelanggan pertama, tetapi kini ia datang bersama ibunya. Nadin menyajikan roti kayu manis yang telah disempurnakan.

Mereka tidak lagi menunggu kesempatan sempurna untuk membicarakan perasaan. Di antara aroma roti hangat, mereka memutuskan menjalani hubungan pelan-pelan, setara, dan jujur.''',
      ),
      NovelChapter(
        title: 'Kedai yang Menyala',
        content: '''Kedai Pukul Enam menjadi tempat warga berbagi kabar dan belajar membuat roti. Oven baru menyala setiap pagi, bukan karena Nadin bekerja sendirian, tetapi karena banyak orang ikut menjaga.

Dito menutup buku catatan lamanya dan membantu menata meja. Pukul enam bukan lagi penanda kesepian, melainkan awal hari yang mereka pilih bersama.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Radio dari Tahun Depan',
    author: 'Raka Nirmala',
    genre: 'Fiksi Ilmiah • Misteri',
    synopsis: 'Penyiar radio malam menerima siaran dari dirinya sendiri satu tahun ke depan. Pesan-pesan itu menuntunnya mencegah bencana, tetapi setiap perubahan mengubah masa depan orang terdekatnya.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Frekuensi Asing',
        content: '''Malam pertama setelah pemancar diperbaiki, Seno menangkap suara perempuan yang menyebut namanya. Suara itu mengaku berasal dari satu tahun di masa depan.

Ia mengira siaran itu lelucon sampai suara tersebut menyebut lagu yang belum diputar dan menyuruhnya mematikan pemancar sebelum pukul dua belas.''',
      ),
      NovelChapter(
        title: 'Peringatan Pertama',
        content: '''Seno mengikuti peringatan dan menemukan kabel yang hampir memicu kebakaran studio. Ia menyimpan rekaman siaran, tetapi teknisi tidak menemukan sumber frekuensinya.

Malam berikutnya, suara yang sama kembali. Kali ini penyiar itu meminta Seno menghubungi seorang perempuan bernama Maya.''',
      ),
      NovelChapter(
        title: 'Nama di Buku Telepon',
        content: '''Maya adalah jurnalis lokal yang pernah mengkritik stasiun radio. Ia menolak percaya pada cerita Seno, sampai ia mendengar rekaman yang menyebut alamat rumahnya dengan tepat.

Mereka sepakat menyelidiki tanpa mengumumkannya. Siaran masa depan berkata sebuah jembatan akan ditutup terlalu lambat.''',
      ),
      NovelChapter(
        title: 'Jembatan Pukul Delapan',
        content: '''Seno dan Maya menuju jembatan sebelum jam sibuk. Mereka menemukan baut penyangga longgar dan memperingatkan petugas, yang menutup jalur sementara.

Berita kecelakaan besar berubah menjadi kemacetan ringan. Namun siaran berikutnya terdengar kacau, seolah perubahan itu mengganggu sesuatu yang lain.''',
      ),
      NovelChapter(
        title: 'Suara Maya',
        content: '''Penyiar masa depan ternyata bersuara seperti Maya. Ia menyebut Seno sebagai teman lama dan memperingatkan agar mereka tidak mengubah lebih banyak kejadian.

Maya takut masa depan itu miliknya sendiri. Ia meminta Seno berhenti menjawab, tetapi ia juga tidak dapat mengabaikan pesan berikutnya tentang seorang anak hilang.''',
      ),
      NovelChapter(
        title: 'Anak di Terminal',
        content: '''Mereka mencari anak itu di terminal dan menemukannya sebelum naik bus yang salah. Orang tuanya berterima kasih, sementara Maya merasa lega telah mendengarkan.

Di rekaman malam itu, suara Maya berkata bahwa mereka menyelamatkan anak itu tetapi membuat seseorang lain kehilangan pekerjaan.''',
      ),
      NovelChapter(
        title: 'Harga Perubahan',
        content: '''Seno menemukan bahwa pengemudi bus yang tertahan kehilangan jadwal penting dan dipecat. Ia sadar peringatan yang tepat tetap dapat menciptakan akibat tak terduga.

Maya mengusulkan mencatat setiap perubahan dan dampaknya. Mereka tidak akan mengubah apa pun sebelum mengetahui siapa yang akan terkena.''',
      ),
      NovelChapter(
        title: 'Studio yang Kosong',
        content: '''Siaran memberi koordinat sebuah studio tua yang telah ditutup. Di dalam, mereka menemukan pemancar serupa dengan alat Seno, tetapi semua komponennya mati.

Pada dinding tertulis tanggal setahun ke depan. Maya menemukan foto dirinya sebagai penyiar, berdiri di samping Seno yang jauh lebih tua.''',
      ),
      NovelChapter(
        title: 'Rekaman Kedua',
        content: '''Kaset lama berisi pesan yang direkam oleh Maya masa depan. Ia menjelaskan bahwa sebuah badai besar akan merusak menara pemancar dan memutus komunikasi kota.

Pesan itu meminta mereka mengumpulkan data cuaca, bukan langsung mengevakuasi seluruh wilayah. Seno dan Maya mulai bekerja sama dengan petugas setempat.''',
      ),
      NovelChapter(
        title: 'Badai yang Berubah',
        content: '''Mereka menyebarkan informasi cuaca dan membantu warga memperkuat rumah. Badai datang lebih cepat dari ramalan, tetapi tidak sebesar yang diperkirakan.

Siaran masa depan menghilang beberapa malam. Seno khawatir mereka telah memutus jalur waktu, sementara Maya percaya radio hanya kehilangan daya.''',
      ),
      NovelChapter(
        title: 'Panggilan Tanpa Jawaban',
        content: '''Seno memperbaiki pemancar, tetapi tak ada suara yang kembali. Ia mulai mengandalkan sumber resmi dan tim relawan yang dibentuk Maya.

Saat hujan membesar, mereka menyelamatkan arsip kota dari ruang bawah tanah. Dalam kotak dokumen terdapat rancangan menara radio yang belum pernah dibangun.''',
      ),
      NovelChapter(
        title: 'Menara di Bukit',
        content: '''Rancangan itu menunjukkan lokasi menara cadangan di bukit. Pemerintah kota menyetujui perbaikan, tetapi anggaran dan waktu sangat terbatas.

Seno mengajak teknisi lama, sedangkan Maya mengumpulkan relawan. Mereka bekerja siang malam, menyadari siaran masa depan mungkin tidak lagi diperlukan.''',
      ),
      NovelChapter(
        title: 'Pesan Terakhir',
        content: '''Radio kembali menyala saat badai mencapai kota. Suara Maya masa depan berkata bahwa menara utama akan runtuh dan meminta Seno tetap tinggal di studio.

Maya sekarang menolak menuruti pesan tanpa penjelasan. Ia memeriksa jalur evakuasi dan menemukan studio berada di area yang akan terkena longsor.''',
      ),
      NovelChapter(
        title: 'Keputusan Sendiri',
        content: '''Seno mematikan pemancar dan membantu Maya mengevakuasi warga. Mereka memilih percaya pada data dan pengalaman, bukan suara yang tak dapat mereka pastikan.

Longsor menghancurkan studio lama, tetapi semua orang berhasil keluar. Setelah listrik pulih, siaran masa depan tidak terdengar lagi.''',
      ),
      NovelChapter(
        title: 'Hening di Udara',
        content: '''Kota menilai radio mereka berjasa dalam membantu evakuasi. Seno dan Maya memulai siaran dari menara cadangan, membahas informasi yang telah diverifikasi.

Mereka menyimpan pemancar aneh sebagai bukti, tanpa mencoba menggunakannya. Namun setiap malam, Seno tetap memeriksa frekuensi sebelum menutup studio.''',
      ),
      NovelChapter(
        title: 'Satu Tahun Kemudian',
        content: '''Setahun berlalu tanpa pesan dari masa depan. Maya menjadi pembawa acara tetap, sementara Seno mengajar teknisi muda memperbaiki alat.

Mereka mendengar kembali frekuensi asing tepat pada malam peringatan badai. Kali ini, suara yang muncul adalah suara Seno sendiri.''',
      ),
      NovelChapter(
        title: 'Suara Seno',
        content: '''Seno masa depan berkata bahwa ia baik-baik saja dan meminta mereka tidak mencari tahu bagaimana pesan itu terkirim. Ia hanya ingin memastikan Maya mendengar satu hal: pilih hidupmu sendiri.

Maya tertawa saat mendengar kalimat itu. Seno menyadari masa depan tidak meminta mereka menyelamatkan seseorang, hanya mengingatkan agar mereka tetap memilih.''',
      ),
      NovelChapter(
        title: 'Arsip Frekuensi',
        content: '''Mereka menyimpan rekaman terakhir dalam arsip stasiun dan menulis semua kejadian dengan jujur. Tidak ada bukti kuat bahwa suara itu benar-benar berasal dari masa depan.

Maya berkata ketidakpastian tidak menghapus keberanian mereka mengambil keputusan. Seno setuju bahwa radio sebaiknya menjadi alat untuk mendengar orang yang hidup sekarang.''',
      ),
      NovelChapter(
        title: 'Siaran untuk Hari Ini',
        content: '''Seno dan Maya mengadakan program tentang cerita warga setelah badai. Para pendengar berbagi informasi yang membantu lingkungan mereka, bukan ramalan yang tak pasti.

Frekuensi asing kadang berdesis, tetapi mereka tidak lagi menunggu pesan. Mereka mengisi udara dengan suara nyata dan tindakan yang dapat dipilih bersama.''',
      ),
      NovelChapter(
        title: 'Masa Depan Terbuka',
        content: '''Pada akhir siaran, Maya dan Seno berjalan pulang melewati kota yang mulai pulih. Mereka tidak tahu bagaimana hidup setahun lagi, dan untuk pertama kalinya itu tidak menakutkan.

Radio tetap menyala di studio, siap menangkap suara siapa pun yang membutuhkan. Masa depan bukan pesan yang harus dituruti, melainkan sesuatu yang dibangun dari pilihan hari ini.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Rumah Nomor Tujuh',
    author: 'Tania Puspa',
    genre: 'Misteri • Keluarga',
    synopsis: 'Arsiparis muda mewarisi rumah keluarga yang tak tercatat di peta kampung. Setiap kamar menyimpan petunjuk tentang hilangnya seorang anak dan rahasia yang dijaga tiga generasi.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Alamat yang Hilang',
        content: '''Dara menerima kunci rumah dari bibinya, tetapi alamatnya tidak ditemukan di peta. Para tetangga hanya menunjuk gang buntu dan berkata rumah nomor tujuh sudah lama kosong.

Di ujung gang, Dara menemukan pintu kayu dengan angka tujuh terukir terbalik. Kunci itu pas, dan dari dalam terdengar jam berdetak.''',
      ),
      NovelChapter(
        title: 'Tujuh Kamar',
        content: '''Rumah itu memiliki tujuh kamar, meski dari luar tampak terlalu kecil. Setiap pintu dikunci berbeda dan diberi nama anggota keluarga yang tidak pernah Dara temui.

Di meja ruang tengah, ia menemukan foto anak kecil tanpa nama. Bagian belakangnya mencatat tanggal yang sama dengan hilangnya sepupunya, Rafi.''',
      ),
      NovelChapter(
        title: 'Kamar Ibu',
        content: '''Kamar pertama milik ibu Dara berisi buku harian yang berhenti pada tahun Rafi menghilang. Ibunya menulis bahwa ia mendengar langkah kecil di loteng setelah semua orang tidur.

Dara menghubungi ibunya, tetapi panggilan terputus setiap kali ia menyebut nama Rafi. Ia memutuskan mengumpulkan bukti sebelum menanyakan lebih jauh.''',
      ),
      NovelChapter(
        title: 'Tetangga Sebelah',
        content: '''Pak Jaya, tetangga lama, mengaku keluarga Dara pernah menyembunyikan seseorang di rumah. Ia tidak tahu apakah itu Rafi atau anak lain yang ditemukan saat banjir.

Ia memberikan potongan surat kabar tentang pencarian anak hilang. Nama pada berita sengaja ditutup tinta.''',
      ),
      NovelChapter(
        title: 'Suara dari Loteng',
        content: '''Malamnya, Dara mendengar benda jatuh di loteng. Ia menemukan jejak kaki kecil di debu, berakhir di depan lemari yang tak memiliki pintu belakang.

Di dalam lemari ada tangga sempit menuju ruang rahasia. Sebuah gambar anak-anak menunjukkan tujuh rumah berjajar, padahal gang itu hanya punya enam.''',
      ),
      NovelChapter(
        title: 'Kamar Kedua',
        content: '''Kamar kedua menyimpan barang-barang sekolah dan buku latihan dengan tulisan berbeda. Nama Rafi muncul pada halaman terakhir, ditulis berkali-kali hingga kertas hampir robek.

Dara menemukan nomor sekolah lama dan meminta arsip murid. Petugas mengingat keluarga itu, tetapi catatan Rafi hilang dari daftar resmi.''',
      ),
      NovelChapter(
        title: 'Catatan Hujan',
        content: '''Buku harian bibinya mencatat banjir besar pada malam Rafi menghilang. Keluarga mengungsi ke rumah nomor tujuh, namun satu halaman tentang setelah banjir disobek.

Dara mencari bagian yang hilang di sela lantai. Ia menemukan potongan kertas bertuliskan: kami mendengar ketukan dari kamar yang tidak pernah dibangun.''',
      ),
      NovelChapter(
        title: 'Denah Lama',
        content: '''Arsip kota menyimpan denah sebelum gang direnovasi. Rumah nomor tujuh ternyata pernah menjadi panti sementara untuk anak-anak korban banjir.

Dara menemukan nama pengurusnya, seorang perempuan bernama Lastri. Di alamat terakhir Lastri, ia mendapat foto yang memperlihatkan Rafi berdiri bersama seorang anak lain.''',
      ),
      NovelChapter(
        title: 'Anak dalam Foto',
        content: '''Anak kedua dalam foto adalah Bima, yang kini menjadi pemilik toko di dekat gang. Ia mengingat Rafi sebagai teman yang tinggal beberapa bulan di rumah keluarga Dara.

Bima berkata Rafi tidak hilang; ia dibawa kerabat jauh setelah banjir. Keluarga Dara merahasiakannya karena pertengkaran tentang hak asuh.''',
      ),
      NovelChapter(
        title: 'Kamar Ketiga',
        content: '''Kamar ketiga berisi koper lama dengan nama Bima, bukan anggota keluarga. Di dalamnya ada surat-surat yang menunjukkan ia sempat tinggal di rumah nomor tujuh bersama Rafi.

Bima mengaku keluarganya mengasuh Rafi, tetapi ia tidak tahu mengapa semua orang menyebut anak itu hilang. Ia bersedia membantu Dara mencari jawabannya.''',
      ),
      NovelChapter(
        title: 'Surat yang Disimpan',
        content: '''Mereka menemukan surat dari ibu Rafi yang meminta keluarga Dara tidak mengungkap lokasi anaknya selama proses hukum berjalan. Surat itu disimpan setelah masalah selesai, tetapi tak pernah dibuka kembali.

Dara mulai memahami bahwa rumah itu bukan tempat menyembunyikan kejahatan, melainkan tempat keluarga mengambil keputusan dalam kepanikan.''',
      ),
      NovelChapter(
        title: 'Perjalanan ke Selatan',
        content: '''Alamat baru Rafi berada di kota selatan. Dara dan Bima pergi bersama, membawa foto dan surat sebagai bukti hubungan keluarga.

Di perjalanan, Bima mengaku pernah merasa dilupakan karena semua perhatian tertuju pada Rafi. Ia ingin membantu tanpa menghapus rasa sakitnya sendiri.''',
      ),
      NovelChapter(
        title: 'Rafi yang Dewasa',
        content: '''Rafi kini bekerja sebagai guru dan menyambut mereka dengan bingung. Ia mengingat banjir, tetapi tidak tahu keluarga Dara sempat mencari atau menunggunya.

Dara menunjukkan foto masa kecil. Rafi tertawa kecil melihat rambutnya, lalu bertanya mengapa mereka baru datang setelah bertahun-tahun.''',
      ),
      NovelChapter(
        title: 'Kebenaran Keluarga',
        content: '''Dara menceritakan surat dan keputusan keluarga. Rafi marah karena ia tumbuh dengan kisah bahwa orang tuanya meninggalkannya tanpa jejak.

Bima mengakui ia dulu merasa lega ketika Rafi pergi, lalu menyesal karena tidak berusaha menghubunginya. Rafi meminta waktu untuk menerima semuanya.''',
      ),
      NovelChapter(
        title: 'Kamar Keempat',
        content: '''Setelah kembali, Dara membuka kamar keempat yang milik kakeknya. Di dalamnya terdapat berkas pengasuhan resmi yang membuktikan Rafi tidak pernah diculik.

Berkas itu menjelaskan bahwa keputusan dibuat untuk melindungi anak saat banjir. Nenek Dara menyimpan semuanya, berharap suatu hari keluarga siap membaca bersama.''',
      ),
      NovelChapter(
        title: 'Pulang ke Gang',
        content: '''Rafi setuju mengunjungi rumah nomor tujuh. Ia berhenti lama di depan pintu, lalu mengenali tanda tinggi badannya di kusen yang masih tersisa.

Dara tidak meminta ia memaafkan siapa pun. Mereka berjalan ke kamar rahasia bersama, membiarkan Rafi memilih apa yang ingin ia lihat.''',
      ),
      NovelChapter(
        title: 'Ketukan Terakhir',
        content: '''Ketukan dari loteng kembali terdengar, tetapi kali ini Rafi mengenali bunyinya sebagai pipa lama yang memuai. Rahasia rumah berubah menjadi sesuatu yang dapat dijelaskan.

Ia tertawa lega dan membantu memperbaiki pipa. Keluarga yang berkumpul mulai berbicara tentang banjir tanpa mengubahnya menjadi kisah hantu.''',
      ),
      NovelChapter(
        title: 'Pertemuan Keluarga',
        content: '''Dara mengundang keluarga dan tetangga untuk membaca surat-surat lama. Setiap orang menceritakan bagian yang mereka ingat, termasuk rasa takut dan kesalahan mereka.

Rafi mendengarkan tanpa harus langsung memaafkan. Ia meminta salinan arsip agar kisahnya tidak lagi dihapus dari sejarah keluarga.''',
      ),
      NovelChapter(
        title: 'Rumah Dibuka',
        content: '''Rumah nomor tujuh dibersihkan dan dijadikan ruang arsip kampung. Foto, denah, dan cerita para penyintas banjir ditempatkan di tujuh kamar.

Dara dan Bima membuat katalog agar setiap nama dapat ditemukan. Rafi menyumbangkan buku-buku sekolah yang dulu ia tinggalkan.''',
      ),
      NovelChapter(
        title: 'Alamat Baru',
        content: '''Rafi kembali ke kotanya, tetapi berjanji mengunjungi gang setiap bulan. Ia dan Bima mulai membangun persahabatan baru, perlahan dan tanpa menuntut masa lalu dihapus.

Dara menambahkan rumah nomor tujuh ke peta resmi. Kini alamat itu tidak lagi hilang; siapa pun dapat menemukannya dan mengetahui cerita yang tersimpan di dalamnya.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Lorong Ketiga Belas',
    author: 'Bagas Wiratama',
    genre: 'Horor • Misteri',
    synopsis: 'Petugas malam rumah sakit menemukan lorong yang tidak tercantum di denah. Ia menyelidiki asal suara panggilan dari sana sebelum lorong itu mulai muncul di setiap lantai.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Panggilan Malam',
        content: '''Reno bekerja sebagai petugas malam di rumah sakit tua. Pada pukul satu lewat tiga belas, pengeras suara memanggil pasien dari lorong yang tidak ada di denah.

Ia memeriksa semua bangsal dan menemukan pintu baru di ujung tangga. Di atasnya tertulis angka 13, meski rumah sakit hanya memiliki dua belas lantai.''',
      ),
      NovelChapter(
        title: 'Pintu Terkunci',
        content: '''Pintu itu tidak memiliki gagang dari luar. Reno mendengar langkah kaki di baliknya dan melaporkan kejadian kepada kepala jaga, yang menyuruhnya tidak membicarakannya.

Keesokan malam, pasien bernama Nita meminta pulang karena melihat lorong yang sama dalam mimpinya. Ia belum pernah mendengar kisah angka tiga belas.''',
      ),
      NovelChapter(
        title: 'Denah Lama',
        content: '''Reno mencari denah asli di ruang arsip. Gedung rumah sakit dibangun di atas klinik lama yang pernah mengalami kebakaran, dan satu sayapnya tidak pernah dibuka kembali.

Di pinggir denah ada tanda lorong sempit tanpa nomor. Nama arsiteknya dicoret, diganti tulisan tangan: jangan bangun pintu kedua.''',
      ),
      NovelChapter(
        title: 'Perawat Pensiun',
        content: '''Perawat pensiun bernama Bu Ratih mengaku pernah bekerja saat kebakaran. Ia berkata tidak ada lorong ketiga belas, hanya ruang penyimpanan yang menjadi jalan evakuasi.

Namun setiap malam, suara pengeras menyebut nama pasien yang sudah dipindahkan. Bu Ratih meminta Reno mencari daftar lama sebelum mengundang siapa pun masuk.''',
      ),
      NovelChapter(
        title: 'Nama di Papan',
        content: '''Papan pengumuman menampilkan daftar pasien baru, tetapi satu nama muncul tanpa nomor kamar. Reno mencari orang itu dan menemukan ranjang kosong dengan selimut basah.

Nita berkata ia mendengar seseorang menangis di lorong dalam mimpinya. Reno mencatat nama tersebut dan melihat tintanya luntur sendiri.''',
      ),
      NovelChapter(
        title: 'Bangsal yang Berpindah',
        content: '''Reno masuk ke lorong saat alarm kebakaran palsu berbunyi. Pintu terbuka ke bangsal kosong yang perabotnya berasal dari puluhan tahun lalu.

Di ujung ruangan, sebuah telepon berdering. Suara di seberang menyebut nomor kamar tempat kebakaran dulu bermula.''',
      ),
      NovelChapter(
        title: 'Catatan Kebakaran',
        content: '''Arsip menyebut seorang pasien anak hilang saat kebakaran, tetapi tidak mencatat namanya. Bu Ratih mengingat anak itu bernama Sari dan keluarganya menunggu di luar.

Rumah sakit mengumumkan evakuasi selesai sebelum memastikan semua pasien keluar. Reno menyadari ada orang yang sengaja menutup laporan.''',
      ),
      NovelChapter(
        title: 'Malam Nita',
        content: '''Nita demam dan mulai menyebut nama Sari dalam tidur. Dokter menjelaskan ia pernah kehilangan adik, tetapi mengira kejadian itu tidak berkaitan dengan rumah sakit.

Reno meminta Bu Ratih datang. Saat ia tiba, lorong ketiga belas muncul di luar kamar Nita.''',
      ),
      NovelChapter(
        title: 'Jalan Masuk',
        content: '''Bu Ratih mengaku pintu lorong muncul ketika seseorang mengingat pasien yang dilupakan. Ia tidak tahu apakah itu kenangan atau sesuatu yang lebih menakutkan.

Mereka masuk bersama untuk mencari daftar asli. Di dinding, nama-nama tertulis dengan kapur dan satu demi satu menghilang saat dibaca.''',
      ),
      NovelChapter(
        title: 'Ruang Penyimpanan',
        content: '''Mereka menemukan ruang penyimpanan yang dijelaskan denah. Kotak-kotak lama berisi barang pasien, termasuk gelang dengan nama Sari.

Saat Reno mengambilnya, lorong mulai memanjang. Bu Ratih mengenali suara alarm yang pernah terdengar pada malam kebakaran.''',
      ),
      NovelChapter(
        title: 'Alarm Lama',
        content: '''Alarm mengulang urutan bunyi dari puluhan tahun lalu. Bu Ratih mengingat pintu evakuasi yang dikunci agar api tidak menyebar, tanpa mengetahui seorang pasien tertinggal.

Ia mengakui pernah melihat Sari di dekat pintu dan tidak berani melawan perintah. Pengakuan itu membuat tulisan di dinding berhenti bergerak.''',
      ),
      NovelChapter(
        title: 'Pasien Ketiga Belas',
        content: '''Sari muncul di ujung lorong sebagai anak kecil yang meminta dipanggil keluarganya. Reno menjelaskan bahwa ia telah dewasa bila masih hidup, tetapi bayangan itu hanya menggeleng.

Nita tiba-tiba berdiri di belakang mereka. Ia mengingat nama adiknya yang hilang, dan menyadari Sari adalah saudara yang selama ini ia cari.''',
      ),
      NovelChapter(
        title: 'Pintu Keluar',
        content: '''Nita memegang gelang dan menyebut nama lengkap Sari. Lorong berhenti berubah, tetapi pintu keluar tertutup oleh dinding yang penuh catatan.

Reno menemukan tombol alarm asli di balik panel. Bu Ratih meminta mereka menyalakannya, meski itu akan membangunkan seluruh rumah sakit.''',
      ),
      NovelChapter(
        title: 'Suara untuk Semua',
        content: '''Reno menyalakan alarm dan pengeras suara. Seluruh staf berkumpul, mendengar nama Sari serta pasien lain yang tidak pernah masuk laporan.

Kepala jaga memerintahkan mereka berhenti, tetapi seorang dokter meminta semua orang mendengarkan. Untuk pertama kalinya, rumah sakit mengakui ada yang hilang.''',
      ),
      NovelChapter(
        title: 'Api Tanpa Panas',
        content: '''Cahaya merah memenuhi lorong tanpa membakar apa pun. Bayangan malam kebakaran terulang, memperlihatkan pintu yang dikunci dan seorang anak yang menunggu.

Bu Ratih meminta maaf. Sari menatapnya, lalu berbalik ke arah suara Nita yang memanggil nama saudara mereka.''',
      ),
      NovelChapter(
        title: 'Nama di Arsip',
        content: '''Reno menemukan buku pasien tersembunyi di belakang panel alarm. Nama Sari tercatat, bersama catatan bahwa ia dipindahkan sebelum evakuasi selesai, tetapi tujuan pemindahannya kosong.

Keluarga Nita mendapat bukti bahwa pencarian mereka bukan kesalahan ingatan. Rumah sakit berjanji membuka penyelidikan independen.''',
      ),
      NovelChapter(
        title: 'Lorong yang Menyempit',
        content: '''Saat nama-nama dicatat ulang, lorong semakin pendek. Setiap pasien yang diakui menghilangkan satu pintu, sampai hanya tinggal pintu keluar.

Nita mengucapkan selamat tinggal kepada bayangan Sari. Ia tidak tahu apa yang terjadi pada adiknya, tetapi ia tidak lagi mencari melalui mimpi.''',
      ),
      NovelChapter(
        title: 'Kesaksian Bu Ratih',
        content: '''Bu Ratih memberikan kesaksian resmi tentang kebakaran. Ia tidak membenarkan keputusannya dan menerima pemeriksaan atas tindakan yang dahulu ia sembunyikan.

Reno menemani Nita membaca laporan, memastikan semua nama tercatat. Rumah sakit memasang plakat untuk pasien yang pernah hilang dalam catatan.''',
      ),
      NovelChapter(
        title: 'Pintu Nomor Dua Belas',
        content: '''Pintu angka tiga belas lenyap dan muncul kembali pintu biasa menuju tangga. Petugas memeriksa bangunan, menemukan celah dinding lama, tetapi tak ada lorong di baliknya.

Nita pulang membawa salinan gelang Sari. Reno kembali bertugas, kini memastikan setiap pasien masuk dan keluar tercatat jelas.''',
      ),
      NovelChapter(
        title: 'Jaga Malam',
        content: '''Beberapa bulan berlalu tanpa panggilan aneh. Rumah sakit memperbarui prosedur evakuasi dan membuka arsip lama bagi keluarga pasien.

Pada pukul satu lewat tiga belas, pengeras suara hanya mengumumkan jadwal pemeriksaan. Reno tetap mendengarkan dengan saksama, bukan karena takut, tetapi agar tak ada nama yang terlupakan lagi.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Detektif Kucing Kampung',
    author: 'Siska Paramita',
    genre: 'Misteri • Komedi',
    synopsis: 'Kucing kampung bernama Moka selalu pulang membawa benda dari kasus-kasus kecil di lingkungan. Pemiliknya, seorang anak yang gemar mengamati, belajar menyatukan petunjuk dan mendamaikan tetangga.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Kunci di Kalung Moka',
        content: '''Moka pulang membawa kunci kecil yang terikat pita merah di kalungnya. Naya mengenali pita itu milik Bu Sari, pemilik warung yang kehilangan kotak uang.

Naya tidak langsung menuduh kucingnya mencuri. Ia mengajak Moka kembali ke gang dan memperhatikan ke mana kunci itu menuntunnya.''',
      ),
      NovelChapter(
        title: 'Warung yang Terkunci',
        content: '''Bu Sari berkata kotak uang hilang saat warung ramai. Pintu belakang terkunci, tetapi jendela kecil terbuka karena angin.

Moka menyelinap ke rak tepung dan mengais sebuah lubang. Di sana Naya menemukan uang yang jatuh, bukan kotak yang dicuri.''',
      ),
      NovelChapter(
        title: 'Jejak Tepung',
        content: '''Jejak tepung membentuk garis dari jendela ke rak. Anak kucing tetangga, Putih, masuk saat hujan dan menjatuhkan kotak ketika mengejar tikus.

Bu Sari lega, tetapi malu sempat mencurigai pelanggan. Naya mengembalikan uang dan meminta semua orang lebih berhati-hati sebelum menuduh.''',
      ),
      NovelChapter(
        title: 'Sepeda Biru',
        content: '''Moka membawa bel sepeda biru ke halaman Naya. Sepeda Pak Danu hilang dari teras, dan warga mulai mencurigai anak-anak yang bermain sore.

Naya mengikuti Moka ke kebun kosong. Sepeda itu tersandar di sana dengan rantai terlepas dan roda depan tertutup daun.''',
      ),
      NovelChapter(
        title: 'Rantai yang Longgar',
        content: '''Pak Danu mengingat sepeda diparkir di jalan miring. Rantai lepas saat sepeda bergerak sendiri, lalu anak-anak mendorongnya ke kebun agar tidak menghalangi jalan.

Mereka memperbaiki rantai bersama. Pak Danu meminta maaf karena menuduh anak-anak tanpa bertanya.''',
      ),
      NovelChapter(
        title: 'Kue yang Hilang',
        content: '''Kotak kue untuk acara RT menghilang dari meja balai warga. Moka muncul dengan remah di kumis dan sebuah kartu nomor pesanan.

Naya memeriksa daftar pengantar dan menemukan nama yang tertukar. Kue itu ternyata dibawa ke rumah tetangga yang sedang sakit.''',
      ),
      NovelChapter(
        title: 'Peta Gang',
        content: '''Naya menggambar peta gang agar Moka tidak tersesat. Ia menandai warung, kebun, dan rumah-rumah yang sering didatangi kucing.

Di peta, Moka selalu berhenti di rumah kosong. Dari jendela, Naya melihat surat-surat menumpuk dan merasa ada yang perlu diperiksa.''',
      ),
      NovelChapter(
        title: 'Rumah Pak Hasan',
        content: '''Pak Hasan tidak keluar rumah selama beberapa hari. Warga mengira ia pergi, tetapi Moka terus duduk di depan pintunya.

Naya meminta ibunya mengetuk. Pak Hasan sedang demam dan teleponnya mati; tetangga segera membawakan makanan serta meminta bantuan medis.''',
      ),
      NovelChapter(
        title: 'Buku Catatan Lama',
        content: '''Setelah pulih, Pak Hasan memperlihatkan buku catatan tentang sejarah gang. Ia kehilangan beberapa halaman yang berisi nama pendiri taman kecil.

Moka membawa selembar kertas ke halaman Naya. Tulisan di sana cocok dengan catatan Pak Hasan, terselip di bawah pot bunga.''',
      ),
      NovelChapter(
        title: 'Taman yang Terlupakan',
        content: '''Warga membersihkan taman yang tertutup semak. Mereka menemukan papan nama lama dan foto anak-anak yang pernah menanam pohon.

Naya mengenali neneknya dalam foto. Bu Sari teringat bahwa nenek Naya mengumpulkan uang untuk membeli bibit, tetapi bukti sumbangannya hilang.''',
      ),
      NovelChapter(
        title: 'Uang di Kaleng',
        content: '''Moka menggali tanah di dekat bangku dan menemukan kaleng berkarat berisi kuitansi. Naya meminta orang dewasa membukanya agar tidak ada yang terluka.

Kuitansi menunjukkan seluruh sumbangan digunakan membeli bibit dan cat. Warga akhirnya memahami mengapa taman itu dibangun, bukan mengira ada uang yang diselewengkan.''',
      ),
      NovelChapter(
        title: 'Kamera Pak Pos',
        content: '''Kamera tua Pak Pos tertinggal di balai warga. Moka membawa tali kameranya ke rumah Naya dan duduk menghadap rak.

Foto-foto di kartu memori memperlihatkan seseorang memindahkan papan taman agar tidak rusak saat renovasi. Warga yang melakukannya adalah Pak Danu, tetapi ia lupa memberi tahu siapa pun.''',
      ),
      NovelChapter(
        title: 'Kabar yang Terlambat',
        content: '''Pak Danu mengaku menyimpan papan itu di gudang karena khawatir akan dibuang. Ia malu mengaku setelah semua orang mulai saling menuduh.

Naya mengajak warga memeriksa gudang bersama. Papan ditemukan utuh, dan kesalahpahaman selesai tanpa ada yang dipermalukan.''',
      ),
      NovelChapter(
        title: 'Moka Menghilang',
        content: '''Moka tidak pulang saat malam tiba. Naya mengikuti jejak bulu di dekat taman dan menemukan kalungnya tersangkut di pagar.

Warga membagi pencarian, membawa senter dan makanan kesukaan Moka. Bu Sari menemukan suara kecil dari saluran air yang tertutup daun.''',
      ),
      NovelChapter(
        title: 'Saluran Air',
        content: '''Moka terjebak di balik daun dan ranting, tetapi tidak terluka. Orang dewasa membersihkan saluran agar hujan berikutnya tidak membuat air meluap.

Naya sadar kucing itu sering menemukan masalah karena menjelajahi tempat yang orang lain abaikan.''',
      ),
      NovelChapter(
        title: 'Pesta Taman',
        content: '''Warga mengadakan pesta kecil setelah taman dibersihkan. Pak Hasan membacakan catatannya, sementara anak-anak menanam bibit baru.

Naya memasang peta gang di papan informasi, lengkap dengan nomor darurat dan jadwal kerja bakti. Moka duduk di tengah meja seolah menjadi ketua penyelidikan.''',
      ),
      NovelChapter(
        title: 'Surat untuk Nenek',
        content: '''Di antara halaman buku Pak Hasan, Naya menemukan surat neneknya yang berterima kasih kepada semua tetangga. Ia membacanya di depan warga.

Bu Sari menangis kecil dan mengingat persahabatan lama mereka. Pesta berubah menjadi malam berbagi cerita, tanpa ada yang terburu-buru pulang.''',
      ),
      NovelChapter(
        title: 'Kasus Terakhir',
        content: '''Keesokan harinya, seekor anak kucing ditemukan di teras sekolah tanpa pemilik. Naya memeriksa kalung dan bertanya kepada warga sebelum membuat kesimpulan.

Anak itu milik penjaga sekolah yang sedang mencari dari rumah ke rumah. Moka mengawasinya sampai mereka kembali bersama.''',
      ),
      NovelChapter(
        title: 'Klub Pengamat Gang',
        content: '''Naya membentuk klub kecil untuk mengamati lingkungan dan membantu tetangga. Mereka belajar mencatat fakta, memeriksa sumber, dan meminta izin sebelum masuk ke halaman orang.

Moka menjadi maskot klub. Setiap petunjuk baru diperiksa bersama, agar rasa penasaran tidak berubah menjadi tuduhan.''',
      ),
      NovelChapter(
        title: 'Detektif Tetangga',
        content: '''Gang kembali tenang, tetapi warga kini lebih cepat bertanya dan saling menolong. Peta Naya dipenuhi catatan baru tentang taman, saluran air, dan tempat Moka beristirahat.

Moka membawa sehelai pita lain ke rumah. Naya tertawa dan berkata kasus berikutnya harus menunggu setelah sarapan.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Arsiparis Bintang',
    author: 'Galih Pradana',
    genre: 'Fiksi Ilmiah • Petualangan',
    synopsis: 'Arsiparis kapal antariksa menemukan bintang yang hilang dari seluruh peta. Bersama kru kecil, ia menyelidiki siapa yang menghapus sebuah peradaban dari catatan galaksi.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Bintang Kosong',
        content: '''Pada giliran malam, arsiparis Sena menemukan ruang kosong di peta bintang. Sistem menyatakan wilayah itu tidak pernah dihuni, meski log lama mencatat kapal pernah singgah.

Ia mengirim koordinat kepada kapten. Jawaban sistem berubah menjadi peringatan: data tersebut tidak boleh dibuka.''',
      ),
      NovelChapter(
        title: 'Log yang Hilang',
        content: '''Sena mencari salinan log pada penyimpanan luar jaringan. Semua catatan perjalanan ke wilayah itu telah dihapus, tetapi daftar kru mencantumkan satu nama yang tidak dikenali.

Nama itu muncul pada foto awak kapal tua. Seorang teknisi bernama Ivo mengaku pernah mendengar lagu dari sistem navigasi saat melintas di sana.''',
      ),
      NovelChapter(
        title: 'Kapal Berangkat',
        content: '''Kapten Rumi mengubah rute dengan alasan pemeriksaan mesin. Kru menuju koordinat kosong tanpa memberi tahu pusat kendali.

Semakin dekat mereka, jam kapal kehilangan beberapa detik. Sena menyimpan salinan semua data secara manual agar catatan tidak lenyap lagi.''',
      ),
      NovelChapter(
        title: 'Sinyal Musik',
        content: '''Sinyal lemah terdengar seperti melodi tiga nada. Ivo mengenali pola itu sebagai salam navigasi dari peradaban yang sudah lama dianggap punah.

Mereka membalas dengan nada yang sama. Sebuah titik cahaya menyala di layar, menunjukkan planet yang tak tercatat.''',
      ),
      NovelChapter(
        title: 'Planet Tanpa Nama',
        content: '''Kapal mendarat di dataran luas dengan kota-kota kosong yang masih memiliki lampu. Tidak ada tanda perang, hanya meja makan yang ditinggalkan di tengah kegiatan.

Sena menemukan arsip batu berisi nama penduduk. Saat ia membacanya, suara-suara samar memenuhi helmnya.''',
      ),
      NovelChapter(
        title: 'Penerjemah Tua',
        content: '''Sistem kapal tak mampu menerjemahkan tulisan, tetapi lencana lama milik kru memancarkan pola yang sama. Sena menghubungkan lencana itu ke arsip batu.

Rekaman seorang penjaga muncul, menjelaskan bahwa kota dikosongkan untuk menghindari penguasa galaksi yang ingin menguasai sumber energi mereka.''',
      ),
      NovelChapter(
        title: 'Catatan Rumi',
        content: '''Kapten Rumi mengungkap bahwa keluarganya pernah bekerja untuk badan pemetaan galaksi. Ia tahu ada wilayah yang sengaja dihapus, tetapi tidak mengetahui seluruh alasan.

Sena menuduhnya menutupi kebenaran. Rumi menyerahkan kunci arsip pribadinya dan meminta Sena memutuskan apa yang pantas dicatat.''',
      ),
      NovelChapter(
        title: 'Perpustakaan Bawah Tanah',
        content: '''Mereka menemukan perpustakaan di bawah alun-alun. Buku-bukunya memuat peta jalur pengungsian dan pesan untuk generasi yang datang setelahnya.

Salah satu pesan menyebut nama anak yang ada pada foto awak kapal. Ia adalah leluhur Ivo, yang membantu warga pergi dengan selamat.''',
      ),
      NovelChapter(
        title: 'Kru yang Terlupakan',
        content: '''Ivo membaca catatan bahwa leluhurnya mengantar warga ke planet lain, lalu menghapus jalurnya agar penjajah tak mengikuti. Ia mengira keluarganya hanya teknisi biasa.

Ia memilih membantu mengembalikan nama-nama kru di arsip kapal. Sena berkata cerita itu harus dicatat bersama alasan penghapusan, bukan hanya sebagai pahlawan.''',
      ),
      NovelChapter(
        title: 'Panggilan dari Pusat',
        content: '''Pusat kendali memerintahkan mereka meninggalkan planet dan menghapus semua data. Rumi menunda jawaban, sementara Sena mencari bukti bahwa peradaban tersebut masih hidup di tempat lain.

Di arsip ditemukan sinyal berulang dari sistem bulan. Mereka memutuskan memeriksanya sebelum melaporkan keberadaan planet.''',
      ),
      NovelChapter(
        title: 'Bulan yang Menjawab',
        content: '''Di bulan, mereka menemukan pemukiman bawah tanah dengan penerangan hemat. Penduduknya mengetahui kota asal mereka telah hilang dari peta, tetapi sengaja menjaga jarak.

Pemimpin mereka, Ema, meminta kru membuktikan bahwa mereka bukan bagian dari badan pemetaan. Sena menunjukkan catatan yang belum diubah dan menawarkan kendali atas arsip mereka.''',
      ),
      NovelChapter(
        title: 'Perjanjian Arsip',
        content: '''Ema mengizinkan Sena menyalin sejarah dengan syarat warga dapat mengoreksi dan menghapus bagian yang membahayakan mereka. Sena setuju menambahkan hak itu ke sistem.

Ivo menemukan daftar keluarga yang selamat. Ia tidak memaksa mereka menghubungi kerabatnya; ia hanya menyampaikan pesan bahwa kisah para pendahulu telah ditemukan.''',
      ),
      NovelChapter(
        title: 'Pengejar',
        content: '''Sebuah kapal dari pusat tiba di orbit dan mengunci komunikasi. Kaptennya menuduh Rumi mencuri data rahasia.

Rumi meminta Ema menyembunyikan pemukiman, sementara Sena menyiarkan bukti penghapusan peta ke saluran umum. Kru harus bertahan cukup lama agar pesan diterima.''',
      ),
      NovelChapter(
        title: 'Arsip Terbuka',
        content: '''Sena mengunggah salinan catatan ke jaringan lintas kapal. Banyak arsiparis lain mengonfirmasi pernah melihat ruang kosong yang sama.

Kapal pengejar berhenti setelah perintah pusat dibatalkan. Kebenaran kini tersimpan pada banyak salinan, tidak lagi bergantung pada satu lembaga.''',
      ),
      NovelChapter(
        title: 'Nama-Nama Kembali',
        content: '''Warga bulan mengirim daftar nama yang boleh dipublikasikan. Sena menambahkan kota dan kru ke peta dengan keterangan bahwa sebagian informasi tetap dirahasiakan.

Ema memilih nama baru bagi planet itu: Avara, rumah yang menunggu untuk diingat. Ivo menuliskannya pada lencana keluarganya.''',
      ),
      NovelChapter(
        title: 'Pulang ke Kapal',
        content: '''Kru kembali ke kapal dengan arsip yang telah mendapat izin. Rumi meminta maaf karena menyembunyikan masa lalu keluarganya, dan Sena menerima tanpa menghapus rasa kecewa.

Mereka menyusun aturan baru: setiap peta menyimpan riwayat perubahan serta pihak yang menyetujuinya.''',
      ),
      NovelChapter(
        title: 'Sidang Pemetaan',
        content: '''Badan pemetaan mengadakan sidang terbuka setelah banyak kru mengirim keberatan. Sena menjelaskan bagaimana satu wilayah dapat dihapus tanpa jejak dan siapa yang terdampak.

Tidak semua pejabat mengakui kesalahan. Namun, mereka menyetujui audit independen terhadap catatan perjalanan lama.''',
      ),
      NovelChapter(
        title: 'Jalur Bintang',
        content: '''Audit menemukan jalur menuju banyak komunitas yang selama ini sengaja tidak dipetakan. Sena memastikan tiap wilayah dimintai izin sebelum ditambahkan.

Ivo dan Rumi mengawal kapal bantuan pertama. Peta galaksi bertambah, bukan karena wilayah baru ditemukan, tetapi karena orang-orangnya akhirnya memilih untuk terlihat.''',
      ),
      NovelChapter(
        title: 'Arsip Bersama',
        content: '''Sena membuat arsip yang dapat dikelola oleh setiap komunitas. Data penting dilindungi, sementara sejarah publik dapat dibaca dan diperbaiki bersama.

Ema mengirim rekaman suara warga Avara. Suara itu menggantikan titik kosong di peta dengan lagu tiga nada.''',
      ),
      NovelChapter(
        title: 'Peta yang Jujur',
        content: '''Kapal Sena melanjutkan perjalanan, mencatat bukan hanya planet tetapi juga batas pengetahuan mereka. Setiap ruang kosong diberi tanda bahwa mungkin ada cerita yang belum mendapat izin untuk dibagikan.

Di layar, Avara bersinar sebagai satu titik kecil di antara bintang. Sena memahami tugas arsiparis bukan menguasai ingatan, melainkan menjaganya agar tidak dihapus lagi.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Kontrak Tiga Musim',
    author: 'Citra Anggraini',
    genre: 'Romansa • Kerajaan',
    synopsis: 'Putri kerajaan dan kapten penjaga menyepakati pernikahan politik selama tiga musim. Ketika perjanjian itu mulai menyelamatkan rakyat, keduanya harus menentukan hubungan setelah kontrak berakhir.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Perjanjian di Musim Semi',
        content: '''Putri Amara menyetujui kontrak pernikahan tiga musim dengan Kapten Jendra demi menghentikan perang perbatasan. Mereka sepakat menjaga jarak dan membatalkan ikatan setelah panen.

Jendra meminta satu syarat: rakyat di wilayahnya tidak boleh dijadikan alat tawar. Amara menyetujuinya, meski para penasihat menganggapnya terlalu lunak.''',
      ),
      NovelChapter(
        title: 'Rumah Dua Lambang',
        content: '''Istana menyiapkan rumah dengan lambang kedua keluarga. Amara dan Jendra menempati kamar terpisah serta membuat jadwal agar kewajiban politik tidak menghapus ruang pribadi.

Para pelayan mulai bertaruh kapan mereka akan bertengkar. Keduanya justru menemukan kesepakatan mudah dalam mengelola dapur dan jadwal audiensi.''',
      ),
      NovelChapter(
        title: 'Surat Perbatasan',
        content: '''Laporan menyebut desa perbatasan kekurangan gandum. Jendra meminta pengiriman dibuka, sementara dewan ingin menunggu bukti kesetiaan.

Amara membaca daftar keluarga dan menyadari anak-anak akan kehabisan persediaan lebih dulu. Ia mengirim bantuan sebagai kebutuhan kemanusiaan, bukan hadiah politik.''',
      ),
      NovelChapter(
        title: 'Perjalanan Pertama',
        content: '''Mereka mengunjungi desa dengan pengawalan kecil. Warga menyambut Jendra, tetapi curiga pada Amara yang berasal dari ibu kota.

Seorang petani menunjukkan lumbung yang disita oleh pejabat lokal. Amara memerintahkan pemeriksaan dan meminta Jendra ikut menjadi saksi.''',
      ),
      NovelChapter(
        title: 'Tuduhan Istana',
        content: '''Dewan menuduh Jendra memanfaatkan pernikahan untuk memperluas pengaruh. Amara menyadari laporan dari desa sengaja ditahan sebelum sampai kepadanya.

Ia meminta bukti sebelum menuduh pejabat. Jendra menghargai kehati-hatiannya, meski ia tahu sikap itu membuat Amara berhadapan dengan keluarganya sendiri.''',
      ),
      NovelChapter(
        title: 'Musim Panen',
        content: '''Panen pertama gagal akibat saluran air rusak. Amara mengirim ahli irigasi dan meminta warga memilih prioritas perbaikan.

Jendra bekerja di ladang bersama mereka. Foto kapten berlumpur tersebar di ibu kota dan mengubah pandangan rakyat terhadap pernikahan mereka.''',
      ),
      NovelChapter(
        title: 'Kamar Peta',
        content: '''Amara menemukan peta rahasia yang menunjukkan jalur gandum dialihkan ke gudang pribadi. Jendra mengenali tanda tangan pejabat perbatasan, sahabat lamanya.

Ia meminta Amara tidak melindunginya bila bukti mengarah padanya. Mereka berjanji menyelidiki tanpa mengandalkan perasaan maupun prasangka.''',
      ),
      NovelChapter(
        title: 'Sahabat Lama',
        content: '''Pejabat itu, Varen, mengaku mengambil sebagian gandum untuk membayar penjaga yang mencegah serangan. Ia tidak mengantongi hasilnya, tetapi tidak memiliki izin.

Amara menawarkan audit terbuka dan pengembalian persediaan. Varen menerima, namun memberi tahu mereka bahwa ada pihak istana yang membiayai serangan.''',
      ),
      NovelChapter(
        title: 'Musim Panas',
        content: '''Musim kedua dimulai dengan keadaan lebih tenang. Amara dan Jendra harus menghadiri pesta kerajaan sebagai pasangan, meski kontrak mereka masih mengatur batas.

Saat tarian usai, Jendra bertanya apakah Amara pernah membayangkan memilih tanpa kewajiban. Ia menjawab bahwa pertanyaan itu belum punya tempat dalam kontrak.''',
      ),
      NovelChapter(
        title: 'Perjanjian Rahasia',
        content: '''Varen menemukan pembayaran untuk para penyerang berasal dari kas istana. Dewan mengancam akan membatalkan bantuan jika mereka mengungkapkannya.

Amara meminta catatan resmi dan mengundang perwakilan desa menyaksikan sidang. Jendra bersiap melindunginya tanpa mengambil alih keputusan.''',
      ),
      NovelChapter(
        title: 'Hari Sidang',
        content: '''Dalam sidang, Amara menunjukkan bukti pengalihan dana. Beberapa anggota dewan menyangkal, tetapi laporan warga cocok dengan tanggal pembayaran.

Raja menunda keputusan dan memerintahkan penyelidikan. Jendra berdiri di samping Amara, bukan sebagai pemilik suaranya, melainkan sebagai saksi.''',
      ),
      NovelChapter(
        title: 'Batas Kontrak',
        content: '''Jendra meminta agar mereka menambahkan klausul bahwa keduanya bebas pergi tanpa tuntutan setelah tiga musim. Amara setuju dan menandatangani perubahan itu.

Ia menyadari kebebasan membuat kedekatan mereka terasa lebih jujur, sekaligus lebih menakutkan. Mereka sepakat tidak membicarakan akhir sebelum waktunya.''',
      ),
      NovelChapter(
        title: 'Serangan di Jembatan',
        content: '''Rombongan bantuan diserang di jembatan. Jendra terluka saat melindungi warga, sementara Amara mengatur evakuasi dan meminta penjaga tidak mengejar penyerang.

Seorang penyerang tertangkap dan mengaku dibayar orang yang ingin perang berlanjut. Amara membawa kesaksiannya ke ibu kota meski perjalanan berisiko.''',
      ),
      NovelChapter(
        title: 'Nama di Segel',
        content: '''Segel pembayaran cocok dengan milik penasihat kerajaan. Raja meminta bukti tambahan sebelum bertindak, sebab tuduhan terhadap keluarga dekat dapat memecah istana.

Amara dan Jendra menemukan salinan perintah pada arsip perbatasan. Mereka sepakat menyerahkannya bersama, meski kontrak mereka hampir berakhir.''',
      ),
      NovelChapter(
        title: 'Musim Gugur',
        content: '''Penasihat ditahan untuk pemeriksaan dan jalur bantuan dibuka kembali. Warga mengirim hasil panen ke ibu kota sebagai tanda bahwa perbatasan ingin berdamai.

Amara dan Jendra mengadakan pertemuan terbuka untuk menentukan aturan perdagangan baru. Mereka tidak menggunakan pernikahan sebagai satu-satunya jaminan.''',
      ),
      NovelChapter(
        title: 'Tiga Musim',
        content: '''Musim ketiga hampir selesai. Amara membaca kontrak awal dan menyadari mereka telah memenuhi semua kewajiban, bahkan memperbaiki hal yang tidak pernah tertulis.

Jendra bertanya apakah ia ingin memperpanjang perjanjian. Amara meminta waktu agar jawabannya bukan sekadar ucapan terima kasih.''',
      ),
      NovelChapter(
        title: 'Pilihan Amara',
        content: '''Amara berbicara dengan rakyat dan keluarganya, memastikan ia dapat memerintah tanpa bergantung pada pernikahan. Ia memilih mempertahankan aliansi dengan perjanjian yang setara.

Jendra mendukungnya, tetapi tetap mempersiapkan diri pulang ke perbatasan. Mereka tidak menganggap cinta sebagai pengganti tanggung jawab.''',
      ),
      NovelChapter(
        title: 'Pilihan Jendra',
        content: '''Jendra menerima jabatan penghubung antara desa dan istana, bukan kembali menjadi kapten yang tinggal jauh. Ia meminta Amara menerima pilihannya tanpa merasa berutang.

Amara mengaku ingin mengenalnya di luar kontrak. Jendra setuju memulai lagi dengan janji kecil yang dapat mereka tepati.''',
      ),
      NovelChapter(
        title: 'Kontrak Berakhir',
        content: '''Pada hari terakhir musim, mereka membatalkan kontrak di hadapan saksi. Tidak ada hukuman atau paksaan; hanya dua tanda tangan yang menutup perjanjian lama.

Setelah sidang, Jendra mengajak Amara berjalan ke kebun. Ia menawarkan hubungan tanpa gelar, dan Amara menerima dengan syarat mereka tetap jujur.''',
      ),
      NovelChapter(
        title: 'Musim yang Dipilih',
        content: '''Setahun kemudian, perbatasan berdagang secara terbuka dan warga memilih wakil untuk dewan. Amara dan Jendra bekerja bersama tanpa kontrak yang mengatur perasaan mereka.

Mereka merayakan panen di desa, lalu berjalan pulang saat musim berganti. Kali ini, kebersamaan bukan kesepakatan politik, melainkan pilihan yang diperbarui setiap hari.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Penjelajah Laut Kaca',
    author: 'Reno Mahardika',
    genre: 'Petualangan • Fantasi',
    synopsis: 'Navigator muda berlayar di lautan bening yang memantulkan masa lalu. Ia mencari pulau tempat badai bermula dan belajar bahwa peta terbaik dibuat bersama para penghuni laut.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Laut yang Membeku',
        content: '''Laut Kaca tampak seperti cermin, tetapi ombaknya bergerak di bawah permukaan. Navigator muda Lio menerima tugas mencari pulau yang muncul hanya saat senja.

Kapalnya membawa kru kecil dan peta kosong. Setiap kali Lio menatap air, ia melihat kenangan yang bukan miliknya.''',
      ),
      NovelChapter(
        title: 'Kru Kapal Seroja',
        content: '''Kapten Mara memperkenalkan kru: ahli mesin Banu dan penyelam Inez. Mereka memperingatkan Lio agar tidak mengikuti bayangan di bawah kapal.

Saat malam turun, bayangan itu membentuk garis pantai. Peta kosong Lio mulai terisi dengan tinta biru.''',
      ),
      NovelChapter(
        title: 'Pulau Pertama',
        content: '''Pulau pertama hanya muncul beberapa menit sebelum senja. Mereka mendarat dan menemukan rumah-rumah yang ditinggalkan, tetapi makanan di meja masih hangat.

Inez menemukan jejak kaki menuju gua. Di dindingnya tertulis peringatan agar kapal tidak berlayar ke utara saat bulan merah.''',
      ),
      NovelChapter(
        title: 'Penyelam dari Karang',
        content: '''Seorang penyelam bernama Sava menghadang mereka dan menuduh kapal merusak karang. Ia menunjukkan jaring yang tertinggal dari kapal penangkap ikan.

Mara mengizinkan Sava memeriksa lambung kapal. Mereka menemukan jaring tersangkut, meski bukan milik kru mereka.''',
      ),
      NovelChapter(
        title: 'Peta Bawah Air',
        content: '''Sava membawa Lio ke karang yang memancarkan cahaya. Bentuknya menyusun jalur menuju pulau utara, tetapi sebagian terumbu telah mati.

Lio menyalin peta setelah meminta izin. Sava bersedia ikut bila mereka membantu mencari kapal nelayan yang hilang.''',
      ),
      NovelChapter(
        title: 'Badai Kecil',
        content: '''Angin berubah ketika kapal memasuki jalur karang. Banu memperbaiki layar darurat sementara Mara menghindari gelombang yang tidak terlihat di permukaan.

Lio membaca pantulan masa lalu dan melihat kapal nelayan berlindung di teluk. Mereka mengikuti bayangan itu tanpa merusak karang.''',
      ),
      NovelChapter(
        title: 'Nelayan yang Kembali',
        content: '''Kapal nelayan ditemukan terjebak di teluk sempit. Awak mereka selamat dan mengaku mengejar ikan bercahaya hingga tersesat.

Sava meminta mereka berhenti menangkap ikan itu. Nelayan setuju setelah Mara menawarkan jalur aman untuk pulang.''',
      ),
      NovelChapter(
        title: 'Bulan Merah',
        content: '''Bulan berubah merah dan laut memperlihatkan kilasan kapal-kapal lama yang karam. Lio melihat kapalnya sendiri ikut tenggelam dalam bayangan.

Mara memerintahkan semua orang fokus pada suara satu sama lain. Mereka berlayar perlahan mengikuti kompas, bukan pantulan.''',
      ),
      NovelChapter(
        title: 'Kota di Dasar',
        content: '''Di bawah laut, sebuah kota tampak utuh dengan lampu menyala. Inez menyelam dan menemukan penduduknya menggunakan gelembung udara yang ditahan karang.

Pemimpin kota, Nara, menjelaskan bahwa badai bermula dari mesin tua yang terus aktif. Mereka tidak dapat mematikannya tanpa bantuan dari permukaan.''',
      ),
      NovelChapter(
        title: 'Ruang Mesin',
        content: '''Lio dan Banu memasuki kota dengan pakaian selam. Mesin tua mengulang pola yang sama, menarik arus dari seluruh wilayah.

Mereka menemukan tuas pengaman terkunci oleh mekanisme yang rusak. Nara memberikan skema asli, meminta mereka tidak menghentikan aliran sekaligus.''',
      ),
      NovelChapter(
        title: 'Kesepakatan Dua Kru',
        content: '''Mara dan Nara merancang cara menurunkan tenaga mesin bertahap. Nelayan di permukaan diminta mengubah jalur, sementara penyelam mengatur katup bawah laut.

Lio menghubungkan peta dua dunia menjadi satu. Untuk pertama kalinya, laut tidak hanya menunjukkan kenangan, tetapi juga jalan yang disepakati bersama.''',
      ),
      NovelChapter(
        title: 'Arus Terbalik',
        content: '''Katup pertama terbuka dan arus berubah arah. Kapal Seroja terseret menjauh, sementara kota bawah laut mengalami gempa kecil.

Banu menahan mekanisme dengan alat darurat. Inez memimpin warga keluar dari ruang mesin sebelum lorong tertutup.''',
      ),
      NovelChapter(
        title: 'Pilihan Lio',
        content: '''Lio melihat pantulan bahwa mesin dapat dihentikan dengan merusak inti. Namun tindakan itu akan menghilangkan gelembung udara yang melindungi kota.

Ia menolak jalan cepat dan mencari saluran energi lain. Nara mempercayainya, meski waktu mereka semakin sedikit.''',
      ),
      NovelChapter(
        title: 'Karang Penyangga',
        content: '''Sava mengungkap karang bercahaya dapat menyerap energi mesin, tetapi hanya jika tidak dipotong atau dipindahkan. Warga permukaan harus menjaga terumbu tetap utuh.

Mara mengirim pesan kepada nelayan dan meminta mereka menahan diri. Mereka menyetujui setelah memahami kota di bawah laut benar-benar ada.''',
      ),
      NovelChapter(
        title: 'Laut Mengingat',
        content: '''Lio mengikuti pantulan menuju batu karang utama. Ia melihat kenangan mesin dibuat untuk menjaga kota, bukan mengendalikan laut.

Dengan bantuan Nara, ia menyelaraskan alat pengukur. Energi mengalir ke karang dan lampu kota menyala lebih lembut.''',
      ),
      NovelChapter(
        title: 'Badai Besar',
        content: '''Badai terakhir muncul saat mesin hampir stabil. Gelombang tinggi mendorong kapal ke karang, sementara kota bawah laut mulai kehilangan tekanan.

Kru bekerja serentak: Banu menjaga kapal, Inez membantu penyelam, dan Mara memandu arus. Lio menahan peta agar jalur tidak hilang.''',
      ),
      NovelChapter(
        title: 'Pulau Senja',
        content: '''Pulau yang dicari muncul di tengah badai. Di puncaknya terdapat menara yang mengirimkan pulsa ke mesin, dan Lio mematikan pemancar dengan bantuan Nara.

Badai mereda tanpa memecahkan permukaan laut. Bayangan kapal-kapal lama lenyap, meninggalkan pantulan langit yang tenang.''',
      ),
      NovelChapter(
        title: 'Peta Bersama',
        content: '''Nara dan Sava meminta peta mencantumkan jalur kota bawah laut dengan tanda akses terbatas. Lio menyetujuinya dan membiarkan warga memegang salinan utama.

Nelayan menyepakati kawasan lindung di sekitar karang. Kapal Seroja memperbaiki jaring dan membantu mengantar persediaan.''',
      ),
      NovelChapter(
        title: 'Kepulangan',
        content: '''Kru kembali ke pelabuhan membawa catatan tentang kota dan badai. Mereka tidak mengungkap koordinat kota tanpa persetujuan Nara.

Lio menyimpan peta kosong yang kini penuh jalur, nama, dan batas. Laut Kaca tidak lagi menjadi teka-teki pribadi, melainkan tempat yang dijaga bersama.''',
      ),
      NovelChapter(
        title: 'Navigator Baru',
        content: '''Lio kembali berlayar sebagai navigator yang mengajak penduduk lokal menggambar peta bersama. Sava mengawasi karang, sementara Nara mengirim kabar dari kota bawah laut.

Setiap senja, permukaan laut memantulkan masa lalu. Lio tetap melihatnya, tetapi kini ia memilih masa depan yang akan mereka bangun dari peta itu.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Mahkota Pasir',
    author: 'Salma Kencana',
    genre: 'Fantasi • Kerajaan',
    synopsis: 'Putri dari kerajaan gurun mencari sumber air yang hilang setelah ayahnya wafat. Ia harus menyatukan kota-kota oasis dan membongkar siapa yang menguasai peta sumur.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Takhta yang Kering',
        content: '''Putri Saira naik takhta ketika sumur kerajaan mengering. Para bangsawan meminta ia menikah demi aliansi, sementara rakyat menunggu air.

Saira menemukan peta lama di ruang ayahnya, dengan satu oasis yang sengaja ditutup tinta. Ia memilih memulai perjalanan sebelum mengambil keputusan politik.''',
      ),
      NovelChapter(
        title: 'Penunjuk Arah',
        content: '''Peta itu tidak menunjukkan utara, melainkan mengikuti bayangan matahari. Pengawal muda Karim mengajarkan cara membaca tanda di pasir.

Mereka membawa sedikit air dan menyusuri jalur kafilah. Di setiap kota, warga bercerita bahwa sumur mereka menyusut pada waktu yang sama.''',
      ),
      NovelChapter(
        title: 'Kota Garam',
        content: '''Kota Garam menolak membuka gerbang karena istana pernah mengambil persediaan air mereka. Saira meminta bertemu dewan warga tanpa membawa pengawal bersenjata.

Dewan menunjukkan catatan pengiriman lama yang tidak pernah sampai. Saira berjanji mencari tahu siapa yang mengalihkan air, bukan sekadar meminta mereka percaya.''',
      ),
      NovelChapter(
        title: 'Kafilah Hilang',
        content: '''Jejak kafilah yang hilang berakhir di padang batu. Karim menemukan roda patah dan kendi kosong, tetapi tidak ada tanda penyerangan.

Di bawah pasir, mereka mendengar aliran air. Sebuah saluran tua tertutup batu, membelokkan air menjauhi kota-kota.''',
      ),
      NovelChapter(
        title: 'Peta Bawah Pasir',
        content: '''Saira dan Karim menggali saluran hingga menemukan ukiran nama pendiri kerajaan. Peta memperlihatkan jaringan air dibuat untuk dibagi antara lima oasis.

Salah satu jalur disumbat dengan lambang keluarga penasihat. Mereka menyimpan bukti dan melanjutkan perjalanan ke oasis berikutnya.''',
      ),
      NovelChapter(
        title: 'Oasis Tanpa Bayangan',
        content: '''Oasis itu dipenuhi pohon kering dan rumah kosong. Seorang anak bernama Nuri bersembunyi di bawah sumur, menjaga kendi terakhir keluarganya.

Ia mengatakan penjaga air datang setiap bulan dan membawa semua hasil sumur ke istana. Saira mulai meragukan orang-orang yang menasihatinya.''',
      ),
      NovelChapter(
        title: 'Penasihat Kerajaan',
        content: '''Penasihat Rasyid mengejar rombongan dan mengaku mengalihkan air demi menjaga ibu kota dari kekeringan. Ia percaya kota-kota lain dapat bertahan lebih lama.

Saira meminta ia kembali ke istana untuk menghadapi dewan. Rasyid menolak sampai ia melihat peta yang membuktikan jaringan air sengaja dirusak.''',
      ),
      NovelChapter(
        title: 'Sumur Pertama',
        content: '''Mereka membuka sumbatan pertama dan air kembali mengalir ke oasis. Warga membagikan air secara bergiliran, menolak mengambil lebih dari kebutuhan.

Nuri memimpin anak-anak menanam bibit di tepi sumur. Saira melihat bahwa aturan pembagian dapat tumbuh dari warga, bukan hanya dekret.''',
      ),
      NovelChapter(
        title: 'Badai Pasir',
        content: '''Badai memutus jalur pulang dan mengubur sebagian peta. Karim terluka saat melindungi Nuri dari runtuhan batu.

Saira memimpin rombongan dengan mengingat arah bintang. Mereka menemukan perlindungan di gua yang dindingnya memuat catatan para penjaga air terdahulu.''',
      ),
      NovelChapter(
        title: 'Sumpah Penjaga',
        content: '''Catatan gua menjelaskan sumpah penjaga: air tidak boleh ditahan untuk membeli kesetiaan. Saira menemukan tanda tangan ayahnya di halaman yang sama.

Ia menyadari ayah pernah berusaha memperbaiki jaringan tetapi tidak selesai. Saira bertekad menyelesaikan tugas itu tanpa menyembunyikan kesalahannya.''',
      ),
      NovelChapter(
        title: 'Kota Lima Oasis',
        content: '''Perwakilan lima oasis berkumpul di persimpangan saluran. Mereka saling menuduh, masing-masing membawa catatan kehilangan air.

Saira membacakan sumpah penjaga dan menyerahkan kewenangan pengaturan kepada dewan bersama. Warga meminta satu hal: semua aliran harus dapat diperiksa.''',
      ),
      NovelChapter(
        title: 'Kunci Bendungan',
        content: '''Bendungan utama dikunci dengan lima segel yang disimpan di kota berbeda. Saira dan perwakilan mencari segel tanpa memaksa warga menyerahkannya.

Kota Garam memberikan segel pertama setelah melihat air kembali. Setiap kota berikutnya menyepakati aturan tertulis sebelum menyerahkan miliknya.''',
      ),
      NovelChapter(
        title: 'Rapat di Istana',
        content: '''Di ibu kota, para bangsawan menolak rencana pembagian air. Rasyid bersaksi tentang pengalihan saluran, mengakui ia menjalankan perintah yang salah.

Saira tidak menghapus tanggung jawabnya, tetapi meminta penyelidikan terbuka. Rakyat memenuhi halaman istana membawa kendi kosong.''',
      ),
      NovelChapter(
        title: 'Mahkota Ditanggalkan',
        content: '''Untuk membuka bendungan, mahkota kerajaan harus diletakkan pada panel pusat. Saira ragu, sebab mahkota adalah simbol bahwa ia berhak memerintah.

Ia meletakkannya di atas batu dan mengundang perwakilan kota memutar segel bersama. Air mulai bergerak ke arah yang telah lama tertutup.''',
      ),
      NovelChapter(
        title: 'Air Kembali',
        content: '''Saluran terbuka dan air mengalir ke lima oasis. Warga mengawasi pembagian sambil mencatat tinggi air, memastikan tak ada kota yang mengambil lebih dari kesepakatan.

Saira mengambil kembali mahkota, bukan sebagai pemilik air, tetapi sebagai pelindung aturan bersama.''',
      ),
      NovelChapter(
        title: 'Pengkhianatan Rasyid',
        content: '''Bukti baru menunjukkan Rasyid bukan satu-satunya yang mengalihkan air. Seorang bangsawan membayar penjaga untuk menutup saluran demi menguasai perdagangan.

Rasyid menawarkan diri menjadi saksi. Saira menolak menyelesaikan perkara secara diam-diam dan memanggil sidang terbuka.''',
      ),
      NovelChapter(
        title: 'Sidang di Pasar',
        content: '''Sidang diadakan di pasar agar rakyat dapat mendengar dan memberi kesaksian. Bangsawan itu membantah, tetapi catatan sumur dan tanda pada saluran membuktikan keterlibatannya.

Dewan menjatuhkan hukuman berupa pengembalian persediaan dan pencabutan hak mengelola air. Saira memastikan hukuman tidak membuat keluarganya kelaparan.''',
      ),
      NovelChapter(
        title: 'Kebun Baru',
        content: '''Warga menanam kebun di sepanjang saluran dan mengajarkan cara menghemat air. Nuri menjadi murid penjaga sumur dan mencatat perubahan musim.

Karim pulih dan kembali bertugas, tetapi ia meminta jabatan penjaga dipilih oleh warga. Saira menyetujui sistem baru itu.''',
      ),
      NovelChapter(
        title: 'Mahkota Bersama',
        content: '''Dewan lima oasis mengesahkan perjanjian pembagian air. Saira menandatangani sebagai satu suara di antara banyak, bukan penguasa tunggal.

Ia menyimpan mahkota di ruang sidang agar setiap keputusan mengingatkan mereka bahwa kekuasaan memiliki batas.''',
      ),
      NovelChapter(
        title: 'Musim Hujan',
        content: '''Hujan pertama turun di gurun setelah bertahun-tahun. Air ditampung bersama dan dialirkan ke waduk yang dibangun warga.

Saira berdiri di tepi oasis bersama Karim dan Nuri. Mahkota pasir bukan benda yang diwariskan, melainkan janji untuk menjaga sumber kehidupan bagi semua.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Desa di Balik Kabut',
    author: 'Niken Pertiwi',
    genre: 'Horor • Fantasi',
    synopsis: 'Jurnalis muda mencari desa yang hanya muncul saat kabut turun. Warganya hidup dalam waktu yang berbeda dan menyimpan alasan mengapa nama desa itu dihapus dari peta.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Jalan yang Hilang',
        content: '''Jurnalis Ratri mengikuti kabar tentang desa yang muncul saat kabut tebal. Jalan yang ditunjukkan peta berakhir di hutan, tetapi ia menemukan lampu-lampu di balik pepohonan.

Warga desa menyambutnya seolah telah menunggu. Mereka melarang Ratri menyebut nama tempat itu sebelum matahari terbenam.''',
      ),
      NovelChapter(
        title: 'Rumah Tanpa Jam',
        content: '''Rumah tempat Ratri menginap tidak memiliki jam. Pemiliknya, Mbok Sari, berkata waktu di desa berhenti setiap kabut datang.

Ratri mendengar lonceng dari bukit dan melihat bayangan orang berjalan melawan arah. Ketika ia bertanya, Mbok Sari mengunci jendela.''',
      ),
      NovelChapter(
        title: 'Buku Tamu',
        content: '''Buku tamu rumah itu berisi nama pendatang selama puluhan tahun. Ratri menemukan tulisan ibunya, meski ibunya mengaku tidak pernah pergi ke desa tersebut.

Di samping nama itu tertulis: pulang sebelum kabut ketiga. Ratri menyadari ia telah berada di sana lebih lama daripada yang ia ingat.''',
      ),
      NovelChapter(
        title: 'Anak Penjaga Lonceng',
        content: '''Ratri bertemu Jalu, anak yang menjaga lonceng tua. Ia mengatakan lonceng berbunyi untuk menandai pergantian kabut, bukan waktu.

Jalu melihat foto ibu Ratri dan mengenalinya sebagai orang yang pernah mencari jalan keluar. Ia menawarkan mengantar Ratri ke menara.''',
      ),
      NovelChapter(
        title: 'Menara di Bukit',
        content: '''Di menara, Ratri menemukan peta desa dengan batas yang berubah-ubah. Setiap garis berakhir pada hutan yang berbeda.

Jalu menjelaskan bahwa desa muncul sejak longsor menutup jalan utama puluhan tahun lalu. Sebagian warga memilih tinggal karena takut menghadapi dunia luar.''',
      ),
      NovelChapter(
        title: 'Surat Ibu',
        content: '''Di laci menara, Ratri menemukan surat ibunya yang belum pernah dikirim. Ibunya pernah tinggal di desa itu bersama seorang sahabat bernama Sari.

Surat itu menyebut sebuah perjanjian: siapa pun yang keluar harus membawa nama desa agar tak dilupakan. Ibu Ratri pergi saat kabut pertama menipis.''',
      ),
      NovelChapter(
        title: 'Nama Desa',
        content: '''Warga menolak menyebut nama desa karena percaya kabut akan mengurung mereka selamanya. Ratri mengingat tulisan di surat: Arunika.

Saat nama itu diucapkan, lonceng berbunyi sendiri dan semua orang berhenti bergerak sejenak. Jalu meminta Ratri tidak mengulanginya sebelum tahu sejarah lengkap.''',
      ),
      NovelChapter(
        title: 'Malam Ketiga',
        content: '''Kabut ketiga turun lebih cepat dari biasanya. Ratri mengikuti Jalu ke batas hutan, tempat cahaya jalan raya tampak samar.

Di antara pohon, ia melihat ibunya berdiri muda seperti dalam foto. Sosok itu memanggil Ratri, tetapi Jalu menariknya kembali.''',
      ),
      NovelChapter(
        title: 'Ingatan yang Dipinjam',
        content: '''Mbok Sari mengaku kabut menampilkan kenangan orang yang datang, bukan arwah. Desa menyimpan ingatan para pendatang agar mereka tidak melupakan tempat itu.

Ibu Ratri pernah berjanji kembali untuk membawa bantuan setelah longsor. Ia tidak sempat menepati janji, dan desa menunggu tanpa mengetahui kabar dunia.''',
      ),
      NovelChapter(
        title: 'Jalur Longsor',
        content: '''Ratri dan Jalu menemukan jalur lama menuju jalan raya. Tanahnya masih rapuh, dan tanda longsor menunjukkan hujan besar dapat menutupnya kembali.

Mereka menghubungi tim penyelamat melalui radio tua. Suara dari luar terdengar, tetapi kabut memutus sambungan sebelum koordinat sempat disampaikan.''',
      ),
      NovelChapter(
        title: 'Peta dari Luar',
        content: '''Jalu meminta warga membawa benda yang mereka ingat dari dunia luar. Dari tiket, foto, dan label barang, Ratri menyusun peta jalur sebelum desa terisolasi.

Seorang tetua mengingat jembatan kecil yang masih dapat dilalui. Warga mulai percaya bahwa jalan pulang mungkin dibuka tanpa meninggalkan semua orang.''',
      ),
      NovelChapter(
        title: 'Rapat Desa',
        content: '''Ratri mengundang warga menentukan apakah mereka ingin keluar atau tetap tinggal. Tidak semua setuju; sebagian takut desa kehilangan rumah jika dunia luar menemukannya.

Jalu memilih tinggal sampai jalan aman. Mbok Sari menawarkan agar desa dicatat sebagai komunitas, bukan sebagai tempat misterius untuk diburu.''',
      ),
      NovelChapter(
        title: 'Lonceng Tanpa Dentang',
        content: '''Lonceng tidak berbunyi saat kabut turun, pertanda menara retak. Jalu dan Ratri menaiki tangga untuk memperbaikinya sebelum jalur tertutup.

Di dalam lonceng, mereka menemukan benda kecil bertuliskan nama ibu Ratri. Ia pernah meninggalkannya sebagai tanda bahwa ia akan kembali.''',
      ),
      NovelChapter(
        title: 'Pesan Radio',
        content: '''Radio kembali menangkap suara tim penyelamat. Ratri mengirim koordinat berdasarkan peta, tetapi meminta mereka tidak memasuki desa tanpa persetujuan warga.

Tim menjawab akan menunggu di batas hutan. Untuk pertama kalinya, warga mendengar suara dari luar tanpa kabut menelannya.''',
      ),
      NovelChapter(
        title: 'Kabut yang Menebal',
        content: '''Kabut datang bergulung dari bukit dan menutup seluruh jalan. Warga membantu memperkuat jembatan, sementara Jalu membunyikan lonceng dengan irama yang diajarkan keluarganya.

Ratri membagikan lentera kepada semua orang. Mereka berjalan bersama, bukan mengikuti bayangan kenangan masing-masing.''',
      ),
      NovelChapter(
        title: 'Di Batas Hutan',
        content: '''Di batas hutan, tim penyelamat menunggu sesuai janji. Warga mengirim Mbok Sari dan Jalu untuk bertemu lebih dulu, memastikan tidak ada paksaan.

Mereka sepakat membuka jalur secara bertahap dan membangun tempat singgah. Desa Arunika akan dikenal, tetapi tetap memiliki hak menentukan siapa yang datang.''',
      ),
      NovelChapter(
        title: 'Kepulangan Ibu',
        content: '''Ibu Ratri datang setelah mendengar siaran berita. Ia meminta maaf karena tidak kembali dan menjelaskan bahwa ia mencari bantuan selama bertahun-tahun.

Mbok Sari tidak menyalahkannya, tetapi meminta ia mendengar cerita warga. Mereka bertemu kembali tanpa mencoba menghapus jarak yang pernah terjadi.''',
      ),
      NovelChapter(
        title: 'Nama di Peta',
        content: '''Ratri menerbitkan laporan tentang desa dengan izin warga. Ia menyebut Arunika sebagai komunitas yang menunggu jalan, bukan lokasi berhantu.

Peta resmi diperbarui dan jalur evakuasi dibangun. Warga memilih siapa yang boleh berkunjung dan menjaga arsip cerita mereka sendiri.''',
      ),
      NovelChapter(
        title: 'Pagi Pertama',
        content: '''Kabut menipis dan matahari terlihat dari alun-alun. Jalu tetap membunyikan lonceng, kali ini untuk menandai pagi yang benar-benar baru.

Ratri mengajak ibunya berjalan ke jalan raya. Ia berjanji kembali, bukan karena kutukan, tetapi karena desa itu kini menjadi bagian dari keluarganya.''',
      ),
      NovelChapter(
        title: 'Desa yang Terlihat',
        content: '''Beberapa bulan kemudian, anak-anak desa belajar menggunakan peta dan radio. Pengunjung datang dengan izin, membawa persediaan dan mendengar kisah warga.

Arunika tidak lagi hilang saat kabut turun. Ratri menyimpan buku tamu lama di balai desa, agar setiap nama menjadi kenangan yang dipilih, bukan perangkap.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Museum yang Menutup Pintu',
    author: 'Rizal Wicaksana',
    genre: 'Misteri • Petualangan',
    synopsis: 'Kurator magang terjebak di museum setelah sebuah artefak hilang. Ia mengungkap jejak pengembalian benda bersejarah yang dicuri dan memilih sejarah mana yang layak dipajang.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Pintu Setelah Tutup',
        content: '''Kurator magang Fira terlambat keluar saat alarm museum berbunyi. Semua pintu terkunci, sementara satu artefak dari ruang nusantara menghilang.

Kamera keamanan menunjukkan ruangan kosong sepanjang malam. Di kaca lemari, muncul bekas jari yang mengarah ke ruang arsip.''',
      ),
      NovelChapter(
        title: 'Nomor Inventaris',
        content: '''Fira memeriksa nomor inventaris dan menemukan ada dua catatan untuk artefak yang sama. Satu tercatat sebagai pinjaman, satu lagi sebagai barang yang dibeli tanpa dokumen.

Kepala keamanan menyuruhnya menunggu polisi. Namun lemari arsip terbuka sendiri, memperlihatkan daftar barang yang belum dikembalikan.''',
      ),
      NovelChapter(
        title: 'Penjaga Malam',
        content: '''Pak Darsa, penjaga malam, mengaku mendengar langkah di galeri kosong. Ia tidak melihat pencuri, hanya seseorang yang meninggalkan label baru pada pajangan.

Label itu menyebut nama pembuat artefak, bukan nama kolektor. Fira menyadari museum selama ini menampilkan sejarah yang tidak lengkap.''',
      ),
      NovelChapter(
        title: 'Ruang Penyimpanan',
        content: '''Di ruang penyimpanan, Fira menemukan kain pembungkus dengan debu berbeda. Jejaknya menuju pintu servis yang telah disegel sejak renovasi.

Di balik pintu ada koridor sempit dan peti-peti bertanda negara asal. Beberapa dokumen mencatat benda-benda yang diperoleh saat perang.''',
      ),
      NovelChapter(
        title: 'Daftar Pengembalian',
        content: '''Fira menemukan surat dari kurator lama yang meminta benda tertentu dikembalikan kepada komunitas asalnya. Permintaan itu ditolak tanpa alasan jelas.

Nama kurator lama, Bu Ratna, masih tercatat sebagai relawan. Fira mencari alamatnya sebelum pihak museum mengetahui ia membaca berkas tersebut.''',
      ),
      NovelChapter(
        title: 'Bu Ratna',
        content: '''Bu Ratna mengaku artefak itu disembunyikan agar tidak dijual secara diam-diam. Ia tidak mengambilnya; ia menyimpan kunci ruang yang berisi bukti asal-usulnya.

Fira menunjukkan rekaman kamera dan bertanya siapa yang masuk malam itu. Bu Ratna berkata jawabannya mungkin ada di balik label lama.''',
      ),
      NovelChapter(
        title: 'Label Palsu',
        content: '''Mereka membandingkan label pajangan dengan catatan restorasi. Tinta pada label terbaru berasal dari kantor direktur, bukan dari ruang konservasi.

Direktur mengaku mengganti label karena catatan lama dianggap mengundang kontroversi. Ia tidak tahu artefak telah dipindahkan dari lemari.''',
      ),
      NovelChapter(
        title: 'Ruang Peta',
        content: '''Peta di ruang arsip menunjukkan jalur pemindahan artefak saat museum direnovasi. Satu jalur berakhir pada galeri yang ditutup dan tidak masuk laporan.

Fira dan Bu Ratna membuka panel tersembunyi. Di dalamnya ada salinan surat transaksi dan foto pemilik asli artefak.''',
      ),
      NovelChapter(
        title: 'Benda yang Hilang',
        content: '''Artefak ditemukan di lemari pemeriksaan, dibungkus kain dan tidak rusak. Tidak ada tanda pencurian, tetapi nomor segelnya berbeda dari catatan resmi.

Fira menyadari seseorang hendak memindahkannya keluar sebelum audit. Pak Darsa membantu mengamankan benda dan mencatat waktu penemuan.''',
      ),
      NovelChapter(
        title: 'Nama di Foto',
        content: '''Foto lama menampilkan seorang pengrajin bersama artefak yang sama. Keluarganya masih tinggal di pulau tempat museum memperoleh benda itu.

Fira menghubungi mereka melalui lembaga budaya. Keluarga meminta museum menampilkan sejarah pengambilannya dan membuka pembicaraan tentang pengembalian.''',
      ),
      NovelChapter(
        title: 'Audit Terbuka',
        content: '''Fira meminta audit inventaris dilakukan oleh tim independen. Direktur awalnya menolak, lalu menyetujui setelah dewan museum mengetahui surat transaksi disembunyikan.

Bu Ratna bersedia menjadi saksi. Mereka mengamankan dokumen agar tidak berubah selama penyelidikan.''',
      ),
      NovelChapter(
        title: 'Galeri yang Kosong',
        content: '''Museum membuka galeri tersebut untuk pertemuan komunitas. Keluarga pengrajin menceritakan bagaimana benda itu dibawa tanpa persetujuan jelas.

Pengunjung mendengarkan tanpa ada pajangan di tengah ruangan. Fira mengusulkan bahwa kekosongan itu juga dapat menyampaikan sejarah.''',
      ),
      NovelChapter(
        title: 'Pilihan Kurator',
        content: '''Dewan meminta Fira menulis label baru. Ia menolak menyebut artefak sebagai milik museum dan menulis riwayat perpindahan serta nama pembuatnya.

Direktur meminta bahasa yang lebih netral. Fira menjelaskan bahwa fakta tidak menjadi netral hanya karena bagian sulitnya dihapus.''',
      ),
      NovelChapter(
        title: 'Surat dari Pulau',
        content: '''Keluarga pengrajin mengundang tim museum datang melihat tempat asal benda. Mereka tidak langsung meminta pengembalian, tetapi ingin proses dan pilihan mereka dihormati.

Fira membawa salinan inventaris dan berjanji tidak membuat keputusan sendiri. Museum membiayai perjalanan bersama perwakilan komunitas.''',
      ),
      NovelChapter(
        title: 'Rumah Pengrajin',
        content: '''Di pulau, mereka menemukan bengkel keluarga yang masih menggunakan pola serupa. Tetua keluarga memperlihatkan catatan bahwa artefak dibuat untuk upacara, bukan untuk dijual.

Bu Ratna meminta maaf atas sikap museum di masa lalu. Keluarga menerima permintaan itu, tetapi tetap meminta kendali atas masa depan benda tersebut.''',
      ),
      NovelChapter(
        title: 'Kesepakatan Bersama',
        content: '''Komunitas mengusulkan artefak dipamerkan bergantian dan seluruh hasil penelitian dibagikan. Museum menyetujui perjanjian kepemilikan bersama serta hak untuk menarik benda kapan pun.

Fira memastikan kesepakatan tertulis dalam bahasa yang mudah dipahami. Semua pihak membawa pulang salinan.''',
      ),
      NovelChapter(
        title: 'Sidang Museum',
        content: '''Dewan museum mengumumkan audit dan membuka dokumen transaksi lama. Beberapa pejabat mengundurkan diri setelah terbukti mengubah catatan.

Fira memberikan kesaksian dan menjelaskan mengapa label tidak boleh memisahkan benda dari pembuatnya. Pak Darsa memastikan keamanan tanpa mengunci ruang diskusi.''',
      ),
      NovelChapter(
        title: 'Pameran Baru',
        content: '''Galeri dibuka kembali dengan cerita dari keluarga pengrajin dan ruang untuk tanggapan pengunjung. Artefak ditampilkan hanya setelah komunitas menyetujuinya.

Bu Ratna menjadi pemandu relawan. Ia mengajak pengunjung bertanya siapa yang membuat, membawa, dan berhak menentukan nasib sebuah benda.''',
      ),
      NovelChapter(
        title: 'Kunci Arsip',
        content: '''Fira menerima kunci ruang arsip sebagai kurator baru. Ia menyusun katalog yang mencatat asal, pemilik, izin, dan semua perubahan pada koleksi.

Direktur mendukung sistem audit berkala. Museum tidak lagi menyembunyikan benda di balik pintu terkunci.''',
      ),
      NovelChapter(
        title: 'Pintu Terbuka',
        content: '''Pada malam pameran, alarm museum berbunyi karena pintu servis dibuka untuk pertama kalinya setelah puluhan tahun. Tidak ada artefak hilang; keluarga pengrajin datang membawa catatan tambahan.

Fira berdiri di galeri terbuka dan menyambut mereka. Museum akhirnya menjadi tempat menyimpan cerita bersama, bukan tempat mengunci kebenaran.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Penjaga Waktu Peron Sembilan',
    author: 'Fajar Prasetya',
    genre: 'Fantasi • Fiksi Ilmiah',
    synopsis: 'Petugas stasiun menemukan peron rahasia yang membawa penumpang ke masa lalu. Ia berusaha memperbaiki jadwal waktu tanpa mengambil alih pilihan orang yang naik kereta.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Tiket Tanpa Tanggal',
        content: '''Petugas stasiun Arman menemukan tiket tanpa tanggal terselip di mesin. Tiket itu mengarah ke Peron Sembilan, padahal stasiun hanya memiliki delapan peron.

Saat ia menyentuhnya, papan jadwal menampilkan kereta dari dua puluh tahun lalu. Sebuah lokomotif tua berhenti tanpa suara.''',
      ),
      NovelChapter(
        title: 'Penumpang Pertama',
        content: '''Seorang perempuan naik kereta dan meminta turun sebelum matahari terbit. Arman melihat wajahnya pada foto lama di ruang kepala stasiun.

Ia mengejar kereta, tetapi pintu tertutup. Saat kembali, jam stasiun mundur tujuh menit.''',
      ),
      NovelChapter(
        title: 'Buku Jadwal',
        content: '''Kepala stasiun menunjukkan buku jadwal yang mencatat peron rahasia sejak pembangunan. Setiap kereta membawa penumpang ke satu momen yang mereka ingat, bukan ke tanggal yang mereka pilih.

Arman dilarang ikut campur. Ia tetap memeriksa tiket berikutnya karena nama adiknya tercetak di sana.''',
      ),
      NovelChapter(
        title: 'Adik yang Pergi',
        content: '''Adik Arman, Dini, pernah pergi dari rumah setelah pertengkaran dan tak sempat berpamitan. Tiket itu menawarkan kesempatan untuk mengulang malam tersebut.

Arman hampir naik, tetapi penjaga tua berkata masa lalu tidak dapat diubah tanpa biaya. Ia meminta Arman mencari tahu siapa yang mengatur jadwal.''',
      ),
      NovelChapter(
        title: 'Penjaga Lama',
        content: '''Penjaga tua bernama Saka mengaku menjaga peron selama puluhan tahun. Ia tidak pernah menghentikan kereta karena percaya setiap penumpang berhak memilih.

Namun jadwal kini muncul semakin sering. Saka khawatir seseorang telah mengubah sakelar utama di ruang bawah tanah.''',
      ),
      NovelChapter(
        title: 'Ruang Jam',
        content: '''Arman dan Saka turun ke ruang jam yang tersembunyi di balik kantor tiket. Roda gigi bergerak mengikuti suara pengumuman dari peron.

Mereka menemukan satu gigi patah dan daftar penumpang yang kembali tanpa nama. Arman mengenali tulisan tangan adiknya.''',
      ),
      NovelChapter(
        title: 'Dini di Peron',
        content: '''Dini muncul di peron memakai seragam sekolah lama. Ia belum pergi dari rumah dan berkata ingin meminta maaf kepada Arman.

Arman ingin menjawab, tetapi Saka mengingatkan bahwa penumpang masa lalu tidak mengetahui masa depan. Ia membiarkan Dini memilih kapan turun.''',
      ),
      NovelChapter(
        title: 'Tiket Pulang',
        content: '''Arman menemukan tiket pulang di saku seragam Dini. Ia dapat mengantarnya keluar, tetapi kereta hanya berhenti jika penumpang mengucapkan tujuan sendiri.

Dini berkata ia ingin pulang tanpa menghapus pertengkaran. Pintu terbuka dan ia melangkah turun sebagai kenangan, bukan orang yang kembali hidup.''',
      ),
      NovelChapter(
        title: 'Jadwal Berubah',
        content: '''Setelah Dini pergi, papan jadwal menampilkan kereta tambahan setiap malam. Penumpang mulai mengantre untuk memperbaiki keputusan lama.

Saka menyadari roda utama macet akibat terlalu banyak kereta. Mereka harus mengurangi jadwal sebelum peron menghubungkan semua waktu sekaligus.''',
      ),
      NovelChapter(
        title: 'Kota yang Bertumpuk',
        content: '''Arman keluar dari stasiun dan melihat jalan menampilkan bangunan dari masa berbeda. Orang-orang mendengar pengumuman kereta di tengah kota.

Ia meminta warga tetap berada di tempat aman sementara Saka mematikan pengeras suara. Peron sembilan telah meluas melewati dinding stasiun.''',
      ),
      NovelChapter(
        title: 'Tukang Jam',
        content: '''Mereka mencari tukang jam pensiunan yang merancang roda utama. Ia menjelaskan bahwa mesin bekerja dengan kenangan yang disimpan penumpang.

Untuk menstabilkannya, setiap kenangan harus dikembalikan kepada pemiliknya. Arman tidak boleh memilih mana yang layak disimpan.''',
      ),
      NovelChapter(
        title: 'Ruang Kenangan',
        content: '''Di bawah rel, mereka menemukan laci-laci tiket berisi kenangan yang tertinggal. Arman membaca label dan mengembalikan satu per satu kepada penumpang yang masih menunggu.

Sebagian memilih membiarkan kenangan tetap di laci. Mesin tidak menuntut mereka mengambilnya.''',
      ),
      NovelChapter(
        title: 'Pilihan Saka',
        content: '''Saka menemukan tiketnya sendiri, bertanggal malam ia kehilangan sahabatnya. Ia ingin naik kereta untuk meminta maaf, tetapi takut tidak kembali.

Arman menawarkan menunggu di peron. Saka akhirnya memilih naik, membawa satu kalimat yang telah lama ia simpan.''',
      ),
      NovelChapter(
        title: 'Peron Tanpa Penjaga',
        content: '''Saat Saka pergi, seluruh tanggung jawab jatuh kepada Arman. Kereta terus datang, membawa penumpang yang ingin mengubah kejadian paling menyakitkan.

Arman menjelaskan aturan dan memberi mereka waktu untuk memutuskan. Ia tidak menutup peron, tetapi memastikan tak seorang pun naik tanpa memahami akibatnya.''',
      ),
      NovelChapter(
        title: 'Jam yang Berhenti',
        content: '''Roda utama berhenti ketika semua kenangan dikembalikan. Waktu di kota membeku, namun kereta terakhir menuju ruang kendali.

Arman menemukan sakelar yang dapat memutus jalur selamanya. Ia menunda keputusan sampai Saka kembali dan penumpang menyampaikan pilihan mereka.''',
      ),
      NovelChapter(
        title: 'Sahabat Saka',
        content: '''Saka kembali dengan tiket kosong dan wajah lega. Ia tidak mengubah masa lalu; ia hanya menyampaikan permintaan maaf yang dulu tak sempat diucapkan.

Sahabatnya menerima, lalu memilih tetap tinggal di masa lalu. Saka memahami bahwa pertemuan tidak selalu berarti membawa seseorang pulang.''',
      ),
      NovelChapter(
        title: 'Aturan Baru',
        content: '''Arman dan Saka membuat aturan baru: kereta hanya datang bagi penumpang yang memiliki tiket sendiri, dan penjaga wajib menjelaskan konsekuensinya.

Roda utama mulai bergerak perlahan. Papan jadwal kembali menunjukkan waktu saat ini.''',
      ),
      NovelChapter(
        title: 'Tiket Dini',
        content: '''Arman menemukan tiket Dini tersimpan di buku jadwal. Ia mengirimkannya kepada adiknya yang kini tinggal di kota lain, tanpa meminta ia kembali.

Dini menelepon dan mereka berbicara tentang malam lama. Mereka tidak mengubah pertengkaran itu, tetapi mulai membangun hubungan baru.''',
      ),
      NovelChapter(
        title: 'Peron Ditutup',
        content: '''Pemerintah stasiun mengetahui keberadaan peron dan meminta jalurnya ditutup. Arman menjelaskan bahwa peron aman selama aturan dipatuhi, tetapi ia tidak mengungkap lokasinya kepada publik.

Saka menyerahkan buku jadwal kepada Arman. Mereka menjaga tempat itu sebagai layanan rahasia dengan catatan yang transparan.''',
      ),
      NovelChapter(
        title: 'Kereta Masa Kini',
        content: '''Peron sembilan hanya muncul pada malam tertentu, tidak lagi membawa seluruh kota ke masa lalu. Penumpang datang, membaca aturan, lalu memilih melanjutkan hidup atau naik.

Arman tetap bertugas di stasiun biasa. Ia menjaga waktu bukan dengan mengubah sejarah, melainkan membantu orang menentukan langkah setelahnya.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Lagu untuk Penjaga Hutan',
    author: 'Laras Wulandari',
    genre: 'Fantasi • Alam',
    synopsis: 'Penyanyi muda mendengar hutan mengirim lagu peringatan. Ia bekerja sama dengan warga dan penjaga rimba untuk mencegah kebakaran serta menyelamatkan mata air.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Nada di Pagi Buta',
        content: '''Sari terbangun oleh nada yang terdengar dari hutan. Ia merekamnya dan menemukan suara itu berubah setiap kali angin menyentuh pepohonan.

Kakeknya mengenali melodi lama para penjaga rimba. Ia meminta Sari tidak menafsirkannya sendirian.''',
      ),
      NovelChapter(
        title: 'Penjaga Bernama Wana',
        content: '''Di tepi hutan, Sari bertemu Wana, penjaga yang mengawasi mata air. Ia berkata lagu itu menandakan jalur air tersumbat.

Mereka mengajak warga memeriksa sungai. Di sepanjang tepi, sampah dan ranting menutup aliran kecil.''',
      ),
      NovelChapter(
        title: 'Sungai yang Mengecil',
        content: '''Warga menemukan sungai menyusut lebih cepat dari musim kemarau sebelumnya. Perusahaan kayu mengaku tidak bekerja dekat hulu, tetapi jejak roda terlihat di tanah basah.

Sari merekam kondisi lokasi dengan izin warga. Wana meminta bukti dikumpulkan sebelum menyalahkan siapa pun.''',
      ),
      NovelChapter(
        title: 'Lagu Kedua',
        content: '''Lagu hutan berubah menjadi tiga nada panjang. Kakek Sari menjelaskan bahwa itu tanda tanah di lereng bergerak.

Mereka memasang pita penanda dan melaporkan retakan kepada kepala desa. Seorang pekerja mengaku melihat alat berat di jalur terlarang.''',
      ),
      NovelChapter(
        title: 'Rapat Kampung',
        content: '''Warga mengadakan rapat dengan perusahaan dan pemerintah desa. Perusahaan menyangkal membuka jalur, tetapi setuju menghentikan pekerjaan sementara.

Sari memainkan rekaman lagu sebagai penanda waktu. Para pekerja kemudian mengakui mereka diminta membersihkan lahan tanpa peta izin.''',
      ),
      NovelChapter(
        title: 'Mata Air Tertutup',
        content: '''Wana membawa Sari ke mata air yang tertutup runtuhan. Mereka melihat akar pohon terpotong dan tanah longsor kecil menahan aliran.

Warga bekerja membersihkan jalur tanpa merusak akar yang tersisa. Air mulai mengalir, tetapi masih terlalu keruh untuk diminum.''',
      ),
      NovelChapter(
        title: 'Pengetahuan Nenek',
        content: '''Nenek Sari mengajarkan cara membaca arah air dan tanaman yang tumbuh di sekitarnya. Ia menyimpan peta hutan buatan tangan dari generasi sebelumnya.

Pada peta, jalur perlindungan mata air telah hilang dari peta resmi. Sari menemukan tanda bahwa perubahan terjadi beberapa bulan lalu.''',
      ),
      NovelChapter(
        title: 'Peta yang Dihapus',
        content: '''Petugas desa mengaku menghapus jalur dari peta agar proyek jalan mudah disetujui. Ia tidak tahu jalur itu melindungi hulu.

Ia bersedia memperbaiki catatan dan mengundang ahli lingkungan. Wana meminta warga ikut menentukan batas kawasan.''',
      ),
      NovelChapter(
        title: 'Api di Bukit',
        content: '''Asap muncul dari bukit pada siang hari. Sari dan Wana membunyikan kentongan, meminta warga menuju jalur aman dan tidak memasuki area api.

Regu pemadam datang setelah menerima koordinat. Api belum besar, tetapi angin mengarah ke kebun warga.''',
      ),
      NovelChapter(
        title: 'Nyanyian Penanda',
        content: '''Sari mengubah nada hutan menjadi lagu pendek yang dapat dinyanyikan warga sebagai tanda bahaya. Anak-anak membantu menyebarkannya tanpa mendekati api.

Regu pemadam membuat sekat aman. Wana memandu mereka ke sumber air yang peta resminya tidak mencantumkan.''',
      ),
      NovelChapter(
        title: 'Pekerja yang Hilang',
        content: '''Seorang pekerja belum kembali dari bukit. Warga membentuk tim pencari bersama petugas, membawa alat komunikasi dan mengikuti jalur aman.

Mereka menemukan pekerja itu berlindung di dekat batu besar. Ia mengaku diperintah menyalakan api kecil untuk membersihkan lahan.''',
      ),
      NovelChapter(
        title: 'Kesaksian',
        content: '''Pekerja memberikan kesaksian dan menunjukkan instruksi tertulis. Kepala desa meminta penyelidikan resmi, sementara perusahaan menghentikan seluruh pekerjaan.

Sari tidak menyebarkan nama pekerja di media. Ia menegaskan keselamatan dan perbaikan hutan harus didahulukan daripada mempermalukan seseorang.''',
      ),
      NovelChapter(
        title: 'Jalur Pemulihan',
        content: '''Ahli lingkungan memetakan daerah yang perlu dipulihkan. Warga memilih menanam tanaman lokal dan menjaga mata air dengan jadwal bergilir.

Wana mengajari Sari lagu-lagu penanda musim. Hutan perlahan kembali berbunyi, meski beberapa bagian masih sunyi.''',
      ),
      NovelChapter(
        title: 'Konser di Balai Desa',
        content: '''Sari mengadakan konser kecil untuk mengumpulkan dana bibit dan alat komunikasi. Ia menjelaskan setiap lagu mewakili suara alam yang perlu didengarkan.

Warga dari kampung tetangga datang membawa bantuan. Nenek Sari menyumbangkan peta lama untuk disalin bersama.''',
      ),
      NovelChapter(
        title: 'Janji Perusahaan',
        content: '''Perusahaan menyetujui pemulihan kawasan dan membiayai pemeriksaan independen. Warga menolak perjanjian tertutup dan meminta laporan diumumkan.

Sari menjadi penghubung informasi, memastikan semua orang menerima salinan yang sama. Wana mengawasi batas hutan bersama tim warga.''',
      ),
      NovelChapter(
        title: 'Hujan Pertama',
        content: '''Hujan pertama turun setelah kebakaran padam. Air mengalir melalui jalur baru yang dibersihkan, membawa tanah kembali ke sungai.

Warga menguji kualitas air bersama petugas. Mereka belum dapat menggunakannya sepenuhnya, tetapi tanda pemulihan mulai terlihat.''',
      ),
      NovelChapter(
        title: 'Lagu Baru',
        content: '''Sari menciptakan lagu baru untuk menandai mata air yang pulih. Wana berkata lagu itu bukan milik penjaga, melainkan milik semua yang ikut merawat.

Anak-anak menanam bibit di tepi sungai. Setiap pohon diberi nama oleh warga yang bertanggung jawab menjaganya.''',
      ),
      NovelChapter(
        title: 'Penjaga Bergilir',
        content: '''Warga membentuk kelompok penjaga bergilir agar hutan tidak bergantung pada satu orang. Wana melatih mereka membaca tanda bahaya dan menghubungi petugas.

Sari menambahkan lagu ke setiap pelajaran. Pengetahuan lama dipadukan dengan peta dan alat komunikasi modern.''',
      ),
      NovelChapter(
        title: 'Hutan Bernapas',
        content: '''Beberapa bulan kemudian, mata air mengalir lebih jernih dan burung kembali bersarang. Pemulihan belum selesai, tetapi warga tidak lagi menunggu tanda bahaya untuk bertindak.

Sari merekam suara hutan untuk arsip kampung. Ia menyimpan juga suara manusia yang berjanji menjaganya.''',
      ),
      NovelChapter(
        title: 'Lagu Penjaga',
        content: '''Pada perayaan kampung, Sari dan Wana memimpin warga menyanyikan lagu hutan. Mereka mengingat kebakaran sebagai pelajaran, bukan alasan untuk saling menyalahkan.

Wana menyerahkan sebagian tugas kepada kelompok muda. Sari memahami penjaga terbaik bukan orang yang berdiri sendirian, tetapi komunitas yang mau mendengar dan bertindak.''',
      ),
    ],
  ),
  NovelStory(
    title: 'Bulan di Atas Desa Arunika',
    author: 'Mira Andalas',
    genre: 'Fantasi • Romansa',
    synopsis: 'Penjaga mercusuar desa melihat bulan terbelah menjadi dua. Ia bekerja sama dengan tabib muda untuk memulihkan kalender langit dan menghentikan musim yang terus berulang.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Bulan Kedua',
        content: '''Penjaga mercusuar Lila melihat dua bulan di atas Desa Arunika. Warga menganggapnya pantulan awan, tetapi pasang laut berubah sebelum waktunya.

Tabib muda Ranu menemukan bunga yang hanya mekar saat purnama tumbuh di tengah siang. Mereka memutuskan memeriksa menara tua di bukit.''',
      ),
      NovelChapter(
        title: 'Kalender Langit',
        content: '''Menara menyimpan kalender bintang yang menunjukkan satu bulan telah bergeser dari orbitnya. Catatan lama menyebut penjaga sebelumnya pernah mengunci cahaya bulan dalam lensa.

Lila menemukan nama ibunya pada halaman terakhir. Ranu mengenali simbol yang sama dari buku obat desa.''',
      ),
      NovelChapter(
        title: 'Pasang yang Salah',
        content: '''Air laut naik saat bulan masih tinggi. Nelayan kehilangan perahu dan warga mengungsi ke sekolah yang berada di bukit.

Ranu merawat warga yang terluka, sementara Lila membunyikan sirene mercusuar. Cahaya menara berkedip mengikuti gerakan bulan kedua.''',
      ),
      NovelChapter(
        title: 'Lensa Ibu',
        content: '''Di ruang rahasia mercusuar, Lila menemukan lensa ibunya yang retak. Lensa itu menyimpan catatan bahwa ibunya pernah mengunci bulan demi menghentikan badai.

Ia tidak tahu bagaimana membuka segel tanpa mengulang bencana. Ranu berjanji mencari cara melalui catatan tumbuhan yang bereaksi pada cahaya.''',
      ),
      NovelChapter(
        title: 'Kebun Purnama',
        content: '''Ranu mengumpulkan tanaman yang berbunga di luar musim. Setiap tanaman memantulkan warna berbeda, membentuk pola seperti peta.

Pola itu mengarah ke gua pantai saat air surut. Lila dan Ranu turun sebelum pasang berikutnya.''',
      ),
      NovelChapter(
        title: 'Gua Cahaya',
        content: '''Di gua, mereka menemukan ukiran dua bulan dan sebuah mangkuk batu. Air di dalamnya memperlihatkan malam ketika ibu Lila mengaktifkan lensa.

Ia mengorbankan ingatan tentang langit agar desa selamat. Lila memahami ibunya bukan menghilang; ia melupakan tugasnya sendiri.''',
      ),
      NovelChapter(
        title: 'Surat yang Terlupa',
        content: '''Ibu Lila masih tinggal di desa, tetapi tidak mengingat masa lalu sebagai penjaga. Lila menunjukkan lensa, dan ibunya meminta waktu untuk menerima cerita itu.

Ranu mengingatkan bahwa membuka segel bukan berarti memaksa ibunya kembali menjadi orang lama. Mereka perlu mencari solusi tanpa menghapus pilihan.''',
      ),
      NovelChapter(
        title: 'Buku Ranu',
        content: '''Buku obat keluarga Ranu mencatat ramuan yang dapat memantulkan cahaya ke lensa tanpa memakai ingatan seseorang. Bahan terakhir hanya tumbuh di puncak saat dua bulan sejajar.

Mereka mengajak nelayan dan warga menyiapkan jalur aman. Tak ada yang ingin Lila menempuhnya sendirian.''',
      ),
      NovelChapter(
        title: 'Pendakian Puncak',
        content: '''Lila, Ranu, dan beberapa warga mendaki sebelum malam. Awan menutup jalur, sementara bulan kedua membuat arah kompas berubah.

Mereka menggunakan bunyi lonceng desa sebagai penuntun. Ranu membagikan obat untuk mencegah kelelahan, dan Lila menjaga lensa tetap tertutup.''',
      ),
      NovelChapter(
        title: 'Bunga Perak',
        content: '''Di puncak, bunga perak tumbuh di antara batu. Ranu memetik hanya satu, meninggalkan akar agar tanaman dapat tumbuh kembali.

Saat mereka turun, bulan pertama menghilang sementara. Warga mengira malam akan berakhir, tetapi pasang justru semakin tinggi.''',
      ),
      NovelChapter(
        title: 'Kota yang Terendam',
        content: '''Air memasuki bagian bawah desa. Warga mengangkat barang dan memindahkan persediaan ke balai bukit, bekerja tanpa menunggu perintah.

Ibu Lila membantu mengatur evakuasi meski belum mengingat masa lalu. Ia mengenali suara mercusuar dan meminta putrinya menyalakan sinyal panjang.''',
      ),
      NovelChapter(
        title: 'Ramuan Cahaya',
        content: '''Ranu meracik bunga perak dengan air laut dan minyak mercusuar. Campuran itu memancarkan cahaya lembut, cukup untuk mengisi retakan lensa.

Ia menyerahkan ramuan kepada Lila dan berkata hasilnya tidak dapat dipastikan. Mereka sepakat mencoba bersama, dengan warga menjaga menara.''',
      ),
      NovelChapter(
        title: 'Dua Penjaga',
        content: '''Lensa memerlukan dua orang untuk diselaraskan. Lila memegang bingkai, sementara ibunya memilih berdiri di sisi lain tanpa diminta mengingat apa pun.

Ranu membaca kalender langit dan menghitung saat bulan sejajar. Mereka menunggu hingga angin berhenti.''',
      ),
      NovelChapter(
        title: 'Malam Terpanjang',
        content: '''Bulan kedua berhenti di atas laut dan malam terasa tidak berakhir. Lensa menyerap cahaya, tetapi retakannya melebar setiap kali ombak menghantam menara.

Warga menahan pintu dan mengikat lampu mercusuar. Ranu terus membaca pergerakan bintang sambil membantu Lila menjaga fokus.''',
      ),
      NovelChapter(
        title: 'Ingatan Ibu',
        content: '''Ibu Lila mulai mengingat malam lama, termasuk rasa takut saat mengunci bulan. Ia hampir mundur, tetapi memilih tetap membantu karena keputusan kali ini miliknya.

Ia meminta Lila berjanji tidak mengorbankan ingatan siapa pun. Lila setuju dan memutar lensa mengikuti pola kalender.''',
      ),
      NovelChapter(
        title: 'Cahaya Terbelah',
        content: '''Ramuan menyala dan cahaya lensa terbagi menjadi dua jalur. Satu mengikuti bulan, satu lagi memantul ke laut.

Ranu menyadari keduanya harus bertemu di menara, bukan dipaksa menyatu. Lila mengubah sudut cermin dan cahaya mulai berputar perlahan.''',
      ),
      NovelChapter(
        title: 'Pasang Terakhir',
        content: '''Gelombang terakhir menerjang pantai, tetapi mercusuar menuntun kapal ke teluk aman. Warga menahan tanggul darurat hingga air mulai surut.

Bulan kedua bergerak kembali ke jalurnya. Lila melihat cahaya fajar pertama muncul tanpa lensa memakan ingatan siapa pun.''',
      ),
      NovelChapter(
        title: 'Pagi di Arunika',
        content: '''Desa memeriksa rumah dan membantu warga yang terdampak. Ibu Lila masih mengingat sebagian kisah, tetapi tidak dipaksa menjadi penjaga seperti dahulu.

Ranu mencatat ramuan dan cara merawat bunga perak. Mereka membangun kalender baru bersama para nelayan.''',
      ),
      NovelChapter(
        title: 'Janji di Mercusuar',
        content: '''Lila dan Ranu memperbaiki menara, kali ini dengan sistem yang dapat diawasi warga. Mereka berbicara tentang perasaan yang tumbuh selama perjalanan, tanpa terburu-buru menentukan masa depan.

Ranu berjanji tetap tinggal selama Lila menginginkannya. Lila menjawab bahwa ia ingin mereka memilih hari demi hari.''',
      ),
      NovelChapter(
        title: 'Bulan yang Utuh',
        content: '''Pada malam purnama berikutnya, hanya satu bulan terlihat di langit. Laut mengikuti pasang dengan tenang dan bunga-bunga kembali mekar pada waktunya.

Lila menjaga mercusuar bersama Ranu dan ibunya. Arunika tidak lagi bergantung pada satu penjaga; warganya belajar membaca langit dan menjaga satu sama lain.''',
      ),
    ],
  ),
];
