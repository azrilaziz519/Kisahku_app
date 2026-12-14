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
    'content': chapters.isEmpty ? '' : chapters.first.content,
    'chapterData': [
      for (var index = 0; index < chapters.length; index++)
        NovelChapter(
          title: chapters[index].title,
          content: chapters[index].content,
          illustration: chapters[index].illustration,
        ),
    ],
  };
}

const List<NovelStory> additionalNovelStories = [
  NovelStory(
    title: 'Takdir di Dunia yang Terulang',
    assetSlugOverride: 'takdir_di_dunia_yang_terulang',
    coverAssetSlugOverride: 'takdir_di_dunia_yang_terulang',
    author: 'Penulis KisahKu',
    genre: 'Isekai • Fantasi',
    synopsis: 'Ren Ardhian adalah pemuda berusia 19 tahun yang terbangun di dunia bernama Elarion. Dengan kemampuan Chrono Trace, ia dapat kembali ke titik waktu tertentu setelah kegagalan, tetapi setiap penggunaannya mengubah dunia di sekitarnya.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Terbangun di Dunia Asing',
        illustration: 'assets/story_illustrations/takdir_di_dunia_yang_terulang_bab_01.png',
        content: '''Suara burung terdengar dari kejauhan.

Angin pagi menyentuh wajah seorang pemuda yang terbaring di atas rerumputan. Perlahan, matanya terbuka. Cahaya matahari membuatnya menyipitkan mata sebelum akhirnya ia mencoba bangkit.

"Di mana... ini?"

Pemuda itu memegang kepalanya. Namanya Ren Ardhian. Ia berusia sembilan belas tahun dan seharusnya berada di kamarnya, di sebuah kota yang ramai.

Namun, sekarang ia berada di tengah padang rumput yang sangat luas. Tidak ada gedung tinggi. Tidak ada kendaraan. Tidak ada suara mesin. Hanya hamparan rumput, pepohonan, dan pegunungan di kejauhan.

Ren berdiri sambil membersihkan pakaiannya.

"Ini bukan tempat yang kukenal."

Ia memeriksa saku celananya. Ponselnya masih ada, tetapi tidak memiliki sinyal. Baterainya bahkan menunjukkan angka nol meskipun beberapa saat sebelumnya masih penuh.

"Bagus. Bahkan ponselku ikut mati."

Ren berjalan mengikuti jalan setapak. Setelah beberapa menit, ia menemukan papan kayu dengan tulisan yang tidak dikenalnya. Anehnya, ketika ia memperhatikan tulisan itu, maknanya perlahan muncul di dalam pikirannya.

SELAMAT DATANG DI WILAYAH KERAJAAN ELDORIA.

Ren berhenti.

"Kerajaan?"

Suara seseorang terdengar dari belakang.

"Hei! Kamu!"

Seorang gadis berambut perak berdiri beberapa meter darinya. Gadis itu mengenakan mantel biru tua dan membawa tas kecil.

"Siapa kamu? Kenapa berdiri sendirian di jalan perbatasan?"

Ren menunjuk dirinya sendiri.

"Aku?"

"Tentu saja. Memangnya ada orang lain?"

Namanya Ren. Ia tersesat. Gadis itu memperkenalkan diri sebagai Livia dan mengajaknya menuju kota Eldoria.

Sepanjang perjalanan, Livia menjelaskan bahwa dunia tersebut bernama Elarion. Ada lima kerajaan besar, dan setiap kerajaan memiliki sistem sihir yang berbeda.

Ketika matahari mulai tenggelam, mereka melihat kota besar dengan tembok batu menjulang tinggi.

"Itu Eldoria," kata Livia.

Namun, sebelum mereka mencapai gerbang, sebuah suara terdengar di dalam kepala Ren.

[SYSTEM NOTICE]

Kemampuan baru terdeteksi.

Nama: Chrono Trace

Status: Terkunci

Kondisi aktivasi: Belum diketahui.

Ren berhenti.

"Apa tadi?"

Livia menoleh.

"Kenapa?"

Ren menggeleng. "Tidak apa-apa."

Ia kembali melihat gerbang kota. Tanpa disadarinya, perjalanan yang baru dimulai itu akan mengubah seluruh kehidupannya.

Akhir Chapter 1''',
      ),
      NovelChapter(
        title: 'Kota yang Tidak Dikenal',
        content: '''Gerbang Eldoria terbuka lebar. Para penjaga memeriksa setiap orang yang hendak masuk.

Livia berjalan lebih dahulu, sementara Ren mengikutinya dari belakang.

"Jangan terlalu banyak bicara kepada penjaga," bisik Livia.

"Memangnya kenapa?"

"Mereka tidak terlalu suka orang asing yang tidak memiliki dokumen."

Ketika giliran mereka tiba, seorang penjaga bertubuh besar mengangkat tangannya.

"Berhenti. Identitas?"

Livia mengeluarkan kartu kecil. "Penduduk wilayah utara. Aku hanya mengantar orang ini."

"Namamu?"

"Ren."

"Asal?"

Ren terdiam. Ia tidak mungkin menjelaskan bahwa dirinya berasal dari dunia lain.

"Dari desa yang cukup jauh."

Setelah Livia menjelaskan bahwa Ren hanya membutuhkan tempat untuk beristirahat, mereka diizinkan masuk.

Kota Eldoria jauh lebih ramai daripada perkiraan Ren. Pedagang menjual berbagai makanan. Para petualang membawa senjata. Beberapa orang menggunakan sihir untuk membantu pekerjaan sehari-hari.

Ren berhenti di depan sebuah toko yang menjual kristal bercahaya.

"Apakah itu batu ajaib?"

"Namanya mana crystal. Biasanya digunakan sebagai sumber energi sihir."

"Jadi, sihir benar-benar ada di sini?"

Livia tertawa kecil.

Mereka menuju sebuah penginapan sederhana. Livia membayar kamar untuk satu malam dan memberikan sepotong roti kepada Ren.

"Makanlah. Besok kamu harus mencari pekerjaan kalau ingin tinggal lebih lama."

Malam semakin larut. Di dalam kamar, Ren duduk di tepi tempat tidur sambil memikirkan kemampuan misteriusnya.

"Chrono Trace?"

Tidak ada reaksi.

"Status?"

Tetap tidak ada jawaban.

Ren menghela napas dan berbaring. Namun, sebelum tertidur, cahaya kecil berwarna biru muncul di telapak tangannya. Cahaya itu membentuk sebuah simbol menyerupai jam.

Kemudian terdengar suara yang sama seperti sebelumnya.

[Chrono Trace: 1%]

Ren langsung bangkit.

"Apa sebenarnya kemampuan ini?"

Di luar jendela, bulan bersinar terang. Jauh di suatu tempat di dalam kota, seseorang mengamati kamar tempat Ren berada.

Akhir Chapter 2''',
      ),
      NovelChapter(
        title: 'Pertemuan dengan Gadis Berambut Perak',
        content: '''Pagi datang lebih cepat dari perkiraan Ren.

Ia turun menuju ruang makan penginapan dan menemukan Livia sedang duduk sendirian.

"Kamu terlambat," kata Livia.

"Memangnya kita punya janji?"

"Tentu saja. Aku akan membawamu ke Guild Petualang."

Ren duduk di hadapannya.

"Guild Petualang?"

"Tempat para petualang menerima pekerjaan. Kalau kamu tidak punya uang, itu salah satu cara terbaik untuk bertahan hidup."

Setelah sarapan, mereka berjalan menuju bangunan besar dengan papan bertuliskan Adventurer Guild. Di dalamnya terdapat banyak orang dengan perlengkapan berbeda.

Livia membawa Ren menuju meja pendaftaran.

"Dia ingin mendaftar," katanya kepada petugas.

Petugas memberikan formulir.

"Nama?"

"Ren Ardhian."

"Usia?"

"Sembilan belas."

"Jenis kemampuan?"

Ren terdiam. Ia tidak tahu apakah dirinya memiliki kemampuan sihir.

Petugas tersenyum.

"Kalau belum tahu, kita bisa melakukan pemeriksaan mana."

Ren mengikuti petugas menuju ruangan kecil. Di tengah ruangan terdapat kristal transparan.

"Letakkan tanganmu di atas kristal."

Ren menurut. Awalnya tidak terjadi apa-apa. Namun beberapa detik kemudian, kristal mengeluarkan cahaya biru yang semakin terang.

Petugas terkejut.

"Mustahil..."

"Ada apa?"

Petugas memanggil seorang penyihir senior. Setelah memeriksa kristal, penyihir itu berkata pelan.

"Ini bukan mana biasa. Ada sesuatu yang bercampur dengan aliran waktunya."

Penyihir menatap Ren cukup lama.

"Katakan, anak muda. Dari mana asalmu sebenarnya?"

Ren tidak menjawab.

Untuk pertama kalinya, ia menyadari bahwa keberadaannya mungkin bukan sesuatu yang biasa.

Akhir Chapter 3''',
      ),
      NovelChapter(
        title: 'Rahasia di Balik Lorong Kota',
        content: '''Setelah pemeriksaan, Ren mendapatkan kartu petualang tingkat paling rendah. Livia mengajaknya berkeliling kota untuk mencari perlengkapan.

Namun, ketika mereka melewati lorong sempit, seorang anak kecil berlari sambil meminta pertolongan.

"Tolong! Kakakku diculik!"

Livia langsung menghentikan langkah.

"Apa yang terjadi?"

Anak itu menunjuk ke arah bangunan tua. Ren dan Livia saling berpandangan sebelum mengikuti anak tersebut.

Mereka menemukan pintu kayu yang sedikit terbuka. Dari dalam terdengar suara beberapa orang sedang berbicara.

Livia mengeluarkan tongkat sihirnya.

"Kita harus berhati-hati."

Di dalam, mereka menemukan seorang gadis dikurung. Sebelum Livia mendekat, beberapa orang muncul dari balik ruangan.

"Siapa kalian?"

"Orang-orang yang akan menghentikan kalian."

Pertarungan pun dimulai. Ren tidak memiliki kemampuan bertarung dan hanya berusaha melindungi anak kecil.

Ketika salah satu penjahat mendekat, cahaya biru muncul di mata Ren.

[Chrono Trace terdeteksi.]

[Sinkronisasi waktu: 3%.]

Ren melihat gerakan lawannya seolah menjadi lebih lambat. Ia berhasil menghindar. Livia menggunakan sihir angin untuk menjatuhkan para penjahat.

Setelah semuanya selesai, mereka membebaskan gadis tersebut. Anak kecil itu memeluk kakaknya.

"Terima kasih!"

Ren tersenyum, tetapi ia masih memikirkan kejadian yang baru saja dialaminya. Kemampuan itu benar-benar bisa melihat sesuatu yang tidak bisa dilihat orang lain.

Akhir Chapter 4''',
      ),
      NovelChapter(
        title: 'Kemampuan yang Tidak Dipahami',
        content: '''Beberapa hari setelah kejadian di lorong kota, Ren mulai berlatih menggunakan mana. Livia membantunya memahami dasar-dasar sihir.

"Mana adalah energi yang mengalir dalam tubuh setiap makhluk hidup," jelas Livia.

"Kalau begitu, kenapa aku tidak bisa menggunakannya?"

"Bukan berarti kamu tidak bisa. Mungkin kamu hanya belum menemukan caranya."

Ren mencoba mengumpulkan energi pada telapak tangannya. Tidak berhasil. Ia mencoba lagi. Tetap gagal.

"Kamu terlalu memaksakan diri."

Ren duduk sambil menghela napas.

"Di dunia asalku, aku tidak pernah membayangkan harus belajar sihir."

Livia memperhatikannya.

"Kamu memang menyimpan banyak rahasia."

Malam itu, ketika Livia tertidur, Ren kembali mencoba membuka kemampuannya. Sebuah layar bercahaya muncul.

CHRONO TRACE

- Sinkronisasi: 5%
- Kemampuan utama: Terkunci
- Kemampuan pasif: Pengamatan waktu
- Kemampuan khusus: Belum diketahui

Tiba-tiba sebuah kalimat baru muncul.

[Peringatan: Keberadaan pengguna telah terdeteksi.]

Ren membeku.

"Siapa yang mendeteksiku?"

Tidak ada jawaban. Di luar penginapan, seorang pria berjubah hitam berdiri di atas atap bangunan.

"Jadi, pewaris waktu akhirnya muncul."

Akhir Chapter 5''',
      ),
      NovelChapter(
        title: 'Malam Penuh Misteri',
        content: '''Malam berikutnya, kota Eldoria mengadakan festival tahunan. Lampion memenuhi jalanan, musik terdengar dari alun-alun, dan para pedagang menjual berbagai makanan.

Livia mengajak Ren menikmati festival. Untuk pertama kalinya sejak datang ke dunia tersebut, Ren merasa sedikit bahagia.

Namun, suasana berubah ketika seluruh lampion tiba-tiba padam. Orang-orang mulai panik.

Dari arah gerbang terdengar ledakan. Livia segera mengeluarkan tongkatnya.

"Ada sesuatu yang menyerang kota!"

Di langit muncul lingkaran hitam yang perlahan membesar. Dari dalamnya keluar makhluk dengan tubuh seperti bayangan.

Livia menarik tangan Ren.

"Kita harus pergi!"

Namun Ren melihat seorang anak kecil yang terpisah dari keluarganya. Ia berlari untuk menolong anak itu.

Makhluk bayangan bergerak mendekatinya. Ren mencoba menghindar, tetapi tubuhnya terasa berat.

Kemudian simbol jam muncul di tangannya.

[Chrono Trace mencapai 10%.]

Dunia mendadak terasa sunyi. Suara, gerakan, dan debu di udara seolah berhenti sesaat.

Ren melihat jalan keluar yang sebelumnya tidak ia sadari. Ia membawa anak itu menuju tempat aman.

Ketika waktu kembali normal, Livia terkejut.

"Ren! Bagaimana kamu bisa sampai di sana?"

Ren hanya memandangi tangannya. Ia mulai memahami bahwa kekuatannya memiliki hubungan langsung dengan aliran waktu.

Akhir Chapter 6''',
      ),
      NovelChapter(
        title: 'Pengkhianatan di Tengah Perjalanan',
        content: '''Setelah serangan misterius, kerajaan mengirimkan pasukan untuk menyelidiki sumber gangguan. Ren dan Livia diminta membantu penyihir bernama Varen.

Sepanjang perjalanan, Varen terlihat sangat ramah. Namun, Ren merasa ada sesuatu yang tidak beres.

Pada malam ketiga, ketika mereka beristirahat, Ren mendengar percakapan.

"Apakah pemuda itu benar-benar memiliki kemampuan tersebut?"

"Benar. Kami sudah memastikannya."

"Kalau begitu, bawa dia hidup-hidup."

Ren membangunkan Livia. Namun semuanya sudah terlambat.

Varen berdiri di depan mereka dengan tongkat sihir terangkat.

"Maaf, Ren. Ada sesuatu yang harus kuambil darimu."

Livia berdiri melindungi Ren.

"Jadi selama ini kamu hanya memanfaatkan kami?"

"Aku hanya menjalankan perintah."

Ren mencoba menggunakan Chrono Trace, tetapi kemampuannya belum cukup kuat. Mereka berhasil melarikan diri setelah Livia menggunakan sihir penghalang.

Di tengah hutan, Ren bertanya.

"Kenapa mereka mengincarku?"

"Karena kekuatanmu mungkin berkaitan dengan sesuatu yang jauh lebih besar daripada kerajaan ini."

Akhir Chapter 7''',
      ),
      NovelChapter(
        title: 'Ingatan yang Hilang',
        content: '''Ren dan Livia menemukan tempat perlindungan di desa bernama Arvendale. Mereka bertemu perempuan tua bernama Elara yang bersedia membantu mereka.

Ketika melihat simbol di tangan Ren, Elara terkejut.

"Sudah lama sekali aku tidak melihat tanda seperti itu."

"Anda tahu apa artinya?"

"Tanda itu milik para penjaga waktu."

Menurut Elara, ratusan tahun lalu pernah ada kelompok penyihir yang bertugas menjaga keseimbangan waktu. Kelompok itu menghilang setelah sebuah peristiwa besar.

Ren bertanya apakah kemampuan itu bisa membawanya kembali ke dunia asal.

"Ada kemungkinan," jawab Elara.

"Bagaimana caranya?"

"Kamu harus menemukan Menara Waktu. Tetapi tempat itu sudah lama tersegel."

Elara memberikan sebuah buku tua. Di dalamnya terdapat gambar lima kristal yang tersebar di berbagai wilayah.

"Kelima kristal itu adalah kunci untuk membuka menara."

Ren membuka halaman berikutnya dan menemukan gambar seorang pria yang sangat mirip dengannya. Di bawah gambar tertulis nama: Ardhian — Penjaga Waktu Pertama.

Mengapa nama keluarganya tercatat dalam sejarah dunia ini?

Akhir Chapter 8''',
      ),
      NovelChapter(
        title: 'Rahasia Sang Penjaga Waktu',
        content: '''Ren mempelajari buku yang diberikan Elara. Ia menemukan bahwa para penjaga waktu dahulu memiliki kemampuan untuk melihat berbagai kemungkinan masa depan.

Kemampuan tersebut menghilang setelah seorang penjaga bernama Ardhian mengorbankan kekuatannya untuk menyegel sesuatu yang disebut Kekosongan.

Livia membaca halaman berikutnya.

"Jadi, kekuatan yang ada di tubuhmu mungkin berasal dari penjaga pertama?"

Ren mengangguk.

"Tapi kenapa aku bisa berada di dunia ini?"

Elara menjelaskan bahwa Menara Waktu pernah menciptakan celah antara dunia yang berbeda. Ren mungkin merupakan bagian dari peristiwa tersebut.

Sebelum pembicaraan berlanjut, tanah bergetar.

Dari kejauhan muncul cahaya merah. Sebuah suara menggema di seluruh desa.

"Penjaga waktu telah kembali."

Elara langsung berdiri.

"Dia sudah menemukan kalian."

Dari balik kabut muncul pria berjubah hitam yang sebelumnya mengawasi Ren.

"Akhirnya kita bertemu, pewaris Ardhian."

Ren mengangkat tangannya.

"Siapa kamu?"

Pria itu membuka tudung kepalanya.

"Aku adalah seseorang yang pernah menjadi penjaga waktu."

Ia tersenyum.

"Dan aku datang untuk mengakhiri semuanya."

Akhir Chapter 9''',
      ),
      NovelChapter(
        title: 'Takdir yang Berubah',
        content: '''Pertemuan dengan pria berjubah hitam menjadi awal pertarungan terbesar Ren. Pria itu memperkenalkan dirinya sebagai Noctis, mantan penjaga waktu yang telah kehilangan kepercayaannya terhadap dunia.

Menurut Noctis, waktu adalah sumber seluruh penderitaan. Ia ingin menghancurkan Menara Waktu agar manusia tidak lagi terikat oleh takdir.

"Kalau kamu ingin mengubah dunia, kenapa harus menghancurkannya?" tanya Ren.

"Karena dunia ini tidak pernah memberikan kesempatan kedua kepada mereka yang menderita."

Livia berdiri di samping Ren.

"Jangan dengarkan dia. Kita masih punya pilihan."

Noctis mengangkat tangannya. Cahaya hitam menyelimuti desa.

Ren merasakan Chrono Trace bereaksi.

[Sinkronisasi mencapai 25%.]

[Kemampuan baru terbuka: Temporal Step.]

Ren akhirnya mampu mengendalikan aliran waktunya untuk bergerak menghindari serangan, tetapi kekuatan Noctis jauh lebih besar.

Pertarungan berlangsung hingga malam. Ketika Ren hampir kehabisan tenaga, Livia menggabungkan sihirnya dengan kekuatan Ren.

Cahaya biru dan putih memenuhi langit. Noctis akhirnya mundur.

Sebelum menghilang, ia meninggalkan pesan.

"Temuilah aku di Menara Waktu. Di sana kamu akan mengetahui siapa sebenarnya dirimu."

Setelah semuanya selesai, Ren dan Livia duduk di atas bukit.

"Kamu masih ingin kembali ke dunia asalmu?" tanya Livia.

Ren memandang langit.

"Aku belum tahu."

"Kenapa?"

"Karena sekarang ada seseorang yang ingin kulindungi di dunia ini."

Livia tersenyum tipis.

Jauh di balik pegunungan, Menara Waktu mulai memancarkan cahaya.

"Pewaris telah ditemukan. Siklus berikutnya akan segera dimulai."

TAMAT — BUKU PERTAMA''',
      ),
    ],
  ),
  NovelStory(
    title: 'Bintang yang Jatuh untuk Kita',
    assetSlugOverride: 'bintang_yang_jatuh_untuk_kita',
    coverAssetSlugOverride: 'bintang_yang_jatuh_untuk_kita',
    author: 'Penulis KisahKu',
    genre: 'Romantis • Drama',
    synopsis: 'Adrian dan Kirana bertemu di ruang musik kampus dan menemukan keberanian untuk mengejar mimpi serta cinta melalui lagu-lagu sederhana.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Lagu di Ruang Kosong',
        content: '''Sore itu, hujan turun cukup deras di sekitar Universitas Arunika. Sebagian mahasiswa sudah meninggalkan kampus, sementara beberapa lainnya masih sibuk menyelesaikan tugas.

Di lantai tiga gedung kesenian, terdapat sebuah ruangan musik yang jarang digunakan. Ruangan itu tidak terlalu luas, dengan beberapa alat musik yang tersusun rapi di sudut ruangan.

Di dalamnya, seorang pemuda sedang duduk sendirian.

Namanya Adrian Pratama.

Ia mengenakan jaket hitam sederhana dengan gitar akustik di pangkuannya. Jari-jarinya perlahan memetik senar gitar, menghasilkan melodi yang terdengar tenang.

Namun, setiap kali mencoba menyelesaikan lagu tersebut, ia selalu berhenti pada bagian yang sama.

"Kenapa selalu berhenti di sini?" gumamnya.

Adrian menatap buku catatan di atas meja. Beberapa halaman dipenuhi coretan lirik, tetapi tidak ada satu pun yang benar-benar selesai.

Dulu, ia sangat menyukai musik. Bahkan, ia pernah bercita-cita menjadi musisi profesional.

Namun, semuanya berubah setelah ia gagal dalam sebuah kompetisi musik tahun lalu.

Sejak saat itu, ia mulai meragukan kemampuannya sendiri.

Tiba-tiba, suara pintu terbuka membuatnya menoleh.

"Maaf, aku mengganggu?"

Seorang perempuan berdiri di ambang pintu sambil membawa beberapa buku dan payung basah.

Adrian menggeleng.

"Enggak. Ada perlu?"

"Aku cuma mau berteduh. Di bawah hujannya deras banget."

Perempuan itu masuk dan duduk di kursi dekat jendela.

Namanya Kirana.

Setelah meletakkan buku-bukunya, Kirana memperhatikan gitar yang berada di pangkuan Adrian.

"Kamu bisa main gitar?"

"Sedikit."

"Sedikit? Tadi aku dengar dari luar. Menurutku bagus."

Adrian hanya tersenyum tipis.

"Belum selesai lagunya."

"Memangnya lagu itu tentang apa?"

Adrian terdiam sebentar.

"Entahlah. Aku juga belum tahu."

Kirana tertawa kecil.

"Bagaimana bisa membuat lagu kalau belum tahu ceritanya?"

"Kadang melodi muncul duluan. Ceritanya menyusul."

Ruangan kembali hening. Hanya suara hujan yang terdengar dari luar jendela.

Beberapa menit kemudian, Kirana mulai bersenandung pelan. Suaranya terdengar lembut dan jernih.

Adrian yang awalnya sibuk merapikan gitar langsung berhenti.

"Suaramu bagus."

Kirana menghentikan senandungnya.

"Ah, enggak juga."

"Serius. Kamu pernah ikut kompetisi menyanyi?"

Kirana menggeleng.

"Enggak pernah."

"Kenapa?"

Perempuan itu memainkan ujung lengan bajunya.

"Aku enggak terlalu suka menyanyi di depan banyak orang."

Adrian tidak langsung menjawab. Entah mengapa, kalimat itu terasa dekat dengan keadaan dirinya sendiri.

Ia memiliki kemampuan bermain musik, tetapi kehilangan keberanian untuk menunjukkannya.

Sementara Kirana memiliki suara indah, tetapi takut didengar banyak orang.

"Kamu sering ke sini?" tanya Kirana.

"Kadang-kadang."

"Besok masih ke sini?"

"Mungkin."

Kirana berdiri dan mengambil kembali buku-bukunya.

"Kalau begitu, sampai besok."

Adrian sedikit terkejut.

"Memangnya kamu mau ke sini lagi?"

Kirana tersenyum.

"Kalau ruangannya enggak dikunci."

Setelah Kirana pergi, Adrian kembali melihat buku catatannya.

Perlahan, ia menuliskan sebuah kalimat di halaman kosong.

*Ada seseorang yang datang ketika lagu ini belum selesai.*

Untuk pertama kalinya setelah sekian lama, Adrian kembali memainkan gitarnya.

Melodi yang sebelumnya selalu terhenti kini terdengar sedikit berbeda.''',
      ),
      NovelChapter(
        title: 'Gadis dengan Suara Indah',
        content: '''Keesokan harinya, Adrian kembali datang ke ruang musik. Ia sendiri tidak yakin mengapa memutuskan untuk datang lebih awal dari biasanya.

Mungkin karena ingin melanjutkan lagu yang kemarin.

Atau mungkin karena seseorang pernah mengatakan akan datang lagi.

"Kamu benar-benar datang."

Adrian menoleh. Kirana berdiri sambil membawa dua minuman.

"Katanya mungkin," jawab Adrian.

"Berarti hari ini kemungkinanmu jadi kenyataan."

Kirana meletakkan satu minuman di atas meja.

"Ini buat kamu."

"Kenapa?"

"Anggap saja ucapan terima kasih karena kemarin sudah mengizinkan aku berteduh."

Keduanya mulai berbincang sambil menikmati minuman.

Setelah beberapa saat, Kirana memperhatikan gitar Adrian.

"Kamu sedang membuat lagu?"

"Iya."

"Sudah ada judulnya?"

"Belum."

Kirana berpikir sebentar.

"Bagaimana kalau judulnya Ruang Kosong?"

"Kenapa?"

"Karena lagu ini dibuat di ruangan kosong."

Adrian tersenyum.

"Judul yang sederhana."

"Memangnya harus rumit?"

Adrian kemudian mulai memainkan melodi yang dibuatnya.

Kirana mendengarkan dengan saksama.

Ketika melodi hampir selesai, Kirana tiba-tiba bersenandung mengikuti nada gitar.

Adrian menghentikan permainannya.

"Kamu bisa mengikuti nadanya?"

Kirana terlihat malu.

"Sedikit."

"Coba ulangi."

"Enggak."

"Kenapa?"

"Aku malu."

Adrian meletakkan gitarnya.

"Aku juga sebenarnya sudah lama enggak memainkan lagu di depan orang lain."

Kirana menatapnya.

"Kenapa?"

Adrian akhirnya menceritakan kegagalannya dalam kompetisi tahun lalu. Ia merasa penampilannya tidak cukup bagus dan sejak saat itu kehilangan keberanian untuk tampil.

Kirana mendengarkan tanpa menyela.

Setelah selesai, ia berkata, "Berarti kamu berhenti karena takut gagal lagi?"

Adrian mengangguk.

"Kurang lebih begitu."

Kirana tersenyum kecil.

"Kalau begitu, kita punya masalah yang sama."

"Apa maksudnya?"

"Kamu takut bermain musik di depan orang lain, sedangkan aku takut menyanyi di depan banyak orang."

Keduanya tertawa kecil.

"Bagaimana kalau kita mencoba sesuatu?" kata Kirana.

"Apa?"

"Kamu bermain gitar, aku bernyanyi. Enggak perlu ada penonton. Cuma kita berdua."

Adrian berpikir beberapa saat.

"Oke. Kita coba."

Adrian mulai memainkan melodi dari awal. Kali ini, Kirana mengikuti nada tersebut dengan suara lembut.

Mereka beberapa kali melakukan kesalahan. Adrian salah memainkan kunci, sementara Kirana terkadang kehilangan nada.

Namun, tidak ada yang mempermasalahkannya.

Mereka hanya mengulang dan mencoba lagi.

Sampai akhirnya, sebuah melodi sederhana berhasil dimainkan dari awal hingga akhir.

Kirana tersenyum puas.

"Ternyata menyenangkan juga."

Adrian mengangguk.

"Iya."

Untuk pertama kalinya setelah sekian lama, Adrian merasa bahwa musik bukan lagi sesuatu yang harus ia takuti.''',
      ),
      NovelChapter(
        title: 'Tawaran Membuat Musik',
        content: '''Hari-hari berikutnya, ruang musik mulai menjadi tempat favorit Adrian dan Kirana.

Hampir setiap sore mereka bertemu. Adrian membawa gitar, sementara Kirana membawa buku catatan kecil berisi beberapa ide lirik.

Suatu siang, Adrian sedang duduk di kantin bersama sahabatnya, Rafael.

"Bro, akhir-akhir ini kamu sering menghilang," kata Rafael sambil mengaduk minumannya.

"Memangnya kenapa?"

"Biasanya pulang kuliah langsung ke parkiran. Sekarang malah sering ke gedung kesenian."

Adrian hanya mengangkat bahu.

"Main gitar."

Rafael menatapnya curiga.

"Sendirian?"

Adrian terdiam.

Rafael langsung menyeringai.

"Oalah."

"Apaan?"

"Jangan-jangan ada seseorang."

"Enggak ada."

"Jawaban orang yang sedang menyembunyikan sesuatu."

Adrian menggeleng sambil tertawa.

Sebelum Rafael melanjutkan godaannya, ponsel Adrian berbunyi. Sebuah pesan masuk dari Kirana.

*Adrian, nanti sore bisa ke ruang musik? Ada sesuatu yang mau aku tunjukkan.*

Adrian membalas singkat.

*Bisa.*

Sore harinya, Adrian tiba di ruang musik. Kirana sudah menunggunya sambil memegang selembar kertas.

"Aku punya kabar," kata Kirana.

"Kabar apa?"

"Kampus mengadakan festival musik bulan depan."

Adrian mengangguk.

"Terus?"

Kirana menunjukkan kertas pengumuman.

"Aku berpikir kita bisa ikut."

Adrian langsung terdiam.

"Ikut festival?"

"Iya. Kita tampil bersama."

Adrian menggeleng pelan.

"Aku belum siap."

"Kita masih punya waktu satu bulan."

"Aku sudah bilang, aku enggak yakin bisa."

Kirana menatapnya dengan tenang.

"Aku juga belum yakin bisa bernyanyi di depan banyak orang. Tapi kalau kita terus menunggu sampai benar-benar siap, mungkin kita enggak akan pernah mencoba."

Adrian tidak menjawab.

Kirana kemudian meletakkan kertas itu di atas meja.

"Enggak harus sekarang menjawabnya. Pikirkan dulu."

Beberapa hari kemudian, Adrian masih belum memberikan keputusan.

Sampai suatu sore, Rafael datang ke ruang musik untuk mencari Adrian.

Ia melihat Kirana sedang mencoba menyanyikan lagu yang mereka buat.

"Jadi ini orang yang bikin kamu sering menghilang?" kata Rafael.

Kirana terkejut.

Adrian langsung menoleh.

"Rafael!"

Rafael tertawa.

"Tenang, aku cuma bercanda."

Setelah berkenalan, Rafael mulai mendengarkan rencana mereka mengikuti festival.

"Menurutku kalian harus ikut," katanya.

Adrian menghela napas.

"Kamu gampang ngomong."

"Memang. Karena aku enggak perlu naik panggung."

Kirana tertawa mendengar jawaban itu.

Rafael kemudian menepuk bahu Adrian.

"Bro, dulu kamu selalu cerita ingin punya lagu sendiri. Sekarang kamu sudah mulai membuatnya lagi. Masa berhenti di tengah jalan?"

Adrian memandang gitarnya.

Ia teringat semua latihan yang sudah dilakukan bersama Kirana.

Akhirnya, ia mengangkat kepala.

"Baiklah. Kita ikut."

Kirana tersenyum lebar.

"Serius?"

Adrian mengangguk.

"Tapi kita harus latihan lebih rajin."

Kirana mengulurkan tangannya.

"Sepakat."

Adrian menyambut tangannya.

Tanpa mereka sadari, sebuah keputusan kecil itu akan membawa mereka menuju perjalanan yang jauh lebih besar.''',
      ),
      NovelChapter(
        title: 'Melodi Pertama',
        content: '''Sejak memutuskan mengikuti festival musik, kegiatan Adrian dan Kirana semakin padat.

Mereka harus membuat lagu sendiri, menentukan aransemen, dan mempersiapkan penampilan.

Awalnya, semua berjalan lancar.

Adrian membuat melodi, sementara Kirana mencoba menulis lirik.

Namun, setelah beberapa hari, mereka mulai mengalami kesulitan.

"Bagian ini masih kurang cocok," kata Adrian sambil memainkan gitar.

Kirana membaca kembali liriknya.

"Menurutku sudah bagus."

"Melodinya terlalu cepat untuk bagian ini."

"Kalau diperlambat, lagunya jadi membosankan."

Adrian menghela napas.

"Kita sudah mengulang bagian ini berkali-kali."

Kirana meletakkan pensilnya.

"Kalau kamu punya ide yang lebih bagus, bilang saja."

Adrian terdiam.

Suasana ruang musik mendadak terasa canggung.

Beberapa menit berlalu tanpa ada yang berbicara.

Akhirnya, Kirana berdiri.

"Aku mau beli minum dulu."

Ia keluar dari ruangan.

Adrian menatap kertas lirik di atas meja. Ia sadar bahwa dirinya terlalu memaksakan pendapat.

Tidak lama kemudian, Kirana kembali.

Adrian langsung berkata, "Maaf."

Kirana berhenti.

"Untuk apa?"

"Aku terlalu keras kepala."

Kirana tersenyum tipis.

"Aku juga. Seharusnya kita cari jalan tengah."

Mereka kembali duduk.

Kali ini, Adrian mencoba memainkan melodi dengan tempo lebih lambat. Kirana mulai menyesuaikan liriknya.

Satu jam berlalu.

Dua jam berlalu.

Hingga akhirnya, mereka menemukan susunan lagu yang terasa cocok.

Adrian memainkan gitar, lalu Kirana mulai bernyanyi.

Lagu itu menceritakan dua orang yang pernah kehilangan arah, tetapi perlahan menemukan alasan untuk melanjutkan perjalanan.

Ketika lagu selesai, keduanya saling memandang.

"Ini dia," kata Kirana.

Adrian mengangguk.

"Sepertinya sudah cocok."

"Judulnya apa?"

Adrian berpikir sebentar.

"Bagaimana kalau Melodi Pertama?"

Kirana tersenyum.

"Setuju."

Mereka kemudian merekam lagu itu menggunakan ponsel Adrian.

Hasil rekamannya masih sederhana. Ada beberapa bagian yang kurang rapi, tetapi mereka merasa puas.

Malamnya, Adrian mengirim rekaman itu kepada Rafael.

Beberapa menit kemudian, Rafael membalas.

*BRO, INI BAGUS BANGET. KALIAN HARUS TAMPIL!*

Adrian tertawa membaca pesan tersebut.

Ia kemudian mengirim pesan kepada Kirana.

*Rekaman kita ternyata lumayan.*

Kirana membalas.

*Bukan lumayan. Ini awal dari sesuatu yang bagus.*

Adrian membaca pesan itu beberapa kali.

Lalu tanpa sadar, ia tersenyum sendiri.''',
      ),
      NovelChapter(
        title: 'Festival Kampus',
        content: '''Hari festival musik akhirnya tiba.

Halaman utama Universitas Arunika dipenuhi mahasiswa. Panggung besar berdiri di tengah lapangan, dihiasi lampu dan dekorasi berwarna-warni.

Berbagai kelompok musik sudah bersiap menampilkan kemampuan mereka.

Di belakang panggung, Adrian sedang memeriksa gitarnya.

Sementara Kirana duduk di kursi sambil membaca lirik lagu mereka.

"Kamu gugup?" tanya Adrian.

Kirana mengangguk.

"Banget."

Adrian tersenyum kecil.

"Aku juga."

"Padahal kamu pernah ikut kompetisi."

"Justru karena itu."

Kirana menutup buku catatannya.

"Kita sudah latihan berhari-hari. Apa pun hasilnya, setidaknya kita sudah mencoba."

Adrian mengangguk.

Tak lama kemudian, Rafael datang membawa dua botol air mineral.

"Ini untuk para calon bintang kampus."

Adrian menerima salah satunya.

"Jangan berlebihan."

"Kalau kalian menang, jangan lupa traktir aku."

Kirana tertawa.

Satu per satu peserta mulai tampil.

Semakin dekat giliran mereka, semakin terasa gugupnya Adrian.

Ketika panitia memanggil nama mereka, Kirana berdiri perlahan.

"Siap?"

Adrian mengangguk.

Mereka naik ke atas panggung.

Lampu panggung menyinari wajah keduanya. Dari atas sana, Adrian bisa melihat ratusan mahasiswa yang memenuhi halaman kampus.

Tangannya terasa sedikit kaku saat memegang gitar.

Kirana berdiri di sampingnya.

"Adrian," bisiknya.

Adrian menoleh.

"Kita nyanyi untuk diri kita sendiri dulu."

Kalimat sederhana itu membuat Adrian sedikit lebih tenang.

Ia mulai memainkan melodi pertama.

Suara gitar terdengar memenuhi panggung.

Kirana menarik napas dan mulai bernyanyi.

Awalnya suaranya sedikit bergetar. Namun, setelah beberapa baris, ia mulai menemukan kepercayaan dirinya.

Adrian mengikuti setiap nada dengan permainan gitar yang stabil.

Mereka membawakan lagu berjudul Melodi Pertama.

Ketika lagu selesai, suasana hening sesaat.

Kemudian tepuk tangan terdengar dari seluruh penjuru lapangan.

Kirana terlihat terkejut.

Adrian tersenyum kepadanya.

Mereka membungkukkan badan sebagai tanda terima kasih.

Setelah turun dari panggung, Rafael langsung menghampiri mereka.

"WOI! KALIAN KEREN BANGET!"

Kirana tertawa sambil menutupi wajahnya.

"Aku tadi hampir lupa lirik."

"Tapi enggak ada yang tahu," jawab Rafael.

Adrian memandang panggung yang masih dipenuhi peserta.

Untuk pertama kalinya setelah sekian lama, ia berhasil tampil di depan banyak orang tanpa merasa harus melarikan diri.

Mereka memang tidak memenangkan festival tersebut.

Namun, bagi Adrian dan Kirana, penampilan hari itu adalah kemenangan tersendiri.''',
      ),
      NovelChapter(
        title: 'Perasaan di Balik Lirik',
        content: '''Setelah festival berakhir, hubungan Adrian dan Kirana menjadi semakin dekat.

Mereka tidak hanya bertemu untuk latihan musik, tetapi juga mulai menghabiskan waktu bersama di luar kegiatan kampus.

Suatu sore, keduanya duduk di taman universitas.

Kirana sedang membaca sebuah buku, sementara Adrian sibuk memainkan gantungan kunci berbentuk gitar.

"Adrian."

"Hm?"

"Kamu pernah suka sama seseorang?"

Adrian hampir menjatuhkan gantungan kuncinya.

"Kenapa tiba-tiba bertanya begitu?"

"Enggak apa-apa. Cuma penasaran."

Adrian berpikir sejenak.

"Pernah."

"Siapa?"

"Rahasia."

Kirana tertawa.

"Pel it."

Adrian balik bertanya.

"Kalau kamu?"

Kirana menutup bukunya.

"Pernah juga."

"Siapa?"

"Rahasia."

Keduanya tertawa.

Namun, setelah beberapa saat, Kirana kembali berbicara.

"Menurutmu, bagaimana cara mengetahui kalau kita benar-benar menyukai seseorang?"

Adrian memandang langit sore.

"Mungkin ketika kita mulai memikirkan orang itu bahkan saat sedang melakukan hal lain."

Kirana terdiam.

"Seperti apa?"

"Misalnya, ketika menemukan sesuatu yang menarik, kita langsung ingin menceritakannya kepada orang tersebut."

Kirana menunduk sambil tersenyum kecil.

"Kalau begitu, mungkin aku mengerti."

Adrian menoleh.

"Maksudnya?"

"Enggak jadi."

Beberapa hari kemudian, Kirana mulai menulis lirik baru.

Berbeda dari lagu sebelumnya, lirik kali ini terasa lebih personal.

Ia menulis tentang seseorang yang datang tanpa direncanakan, tetapi perlahan menjadi bagian penting dalam hidupnya.

Saat Adrian membacanya, ia terdiam cukup lama.

"Lirik ini bagus," katanya.

Kirana tersenyum.

"Benarkah?"

"Iya. Terasa lebih jujur."

Adrian kemudian memainkan beberapa nada untuk menyesuaikan lirik tersebut.

Mereka menghabiskan sore dengan menyusun lagu baru.

Tanpa disadari, Adrian mulai menyadari sesuatu.

Ia merasa lebih bersemangat ketika bertemu Kirana.

Ia selalu menantikan pesan darinya.

Dan setiap kali mereka berpisah, ia berharap waktu bisa berjalan sedikit lebih lambat.

Namun, Adrian belum berani mengatakan apa pun.

Ia takut jika perasaannya mengubah hubungan mereka.

Sementara Kirana juga menyimpan sesuatu yang belum berani ia ungkapkan.''',
      ),
      NovelChapter(
        title: 'Kesempatan yang Datang',
        content: '''Suatu pagi, Adrian mendapatkan pesan dari salah satu panitia festival musik sebelumnya.

Pesan tersebut berisi informasi mengenai sebuah program pencarian musisi muda yang diadakan oleh perusahaan rekaman independen.

Program itu memberikan kesempatan kepada peserta terpilih untuk mengikuti pelatihan dan rekaman profesional.

Adrian membaca pesan tersebut berulang kali.

Ia tidak menyangka bisa mendapatkan kesempatan seperti itu.

"Kenapa serius banget?" tanya Rafael yang duduk di sebelahnya.

Adrian menunjukkan ponselnya.

Rafael langsung membelalakkan mata.

"Ini kesempatan besar, bro!"

"Iya, tapi seleksinya di Jakarta."

"Terus?"

"Kalau lolos, aku harus tinggal di sana beberapa bulan."

Rafael mengangguk.

"Memangnya itu buruk?"

Adrian terdiam.

Ia tahu kesempatan seperti ini tidak datang setiap hari. Namun, ia juga mulai memikirkan Kirana.

Sore harinya, Adrian menceritakan hal tersebut kepada Kirana.

Kirana tampak senang.

"Adrian, ini bagus banget!"

"Kamu benar-benar berpikir begitu?"

"Tentu. Kamu sudah lama ingin menjadi musisi profesional."

"Tapi kalau aku lolos, aku mungkin harus pergi."

Kirana terdiam sebentar.

Kemudian ia tersenyum.

"Kalau itu memang impianmu, kamu harus mencoba."

Adrian memandangnya.

"Kamu enggak keberatan?"

Kirana menggeleng.

"Aku mungkin akan kangen latihan bersama kamu. Tapi aku enggak mau menjadi alasan kamu melewatkan kesempatan."

Adrian tidak tahu harus menjawab apa.

Beberapa hari kemudian, ia mengirimkan formulir pendaftaran beserta rekaman musiknya.

Setelah melewati tahap seleksi awal, Adrian mendapatkan undangan audisi langsung.

Ia berhasil lolos ke tahap berikutnya.

Kabar tersebut membuat Rafael sangat senang.

Namun, ada satu hal yang belum diketahui Adrian.

Pada hari yang sama, Kirana juga menerima pesan dari sebuah komunitas musik yang sedang mencari penyanyi untuk program pelatihan di kota lain.

Kirana memandang pesan itu cukup lama.

Ia ingin mencoba, tetapi belum yakin dengan kemampuannya.

Untuk pertama kalinya, keduanya memiliki kesempatan besar yang mungkin membawa mereka ke arah berbeda.''',
      ),
      NovelChapter(
        title: 'Jalan yang Berbeda',
        content: '''Hari-hari menjelang keberangkatan Adrian terasa berbeda.

Mereka masih bertemu di ruang musik, tetapi pembicaraan tentang masa depan mulai sering muncul.

Adrian harus mempersiapkan audisi di Jakarta.

Sementara Kirana mulai mempertimbangkan tawaran pelatihan menyanyi di Bandung.

Awalnya, mereka berusaha bersikap biasa.

Namun, semakin dekat waktunya, semakin sulit menyembunyikan perasaan masing-masing.

Suatu sore, Kirana datang terlambat ke ruang musik.

Adrian sedang memainkan gitar ketika ia masuk.

"Maaf, tadi ada urusan."

"Enggak apa-apa."

Kirana duduk di kursinya.

Adrian memperhatikan wajahnya.

"Kamu kenapa?"

Kirana mengeluarkan ponselnya dan menunjukkan sebuah pesan.

"Aku dapat tawaran pelatihan musik di Bandung."

Adrian terdiam.

"Serius?"

Kirana mengangguk.

"Programnya berlangsung beberapa bulan."

"Itu bagus."

"Tapi aku masih bingung."

"Kenapa?"

Kirana memainkan ujung rambutnya.

"Aku takut enggak bisa."

Adrian meletakkan gitarnya.

"Kirana, kamu ingat waktu pertama kali bernyanyi di ruang ini?"

Kirana mengangguk.

"Waktu itu kamu bahkan enggak berani menyelesaikan satu lagu."

"Iya."

"Tapi sekarang kamu sudah tampil di depan banyak orang. Kamu sudah berkembang jauh."

Kirana tersenyum tipis.

"Kamu juga."

Adrian mengangguk.

Mereka terdiam cukup lama.

Akhirnya, Kirana berkata, "Sepertinya kita akan sibuk dengan jalan masing-masing."

"Sepertinya begitu."

"Takut?"

Adrian tertawa kecil.

"Jujur, iya."

Kirana menatapnya.

"Aku juga."

Adrian ingin mengatakan bahwa ia tidak ingin berjauhan. Namun, ia tahu mereka tidak boleh mengorbankan impian hanya karena takut menghadapi perubahan.

"Kita tetap bisa saling mendukung," kata Adrian.

Kirana mengangguk.

"Iya."

Malam itu, mereka membuat kesepakatan sederhana.

Apa pun yang terjadi, mereka tidak akan berhenti membuat musik.

Jarak mungkin akan mengubah kebiasaan mereka, tetapi tidak harus menghapus semua hal yang telah mereka bangun.''',
      ),
      NovelChapter(
        title: 'Lagu untuk Seseorang',
        content: '''Adrian akhirnya berangkat ke Jakarta untuk mengikuti program musik.

Sementara Kirana memulai pelatihan menyanyinya di Bandung.

Hari-hari mereka menjadi lebih sibuk.

Adrian harus mengikuti jadwal latihan, belajar teknik produksi musik, dan membuat beberapa lagu baru.

Kirana juga memiliki jadwal latihan vokal yang padat.

Awalnya, mereka masih sering bertukar pesan.

Namun, seiring berjalannya waktu, percakapan mereka mulai berkurang.

Bukan karena bertengkar, melainkan karena kesibukan masing-masing.

Suatu malam, Adrian duduk sendirian di kamar tempat tinggalnya.

Ia membuka buku catatan lama yang selalu dibawanya.

Di halaman pertama, terdapat kalimat yang pernah ia tulis setelah bertemu Kirana.

*Ada seseorang yang datang ketika lagu ini belum selesai.*

Adrian tersenyum kecil.

Ia mengambil gitar dan mulai menyusun melodi baru.

Kali ini, ia tidak ingin membuat lagu tentang kehilangan atau kegagalan.

Ia ingin membuat lagu tentang seseorang yang telah membantunya menemukan kembali keberanian.

Seseorang yang membuat ruang musik kosong terasa lebih hidup.

Adrian menulis lirik demi lirik hingga larut malam.

Beberapa hari kemudian, ia mengirimkan rekaman lagu tersebut kepada Kirana.

Pesannya sederhana.

*Aku membuat lagu baru. Coba dengarkan.*

Kirana menerima rekaman itu saat sedang beristirahat setelah latihan.

Ia memasang earphone dan mulai mendengarkan.

Melodi pertama membuatnya terdiam.

Liriknya terasa begitu dekat dengan perjalanan mereka.

Ketika lagu selesai, Kirana langsung menghubungi Adrian.

"Halo?"

"Adrian."

"Iya?"

"Aku sudah dengar lagunya."

"Bagaimana?"

Kirana tersenyum.

"Bagus banget."

Adrian menghela napas lega.

"Syukurlah."

"Judulnya apa?"

Adrian terdiam sebentar.

"Belum ada."

Kirana melihat layar ponselnya sambil berpikir.

"Bagaimana kalau Lagu untuk Seseorang?"

Adrian tersenyum.

"Kenapa?"

"Karena rasanya memang seperti lagu yang dibuat untuk seseorang."

Adrian tidak langsung menjawab.

Kemudian ia berkata pelan, "Memang."

Kirana terdiam.

Untuk beberapa saat, tidak ada yang berbicara.

Akhirnya, Adrian mengumpulkan keberanian.

"Kirana, ada sesuatu yang ingin aku sampaikan."

"Apa?"

"Aku senang pernah bertemu kamu. Kalau waktu itu kamu enggak datang ke ruang musik, mungkin aku masih belum berani bermain gitar sampai sekarang."

Kirana tersenyum.

"Aku juga senang bertemu kamu."

Adrian menarik napas.

"Dan sepertinya, perasaanku ke kamu sudah lebih dari sekadar teman bermusik."

Di seberang telepon, Kirana terdiam.

Beberapa detik kemudian, ia menjawab.

"Adrian, aku juga merasakan hal yang sama."

Adrian tersenyum lega.

Mereka tidak membuat janji yang berlebihan.

Mereka hanya sepakat untuk saling mengenal lebih jauh dan tetap mendukung impian masing-masing.

Malam itu, Adrian kembali membuka buku catatannya.

Ia menambahkan satu kalimat di bawah lirik yang telah dibuatnya.

*Tidak semua pertemuan harus berakhir ketika dua orang berjalan ke arah berbeda.*''',
      ),
      NovelChapter(
        title: 'Bintang yang Jatuh untuk Kita',
        content: '''Enam bulan berlalu sejak Adrian dan Kirana memulai perjalanan masing-masing.

Banyak hal berubah selama waktu itu.

Adrian berhasil menyelesaikan program musiknya di Jakarta. Ia mendapatkan kesempatan untuk merekam sebuah lagu secara profesional.

Sementara Kirana berhasil menyelesaikan pelatihan menyanyinya di Bandung dan mulai berani tampil dalam beberapa acara musik.

Keduanya semakin berkembang.

Namun, ada satu hal yang belum berubah.

Mereka masih menyimpan impian untuk membuat lagu bersama.

Suatu hari, Adrian mendapatkan kabar bahwa Universitas Arunika akan mengadakan festival musik tahunan.

Ia langsung menghubungi Kirana.

"Kirana, kamu sudah lihat pengumuman kampus?"

"Belum. Memangnya ada apa?"

"Festival musik tahunan. Bagaimana kalau kita tampil lagi?"

Kirana tertawa kecil.

"Kamu mau mengulang kenangan lama?"

"Bukan cuma mengulang. Kali ini kita harus membuat sesuatu yang lebih bagus."

Kirana berpikir sebentar.

"Baiklah. Aku ikut."

Beberapa minggu kemudian, mereka kembali bertemu di kampus.

Ruang musik yang dahulu menjadi tempat pertemuan pertama mereka kini terasa berbeda.

Adrian berdiri di dekat jendela sambil memegang gitar.

Kirana masuk dengan membawa buku catatan.

"Sudah lama enggak ke sini," katanya.

Adrian tersenyum.

"Iya. Banyak kenangan di tempat ini."

Kirana duduk di kursi yang sama seperti dulu.

"Jadi, lagu apa yang mau kita buat?"

Adrian membuka buku catatannya.

"Aku sebenarnya sudah punya konsep."

Ia menunjukkan beberapa halaman berisi lirik dan melodi.

Kirana mulai membacanya.

Judulnya tertulis besar di bagian atas halaman.

**Bintang yang Jatuh untuk Kita.**

Kirana tersenyum.

"Judulnya bagus."

"Aku ingin lagu ini menceritakan perjalanan kita."

"Perjalanan yang mana?"

"Dua orang yang awalnya sama-sama takut mengejar impian, lalu saling membantu untuk berani mencoba."

Kirana mengangguk.

"Sepertinya aku suka."

Mereka mulai mengerjakan lagu tersebut.

Kali ini, prosesnya terasa jauh lebih mudah. Adrian sudah lebih percaya diri memainkan musik, sementara Kirana tidak lagi terlalu takut menggunakan suaranya.

Hari demi hari berlalu hingga lagu itu akhirnya selesai.

Pada malam festival, halaman kampus dipenuhi mahasiswa.

Lampu panggung menyala terang.

Adrian dan Kirana berdiri di belakang panggung, menunggu giliran tampil.

"Masih gugup?" tanya Adrian.

Kirana mengangguk.

"Sedikit."

Adrian tersenyum.

"Dulu kamu juga mengatakan hal yang sama."

"Dan kamu juga."

Mereka tertawa.

Ketika nama mereka dipanggil, keduanya naik ke atas panggung.

Adrian duduk di kursi yang telah disediakan. Kirana berdiri di sampingnya.

Sebelum mulai bermain, Adrian mendekatkan mikrofon.

"Selamat malam semuanya. Lagu yang akan kami bawakan malam ini memiliki cerita yang cukup berarti bagi kami."

Ia menoleh sebentar kepada Kirana.

"Lagu ini tentang keberanian, impian, dan seseorang yang hadir ketika kita hampir menyerah."

Kirana tersenyum.

Adrian mulai memetik gitar.

Melodi pertama terdengar memenuhi lapangan.

Kirana mulai bernyanyi.

Kali ini, suaranya terdengar jauh lebih kuat dibandingkan penampilan pertama mereka.

Adrian memainkan gitar dengan penuh percaya diri.

Di tengah lagu, Kirana menatap Adrian sambil tersenyum.

Adrian membalas senyum itu.

Mereka tidak lagi menjadi dua orang yang takut menunjukkan kemampuan masing-masing.

Mereka telah tumbuh menjadi pribadi yang lebih berani.

Ketika lagu selesai, tepuk tangan memenuhi seluruh halaman kampus.

Adrian dan Kirana membungkukkan badan.

Malam itu, mereka berhasil memenangkan penghargaan penampilan terbaik.

Namun, penghargaan tersebut bukanlah hal terpenting bagi mereka.

Setelah acara selesai, keduanya berjalan menuju taman kampus.

Langit malam terlihat cerah. Beberapa bintang tampak menghiasi langit.

Kirana berhenti dan menatap ke atas.

"Adrian."

"Hm?"

"Menurutmu, apakah semua impian bisa terwujud?"

Adrian berpikir sebentar.

"Mungkin enggak semuanya. Tapi selama kita mau mencoba, setidaknya kita punya kesempatan untuk mendekatinya."

Kirana tersenyum.

"Dulu aku bahkan enggak berani bernyanyi di depan satu orang."

"Dan sekarang kamu sudah tampil di depan banyak orang."

"Karena ada seseorang yang selalu percaya padaku."

Adrian menatap Kirana.

"Aku juga bisa kembali bermain musik karena seseorang."

Keduanya saling tersenyum.

Adrian kemudian mengulurkan tangannya.

"Kirana, mau terus berjalan bersama denganku? Bukan hanya sebagai teman bermusik, tetapi juga sebagai seseorang yang ingin aku perjuangkan."

Kirana menerima uluran tangannya.

"Selama kita tetap saling mendukung, aku mau."

Adrian tersenyum.

Mereka kembali berjalan menyusuri taman kampus.

Di atas sana, sebuah bintang melintas sebentar di langit malam.

Kirana menunjuk ke arahnya.

"Lihat! Bintang jatuh!"

Adrian ikut melihat ke atas.

"Katanya kalau melihat bintang jatuh, kita boleh membuat permintaan."

Kirana tertawa.

"Kamu mau meminta apa?"

Adrian menatapnya sebentar sebelum menjawab.

"Aku sudah mendapatkan sesuatu yang dulu tidak pernah terpikirkan."

"Apa?"

"Keberanian untuk mengejar impian, dan seseorang yang membuat perjalanan ini terasa lebih berarti."

Kirana tersenyum.

Malam itu, mereka tidak tahu seperti apa masa depan yang menunggu.

Mungkin akan ada kesulitan baru, jarak, kegagalan, dan banyak hal yang harus diperjuangkan.

Namun, mereka tidak lagi takut menghadapinya.

Karena sekarang mereka mengerti bahwa cinta bukan berarti harus menghentikan impian seseorang.

Cinta adalah tentang saling mendukung agar masing-masing dapat tumbuh menjadi pribadi yang lebih baik.

Dan di antara jutaan bintang yang menghiasi langit malam, ada satu cerita sederhana tentang dua orang yang menemukan jalan mereka melalui musik.

**Tamat.**''',
      ),
    ],
  ),
  NovelStory(
    title: 'Tidak Ada Jalan Keluar',
    assetSlugOverride: 'tidak_ada_jalan_keluar',
    coverAssetSlugOverride: 'tidak_ada_jalan_keluar',
    author: 'Penulis KisahKu',
    genre: 'Psychological Horror • Supernatural • Mystery • Survival',
    synopsis: 'Arka dan teman-temannya memasuki kota Elaris yang tidak tercatat di peta. Untuk bertahan hidup, mereka harus patuh pada aturan jimat pelindung saat makhluk-makhluk bernama Smilers datang pada malam hari.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Kota yang Tidak Ada di Peta',
        illustration:
            'assets/story_illustrations/tidak_ada_jalan_keluar_bab_01.png',
        content: '''Suara musik terdengar dari speaker mobil yang melaju di jalanan panjang.

Arka duduk di kursi penumpang depan sambil memperhatikan pemandangan di luar jendela. Di kursi belakang, Reno sedang sibuk memainkan ponselnya, sementara Dika mengemudi dengan satu tangan.

"Berapa lama lagi?" tanya Arka.

Dika melirik layar navigasi.

"Menurut GPS, sekitar dua jam."

"Dari tadi dua jam terus."

"Namanya juga perjalanan, Ka. Bukan teleportasi."

Reno tertawa kecil dari belakang.

"Kalau tahu begini, mending aku naik kereta."

"Kalau kamu naik kereta, siapa yang bayar bensin?" balas Dika.

Mereka bertiga tertawa.

Perjalanan itu seharusnya sederhana. Mereka berencana mengunjungi sebuah kota wisata yang berada cukup jauh dari tempat tinggal mereka. Tidak ada yang istimewa dari perjalanan tersebut, setidaknya sampai mereka menemukan sebuah persimpangan yang tidak tercatat di GPS.

"Eh, itu jalan baru?" tanya Reno.

Dika memperlambat mobil.

Di sebelah kiri terdapat jalan kecil yang diapit pepohonan tinggi. Sebuah papan kayu berdiri di pinggir jalan. Tulisan pada papan itu sudah hampir hilang dimakan usia.

Arka mencondongkan tubuhnya.

"ELARIS?"

"Ada yang tahu tempat itu?" tanya Dika.

Reno melihat ponselnya.

"Nggak ada sinyal. Tapi nama kotanya juga nggak muncul di peta."

Dika mengangkat bahu.

"Mungkin jalan pintas."

"Jangan sembarangan," kata Arka.

Namun Dika sudah membelokkan mobil.

Lima belas menit kemudian, mereka tiba di sebuah kota kecil. Bangunannya tua, tetapi masih terawat. Ada toko kelontong, restoran kecil, kantor polisi, dan beberapa rumah dengan halaman luas.

Yang aneh adalah suasananya. Tidak ada kendaraan melintas. Tidak ada anak-anak bermain. Bahkan tidak terdengar suara anjing.

Hanya ada beberapa orang yang berdiri di depan rumah masing-masing. Mereka memperhatikan mobil Arka dengan tatapan aneh.

"Kenapa mereka melihat kita begitu?" tanya Reno.

"Mungkin jarang ada pendatang," jawab Dika.

Arka tidak menjawab. Ia memperhatikan seorang pria tua yang berdiri di depan sebuah toko. Pria itu menatap mobil mereka tanpa berkedip.

Ketika mobil berhenti di depan sebuah restoran, seorang perempuan muda keluar menghampiri.

"Pendatang baru?"

Dika mengangguk. "Iya. Kami mencari jalan menuju kota sebelah."

Perempuan itu terdiam.

"Kalian datang dari mana?"

"Jalan utama."

Kemudian ia bertanya serius.

"Kalian sudah mencoba keluar?"

"Belum. Memangnya kenapa?"

"Namaku Nadia. Sebaiknya kalian jangan pergi dulu."

Dika menganggap perkataan Nadia sebagai lelucon. Ia kembali masuk ke mobil dan meminta Arka menunjukkan arah melalui GPS.

Mereka memilih jalan yang sama dengan jalur kedatangan. Lima belas menit berlalu, lalu dua puluh menit. Tiba-tiba Arka melihat papan kayu yang sama.

Di depan mereka tertulis: SELAMAT DATANG DI ELARIS.

Dika memutar mobil dan mencoba jalan lain. Jalan lurus, jalan menanjak, bahkan jalan kecil di antara pepohonan. Hasilnya selalu sama. Mereka kembali ke kota.

"Ini tidak masuk akal!" Dika memukul kemudi.

Matahari mulai tenggelam. Langit berubah menjadi jingga gelap. Mereka akhirnya kembali ke pusat kota.

Nadia sudah menunggu di depan restoran.

"Kalian sudah mengerti sekarang?"

"Apa sebenarnya tempat ini?"

Nadia memandang langit.

"Kalian harus mencari rumah untuk malam ini."

Sebelum Nadia menjawab alasan mereka, lonceng terdengar dari menara kota.

Dong. Dong. Dong.

Penduduk langsung menghentikan kegiatan dan berlari ke rumah masing-masing. Nadia menarik Arka.

"Masuk! Sekarang!"

Mereka berlari menuju rumah besar dekat restoran. Nadia membuka pintu, menyuruh mereka masuk, lalu mengunci pintu dan menutup tirai.

Di dekat pintu tergantung sebuah batu pipih dengan ukiran aneh.

"Itu jimat pelindung," kata Nadia. "Selama benda itu tergantung di rumah, mereka tidak bisa masuk."

"Mereka siapa?" tanya Reno.

Nadia tidak menjawab. Malam semakin gelap.

Tiba-tiba terdengar ketukan.

Tok. Tok. Tok.

Suara perempuan terdengar dari balik pintu.

"Permisi... Apakah ada orang di dalam?"

Kemudian suara itu memanggil, "Arka..."

Arka membeku. Suara lain memanggil Reno, seolah ibunya sendiri berada di luar.

Dari balik jendela terlihat seorang perempuan bergaun putih. Wajahnya pucat, rambutnya panjang, dan senyumannya terlalu lebar.

"Jangan pernah melihat mereka terlalu lama," kata Nadia.

Ketukan dan panggilan terus terdengar hingga menjelang pagi. Ketika matahari muncul, jalanan kembali kosong.

Di seberang jalan, perempuan bergaun putih masih menatap Arka. Ia menunjuk ke arah jendela, lalu mengucapkan tanpa suara:

"Kita bertemu lagi."

Nadia menatap jalanan cukup lama.

"Sepertinya mereka sudah mengenalmu."

— AKHIR CHAPTER 1 —''',
      ),
      NovelChapter(
        title: 'Lonceng Ketiga',
        content: '''Pagi hari di Elaris terasa berbeda dari malam sebelumnya. Burung berkicau dan penduduk mulai beraktivitas seolah tidak pernah terjadi apa pun.

Bagi Arka dan kedua temannya, pagi itu adalah awal mimpi buruk yang panjang.

Dika duduk di meja makan sambil menatap Nadia.

"Aku mau penjelasan."

Nadia menuangkan air ke gelas.

"Penjelasan tentang apa?"

"Tempat ini. Monster itu. Jimat. Semuanya."

Nadia meletakkan teko.

"Kalian tidak akan langsung memahami semuanya dalam satu pagi."

"Setidaknya beri tahu kami cara keluar."

"Kalau ada cara keluar, menurutmu kenapa kami masih di sini?"

Dika tidak menjawab.

Nadia membawa mereka kepada Dimas, penduduk yang bertugas menjaga keamanan kota.

Dimas menjelaskan bahwa makhluk itu disebut Smilers. Mereka muncul setelah matahari terbenam, mengetuk pintu, dan mencoba memancing manusia keluar.

"Kalau kita mengunci pintu dan memasang jimat, kita aman?" tanya Arka.

"Selama jimat bekerja dan kalian tidak melanggar aturan perlindungan," jawab Dimas.

"Bagaimana kalau ada yang membuka pintu?"

"Jangan pernah mencobanya."

Siang hari Arka berjalan melewati jalan utama bersama Nadia. Banyak penduduk memperhatikan kedatangannya. Di depan balai kota ada papan foto orang yang pernah datang ke Elaris.

Arka melihat foto seorang anak laki-laki. Ia mengenali wajah itu.

"Ini siapa?"

"Daniel," jawab Nadia. "Dia datang sekitar dua tahun lalu."

"Dia masih di sini?"

"Kami tidak pernah menemukan jasadnya."

Di bagian belakang foto tercantum tanggal yang membuat Arka terdiam. Foto itu diambil dua puluh tahun sebelumnya.

Sore harinya mereka kembali ke rumah dan Nadia memeriksa jimat.

"Kenapa selalu memeriksanya?" tanya Reno.

"Karena benda ini alasan kita masih hidup."

Malam kembali tiba. Mereka berada di dalam rumah sebelum lonceng berbunyi.

Dong. Dong. Dong.

Seseorang berhenti tepat di depan pintu.

"Selamat malam."

Dimas?

"Nadia, aku perlu bicara."

Nadia menegang. Ia tidak membuka pintu.

"Siapa kamu?"

Kemudian terdengar suara anak kecil.

"Nadia... tolong aku."

Nadia langsung mundur.

"Kak Nadia..."

"Aku kedinginan."

Wajah Nadia pucat. "Adikku sudah meninggal sebelum aku datang ke kota ini."

Dari luar, suara anak itu tertawa.

"Kak Nadia... aku tahu kamu masih mengingat apa yang terjadi malam itu."

Kemudian terdengar suara yang sangat mirip Arka.

"Jangan percaya Nadia."

Arka membeku. Nadia perlahan menoleh kepadanya. Untuk pertama kalinya sejak mereka bertemu, ia terlihat benar-benar takut.

— AKHIR CHAPTER 2 —''',
      ),
      NovelChapter(
        title: 'Jangan Buka Pintu',
        content: '''Suasana rumah mendadak terasa jauh lebih dingin.

Arka berdiri beberapa langkah dari Nadia. Suara yang terdengar dari luar tadi benar-benar menyerupai suaranya sendiri.

"Jangan percaya Nadia."

Kalimat itu terus terngiang di kepalanya.

Dika mendekati jendela dan memastikan tirainya tertutup rapat.

"Jadi, apa maksud suara tadi?" tanyanya.

Nadia duduk di kursi dengan wajah pucat.

"Mereka bisa meniru suara manusia."

"Termasuk suara Arka?"

"Iya."

Reno menggeleng tidak percaya.

"Kalau begitu, bagaimana kita tahu orang yang kita ajak bicara benar-benar manusia?"

Nadia tidak menjawab.

Tiba-tiba terdengar suara ketukan dari pintu belakang.

*Tok... Tok... Tok...*

"Arka?"

Kali ini suara tersebut berasal dari luar.

Suara seorang laki-laki.

"Aku tahu kamu ada di dalam."

Arka mengenali suara itu.

Itu suara ayahnya.

Namun ayah Arka sudah meninggal tiga tahun lalu.

"Ka, jangan dengarkan," bisik Dika.

Suara itu kembali terdengar.

"Ayah cuma mau bicara sebentar."

Arka menundukkan kepala.

Nadia mendekatinya.

"Monster itu mungkin mengetahui sesuatu tentang masa lalumu. Tapi bukan berarti dia mengenalmu."

Ketukan berhenti.

Beberapa saat kemudian terdengar suara langkah kaki menjauh.

Pagi harinya, Dimas datang ke rumah Nadia.

Ia membawa sebuah kotak kayu kecil.

"Kalian harus melihat sesuatu."

Di dalam kotak terdapat beberapa foto lama.

Foto-foto tersebut memperlihatkan kota Elaris pada masa lalu. Ada foto penduduk, bangunan, dan sebuah menara lonceng.

Namun satu foto membuat Arka terdiam.

Foto seorang anak laki-laki berdiri di depan rumah tua.

Wajahnya sangat mirip dengan Arka.

"Siapa anak ini?" tanya Arka.

Dimas melihat foto tersebut.

"Namanya tidak diketahui."

"Foto ini diambil kapan?"

Dimas membalik foto itu.

"Tahun 1987."

Arka memandangnya tidak percaya.

Ia bahkan belum lahir pada tahun tersebut.

Dimas kemudian mengambil kembali foto itu.

"Sepertinya Elaris memang punya alasan khusus mengapa kalian datang ke sini."

**— Akhir Chapter 3 —**''',
      ),
      NovelChapter(
        title: 'Wajah di Balik Jendela',
        content: '''Hari-hari berikutnya berjalan dengan penuh ketidakpastian.

Arka mulai terbiasa dengan kehidupan di Elaris. Setiap pagi ia membantu Dimas memperbaiki rumah-rumah kosong. Setiap sore ia memastikan semua jimat masih terpasang.

Namun pikirannya selalu tertuju pada foto tahun 1987.

Mengapa ada seseorang yang mirip dengannya di foto tersebut?

Suatu siang, Arka menemui Maya, seorang gadis yang tinggal tidak jauh dari balai kota.

Maya dikenal sebagai penduduk yang jarang berbicara dengan orang lain.

"Kamu pernah melihat foto lama di kantor Dimas?" tanya Arka.

Maya mengangguk.

"Foto anak laki-laki itu?"

Arka terkejut.

"Kamu tahu?"

Maya menatapnya beberapa detik.

"Karena aku pernah melihat anak itu."

"Di mana?"

Maya menunjuk ke arah sebuah rumah kosong.

"Di sana."

Malam itu, Arka tidak bisa tidur.

Ia mendengar suara benda jatuh dari ruang tengah.

Ketika keluar kamar, ia melihat jendela sedikit terbuka.

Padahal Nadia sudah memastikan seluruh jendela tertutup sebelum malam.

Arka mendekatinya.

Di luar berdiri seorang laki-laki dengan wajah yang sangat mirip dengannya.

Laki-laki itu mengenakan pakaian yang sama.

Bahkan memiliki luka kecil di dekat alis yang sama dengan Arka.

Sosok tersebut tersenyum.

"Kamu masih belum ingat?"

Arka mundur.

"Siapa kamu?"

Sosok itu tidak menjawab.

Ia hanya mengangkat tangannya dan menunjuk ke arah belakang Arka.

Arka menoleh.

Tidak ada siapa-siapa.

Ketika kembali melihat jendela, sosok itu sudah menghilang.

Keesokan harinya Arka menceritakan semuanya kepada Nadia.

Nadia terlihat semakin khawatir.

"Jangan pernah mendekati rumah kosong itu."

"Kenapa?"

"Karena rumah itu pernah menjadi tempat tinggal seseorang yang menghilang."

"Siapa?"

Nadia menatapnya.

"Orang yang wajahnya sama persis denganmu."

**— Akhir Chapter 4 —**''',
      ),
      NovelChapter(
        title: 'Rumah yang Kosong',
        content: '''Rumah kosong tersebut berada di ujung jalan kecil.

Bangunannya lebih tua dibandingkan rumah lain. Cat dindingnya mengelupas dan sebagian jendelanya tertutup papan kayu.

Menurut Nadia, rumah itu sudah tidak dihuni selama puluhan tahun.

Namun setiap malam, beberapa penduduk mengaku mendengar suara orang berbicara dari dalamnya.

Arka tidak bisa mengabaikan rasa penasarannya.

Pagi itu ia mengajak Nadia dan Reno untuk memeriksa rumah tersebut.

"Kalau ada sesuatu di dalam, kita langsung keluar," kata Nadia.

Reno mengangguk.

"Setuju. Aku tidak mau mati hanya karena rasa penasaran."

Mereka masuk melalui pintu depan.

Ruangan pertama dipenuhi debu dan perabot lama.

Di dinding terdapat kalender yang menunjukkan tahun 1987.

Arka berjalan menuju ruang keluarga.

Di atas meja terdapat sebuah buku catatan.

Ia membukanya.

Halaman pertama berisi tulisan:

*Hari ke-1.*

*Kami tiba di kota ini tanpa mengetahui apa pun. Penduduk mengatakan kami tidak bisa keluar. Awalnya kami tidak percaya.*

*Namun malam pertama mengubah semuanya.*

Arka membalik halaman berikutnya.

*Hari ke-15.*

*Jimat melindungi rumah kami. Tetapi aku mulai menyadari bahwa monster-monster itu tidak selalu berada di luar.*

Nadia membaca tulisan tersebut.

"Maksudnya apa?"

Arka membalik halaman terakhir.

Di sana terdapat sebuah kalimat yang ditulis dengan tinta merah:

**JANGAN PERCAYA KEPADA ORANG YANG TIDAK MEMILIKI BAYANGAN.**

Tiba-tiba terdengar suara pintu tertutup.

Mereka bertiga menoleh.

Di depan pintu berdiri seorang pria tua.

"Kalian seharusnya tidak berada di sini."

Arka mengenal wajahnya.

Itu Pak Adrian, pemimpin penduduk Elaris.

Pak Adrian menatap buku catatan di tangan Arka.

"Lupakan apa yang kalian baca."

"Kenapa?" tanya Arka.

Pak Adrian tidak menjawab.

Ia hanya berkata:

"Karena beberapa kebenaran lebih berbahaya daripada monster di luar sana."

**— Akhir Chapter 5 —**''',
      ),
      NovelChapter(
        title: 'Jimat Terakhir',
        content: '''Pak Adrian membawa mereka kembali ke balai kota.

Ia terlihat marah, tetapi berusaha menahan emosinya.

"Rumah itu bukan tempat untuk mencari jawaban."

Arka meletakkan buku catatan di atas meja.

"Kalau begitu, berikan kami jawaban."

Pak Adrian menatapnya lama.

"Kalian pikir aku tidak pernah mencoba keluar?"

Ia membuka sebuah lemari besi.

Di dalamnya terdapat puluhan benda berbentuk batu dengan ukiran yang sama seperti jimat pelindung.

"Semua jimat ini ditemukan oleh penduduk pertama Elaris."

"Di mana?" tanya Nadia.

"Di dalam hutan."

Pak Adrian menjelaskan bahwa puluhan tahun lalu, penduduk menemukan sebuah bangunan batu di tengah hutan. Di dalam bangunan itu terdapat benda-benda tersebut.

Sejak saat itu, mereka mulai menggunakan jimat untuk melindungi rumah.

"Apakah jimat ini bisa dihancurkan?" tanya Reno.

Pak Adrian menggeleng.

"Kami pernah mencoba. Tidak ada yang berhasil."

Arka memperhatikan salah satu jimat di dalam lemari.

Ukirannya berbeda.

Ada simbol berbentuk lingkaran dengan garis melintang.

"Kenapa yang ini berbeda?"

Pak Adrian langsung menutup lemari.

"Jangan sentuh benda itu."

Malamnya, seluruh penduduk sudah berada di dalam rumah.

Arka sedang duduk bersama Nadia ketika terdengar suara benda jatuh dari ruang tengah.

Mereka berdua keluar kamar.

Jimat yang tergantung di dekat pintu terlihat bergoyang.

Nadia mendekat.

"Aneh. Tidak ada angin."

Tiba-tiba muncul suara retakan kecil.

*Klik.*

Sebuah garis tipis muncul di permukaan batu.

Nadia langsung mundur.

"Arka..."

Mereka menatap jimat tersebut.

Retakannya semakin panjang.

Kemudian sebuah suara terdengar dari luar.

"Terima kasih."

Arka menoleh ke arah jendela.

Di balik tirai, terlihat bayangan seseorang sedang berdiri.

Suara itu kembali terdengar.

"Akhirnya kami bisa masuk."

**— Akhir Chapter 6 —**''',
      ),
      NovelChapter(
        title: 'Mereka Ada di Antara Kita',
        content: '''Pagi berikutnya, Dimas datang membawa kabar buruk.

Sebuah keluarga menghilang dari rumah mereka.

Tidak ada tanda kerusakan. Tidak ada pintu yang terbuka. Bahkan jimat di rumah tersebut masih tergantung dengan sempurna.

Hanya ada satu benda yang tertinggal.

Sebuah foto keluarga.

Dalam foto itu terdapat empat orang.

Namun ketika Dimas menghitung penghuni rumah tersebut, jumlahnya seharusnya lima.

"Siapa yang tidak ada?" tanya Arka.

Dimas menunjuk seorang anak perempuan dalam foto.

"Namanya Lila."

Nadia terlihat terkejut.

"Lila? Bukankah dia sudah tinggal bersama keluarganya sejak minggu lalu?"

Dimas menggeleng.

"Menurut catatan penduduk, dia tidak pernah tinggal di sana."

Arka memeriksa foto tersebut.

Di bagian belakang terdapat tulisan:

*Jangan biarkan dia tidur di kamarmu.*

Hari itu penduduk mulai saling mencurigai.

Beberapa orang mengaku melihat wajah yang sama di tempat berbeda. Ada yang mengatakan temannya tiba-tiba memiliki kebiasaan aneh. Ada pula yang merasa seseorang di rumahnya bukan orang yang sama seperti kemarin.

Reno mulai takut.

"Bagaimana kalau salah satu dari kita bukan manusia?"

Dika mencoba tertawa.

"Jangan mulai berpikir aneh."

Namun Nadia tidak ikut tertawa.

Ia membuka buku catatannya.

"Aku menemukan sesuatu."

Ia menunjukkan beberapa catatan tentang penduduk yang menghilang.

"Ada pola. Setiap kali seseorang menghilang, selalu ada orang lain yang mengaku mengenalnya."

Arka membaca catatan tersebut.

"Jadi mereka bisa menggantikan manusia?"

Nadia mengangguk.

"Tapi aku belum tahu bagaimana caranya."

Malam itu Arka melihat sesuatu di ruang makan.

Dika sedang duduk sendirian.

Padahal Dika seharusnya berada di kamar bersama Reno.

Arka memanggilnya.

"Dik?"

Sosok itu menoleh.

Ia tersenyum.

"Kenapa, Ka?"

Arka merasa ada sesuatu yang salah.

Ia memperhatikan bayangan sosok itu di lantai.

Tidak ada bayangan.

Arka perlahan mundur.

Sosok tersebut masih tersenyum.

Kemudian ia berkata:

"Jangan khawatir. Aku sudah lama berada di sini."

Lampu ruang makan tiba-tiba padam.

Ketika menyala kembali, ruangan itu kosong.

**— Akhir Chapter 7 —**''',
      ),
      NovelChapter(
        title: 'Rahasia Hutan Elaris',
        content: '''Arka tidak bisa melupakan kejadian malam sebelumnya.

Ia mulai memahami bahwa ancaman Elaris jauh lebih besar daripada monster yang berjalan di jalanan.

Pagi itu ia mengumpulkan Nadia dan Reno.

"Kita harus mencari bangunan di hutan."

Nadia langsung menolak.

"Itu terlalu berbahaya."

"Kalau kita terus menunggu, kita tidak akan pernah tahu apa pun."

Reno menghela napas.

"Aku sebenarnya ingin hidup tenang. Tapi sepertinya itu tidak mungkin di kota ini."

Akhirnya mereka memutuskan pergi bersama Dimas.

Perjalanan menuju hutan membutuhkan waktu beberapa jam.

Semakin jauh mereka berjalan, semakin sedikit suara yang terdengar.

Tidak ada burung.

Tidak ada serangga.

Bahkan angin terasa berhenti.

Setelah melewati sebuah sungai kecil, mereka menemukan bangunan batu tua.

Bangunan itu memiliki simbol yang sama seperti jimat pelindung.

Dimas terlihat terkejut.

"Ini tempatnya."

Arka menyentuh dinding batu.

Ada tulisan yang hampir tidak terbaca.

Nadia membersihkan debu yang menutupinya.

Tulisan tersebut berbunyi:

**KAMI MEMBERI MEREKA TEMPAT TINGGAL. MEREKA MEMBERI KAMI MALAM YANG PANJANG.**

Mereka memasuki bangunan.

Di dalamnya terdapat ruangan besar yang dipenuhi foto.

Arka mendekati salah satu dinding.

Ada foto penduduk lama.

Foto Pak Adrian.

Foto Nadia.

Foto Dimas.

Dan foto Arka.

Namun ada sesuatu yang lebih aneh.

Foto Arka memperlihatkan dirinya sedang berdiri di depan bangunan tersebut.

Di bawah foto tertulis:

**PENDATANG PERTAMA — 1987.**

Arka mundur.

"Ini tidak mungkin."

Dimas terlihat gelisah.

Kemudian sebuah suara terdengar dari belakang mereka.

"Kalian akhirnya datang juga."

Mereka berbalik.

Pak Adrian berdiri di pintu bangunan.

Ia memandang Arka.

"Kau seharusnya tidak pernah kembali ke sini."

**— Akhir Chapter 8 —**''',
      ),
      NovelChapter(
        title: 'Malam Tanpa Perlindungan',
        content: '''Pak Adrian akhirnya mengakui bahwa ia mengetahui keberadaan bangunan batu tersebut.

Ia juga mengetahui bahwa foto Arka bukan sekadar kebetulan.

Namun sebelum ia sempat menjelaskan lebih jauh, terdengar suara lonceng dari kejauhan.

Mereka segera kembali ke kota.

Langit sudah gelap.

Ketika sampai di pusat kota, keadaan jauh lebih kacau dibandingkan malam-malam sebelumnya.

Beberapa rumah tidak memiliki lampu.

Penduduk berlarian menuju tempat perlindungan.

Dimas melihat sebuah rumah dengan pintu terbuka.

"Jimatnya hilang!"

Arka melihat ke arah rumah itu.

Di dalamnya terdapat seorang perempuan yang sedang berdiri diam.

Di belakang perempuan itu ada dua sosok yang tersenyum.

Nadia menarik Arka.

"Jangan mendekat!"

Mereka berlari menuju rumah terdekat.

Tidak lama kemudian, suara ketukan terdengar.

Namun kali ini bukan hanya satu pintu.

Ketukan terdengar dari seluruh penjuru rumah.

*Tok... Tok... Tok...*

Suara-suara mulai bermunculan.

Ada yang memanggil nama.

Ada yang menangis.

Ada yang meminta pertolongan.

Kemudian terdengar suara Pak Adrian dari luar.

"Nadia! Buka pintunya!"

Nadia menatap Arka.

"Dia seharusnya berada di balai kota."

Suara itu kembali terdengar.

"Aku tahu kalian di dalam!"

Arka mengintip melalui celah tirai.

Pak Adrian berdiri di halaman.

Tetapi ada sesuatu yang aneh.

Bayangannya terlihat mengarah ke tempat yang salah.

Arka mundur.

"Itu bukan Pak Adrian."

Tiba-tiba suara lain terdengar dari dalam rumah.

"Benar."

Mereka semua menoleh.

Pak Adrian yang asli berdiri di lorong.

Wajahnya penuh ketakutan.

"Jangan lihat jendela."

Arka menatapnya.

"Bagaimana Anda bisa masuk?"

Pak Adrian tidak menjawab.

Ia menunjuk ke arah pintu belakang.

Di sana terdapat jimat yang sudah terlepas dari gantungannya.

Kemudian lampu padam.

Suara langkah kaki terdengar di dalam rumah.

Seseorang sedang berjalan menuju ruang tengah.

Nadia berbisik:

"Jangan bergerak."

Dalam kegelapan, terdengar suara Arka.

"Teman-teman?"

Namun Arka sedang berdiri tepat di samping Nadia.

Suara itu kembali terdengar.

"Aku di sini."

Kemudian muncul suara lain dari arah berbeda.

"Aku juga di sini."

Mereka menyadari bahwa ada lebih dari satu sosok yang menggunakan suara Arka.

**— Akhir Chapter 9 —**''',
      ),
      NovelChapter(
        title: 'Tidak Ada Jalan Keluar',
        content: '''[Bennington Triangle: Vermont's Unsolved Mystery Where 5 People Vanished (1945-1950) - Vermont's Very Best Stories and Legends](https://images.openai.com/static-rsc-4/fmPguwSKL0anHJVZLWEKid1tlQB5Xv1P9CxOL5b_aH8cyhfeh9eQiZBjoFolC_bgEWV1FksQnTa-BZR7GS06IilZmVEHq62tDEzCQSVtEXASmS10Y4waSH5o_zo_qi-yEKPgAmf5JJ31Eh_m6dAnS6Q9RfWU2c6dbqHwQNZOKrY?purpose=inline)

[vermonter.com](https://www.vermonter.com/vermonts-bennington-triangle/?utm_source=chatgpt.com)

Pagi akhirnya tiba.

Namun tidak semua orang berhasil melewati malam tersebut.

Beberapa rumah ditemukan kosong. Sebagian penduduk tidak diketahui keberadaannya. Dan untuk pertama kalinya, jimat di beberapa rumah benar-benar tidak lagi memberikan perlindungan.

Arka duduk di depan balai kota.

Ia memikirkan semua kejadian yang telah dialaminya.

Foto tahun 1987.

Sosok yang memiliki wajahnya.

Bangunan batu di hutan.

Dan Pak Adrian yang sepertinya mengetahui segalanya.

Nadia datang membawa sebuah amplop.

"Aku menemukan ini di ruang kerja Pak Adrian."

Arka membuka amplop tersebut.

Di dalamnya terdapat sebuah surat.

Tulisan di dalamnya terlihat sudah sangat tua.

*Untuk siapa pun yang membaca surat ini.*

*Jika seseorang bernama Arka datang ke Elaris, jangan biarkan dia menemukan bangunan di hutan.*

*Dia bukan pendatang biasa.*

*Dia pernah berada di sini sebelumnya.*

Arka membaca surat itu berulang kali.

"Apa maksudnya aku pernah berada di sini?"

Nadia menggeleng.

"Aku juga tidak tahu."

Arka kemudian menemui Pak Adrian.

Pria tua itu sedang duduk sendirian di dalam balai kota.

"Kita perlu bicara."

Pak Adrian menatapnya.

"Aku tahu."

"Siapa aku sebenarnya?"

Pak Adrian terdiam cukup lama.

Kemudian ia membuka sebuah laci dan mengeluarkan foto lama.

Foto seorang anak laki-laki berdiri di depan menara lonceng.

Arka mengenali wajah tersebut.

Itu dirinya.

"Foto ini diambil tahun 1987," kata Pak Adrian.

"Bagaimana mungkin?"

Pak Adrian menarik napas panjang.

"Ada orang-orang yang datang ke kota ini sekali. Ada yang datang dua kali. Dan ada yang seharusnya tidak pernah datang."

"Jelaskan."

Pak Adrian berdiri dan berjalan menuju jendela.

"Elaris tidak memilih orang secara acak."

Arka menatapnya.

"Jadi kota ini memilihku?"

Pak Adrian mengangguk.

"Tapi aku tidak tahu alasannya."

Sore harinya, Arka memutuskan melakukan satu percobaan terakhir.

Ia membawa mobil yang ditinggalkan penduduk lama.

Nadia dan Reno ikut bersamanya.

Mereka melewati jalan utama.

Kali ini mereka tidak menemukan papan selamat datang.

Mereka terus melaju.

Lima belas menit.

Tiga puluh menit.

Satu jam.

Kemudian mereka melihat sebuah papan.

Namun tulisan pada papan itu berbeda.

**SELAMAT DATANG DI KOTA AMBARA.**

Reno langsung bersorak.

"Kita berhasil!"

Nadia tersenyum untuk pertama kalinya setelah sekian lama.

Namun Arka tidak ikut bergembira.

Ia memperhatikan pemandangan di luar jendela.

Ada sesuatu yang terasa tidak asing.

Sebuah rumah tua.

Sebuah pohon besar.

Sebuah halte kecil.

Ia pernah melihat semuanya.

Mobil terus melaju sampai akhirnya berhenti di depan sebuah rumah.

Arka turun.

Ia mengenali rumah itu.

Rumah masa kecilnya.

Namun rumah tersebut seharusnya berada ratusan kilometer dari tempat itu.

Pintu rumah terbuka perlahan.

Seorang perempuan tua keluar.

Arka membeku.

Itu ibunya.

Ibunya yang sudah meninggal bertahun-tahun lalu.

Perempuan itu tersenyum.

"Arka, akhirnya kamu pulang."

Nadia dan Reno berdiri di belakangnya.

"Ka, siapa itu?" tanya Reno.

Arka tidak menjawab.

Ibunya melangkah mendekat.

"Kamu sudah lama pergi."

Arka mundur.

Tiba-tiba suara lonceng terdengar.

*Dong...*

Arka menoleh ke arah jalan.

Di kejauhan, terlihat menara lonceng Elaris.

*Dong...*

Nadia mulai panik.

"Arka, kita harus pergi!"

*Dong...*

Arka kembali melihat rumah di depannya.

Ibunya sudah tidak ada.

Sebagai gantinya, berdiri seorang perempuan bergaun putih.

Perempuan yang pertama kali mereka lihat pada malam kedatangan.

Ia tersenyum.

Kemudian berkata:

"Selamat datang kembali."

Di tempat lain, Pak Adrian sedang berada di dalam ruang bawah tanah balai kota.

Ia membuka sebuah buku besar yang selama ini disembunyikannya.

Pada halaman terakhir terdapat daftar nama.

Nama-nama orang yang pernah datang ke Elaris.

Sebagian dicoret.

Sebagian diberi tanda silang.

Namun satu nama masih tertulis dengan tinta hitam.

**ARKA — KEDATANGAN KETIGA.**

Pak Adrian menutup buku tersebut.

Kemudian ia mendengar suara dari belakang.

"Apakah dia sudah mengingat semuanya?"

Pak Adrian menoleh.

Seorang perempuan berdiri di sudut ruangan.

Wajahnya sama persis dengan Nadia.

Namun Nadia sedang berada bersama Arka di luar kota.

Pak Adrian menundukkan kepala.

"Belum."

Perempuan itu tersenyum.

"Kalau begitu, biarkan permainan ini berlanjut."

Lampu ruang bawah tanah padam.

Dan dari kejauhan, lonceng kembali berbunyi.

**— AKHIR SEASON 1 —**''',
      ),
    ],
  ),
  NovelStory(
    title: 'Raja Terakhir dari Dunia Kelam',
    assetSlugOverride: 'raja_terakhir_dari_dunia_kelam',
    coverAssetSlugOverride: 'raja_terakhir_dari_dunia_kelam',
    author: 'Penulis KisahKu',
    genre: 'Isekai • Dark Fantasy • Action • Adventure • Kingdom Building',
    synopsis: 'Aldrich terbangun di dunia Eternal Dominion sebagai Undead Overlord ketika server ditutup. Ia harus membangun kembali kekuatan dan memimpin NPC yang kini hidup nyata.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'HARI TERAKHIR ETERNAL DOMINION',
        illustration: 'assets/story_illustrations/raja_terakhir_dari_dunia_kelam_bab_01.png',
        content: '''Jam digital di sudut layar menunjukkan pukul 23.47.

Aldrich duduk di kursi gaming-nya sambil menatap monitor komputer. Di layar tersebut, sebuah kastil raksasa berdiri di tengah dataran tandus yang diselimuti kabut ungu.

Kastil itu bernama Nekropolis.

Tempat tersebut bukan sekadar bangunan biasa. Nekropolis adalah markas guild Eclipse, guild yang telah dibangun Aldrich bersama teman-temannya selama delapan tahun.

Namun, sekarang semuanya akan berakhir.

Sebuah pengumuman muncul di tengah layar.

**[NOTICE]**

*Eternal Dominion akan menghentikan seluruh layanan dalam waktu 13 menit.*

Aldrich menghela napas.

"Delapan tahun... akhirnya selesai juga."

Ia menggerakkan mouse dan membuka daftar anggota guild.

Dari puluhan anggota yang dahulu aktif, hanya namanya yang masih berstatus online.

Teman-temannya sudah berhenti bermain satu per satu. Ada yang sibuk bekerja, melanjutkan pendidikan, atau sekadar kehilangan minat.

Aldrich sendiri tidak pernah benar-benar meninggalkan permainan itu.

Ia membuka menu karakter.

**[CHARACTER STATUS]**

Nama: Aldrich

Level: 100

Ras: Undead Overlord

Kelas: Supreme Sorcerer

Guild: Eclipse

Title: Last Sovereign

Status: Online

"Setidaknya aku bisa melihat semuanya untuk terakhir kali."

Aldrich mengarahkan karakternya menuju ruang singgasana.

Di sana terdapat lima NPC penjaga utama yang dibuatnya dengan sangat teliti.

Seraphina, Valerian, Elowen, Grom, dan para penjaga lainnya.

Mereka memang hanya karakter buatan dalam permainan. Tetapi Aldrich menghabiskan banyak waktu untuk mengatur kemampuan, latar belakang, dan kepribadian mereka.

Ia berhenti di depan singgasana hitam.

"Sudah cukup lama kita bersama."

Aldrich membuka jendela percakapan NPC.

[Apakah Anda ingin mengaktifkan dialog terakhir?]

Ia menekan tombol konfirmasi.

"Terima kasih sudah menjaga tempat ini."

Tidak ada jawaban.

Tentu saja. Mereka hanyalah NPC.

Aldrich tertawa kecil.

Lalu layar kembali menampilkan hitungan mundur.

**00:00:10**

Sepuluh detik.

**00:00:05**

Lima detik.

**00:00:01**

Satu detik.

Layar mendadak gelap.

Namun, bukannya muncul pesan bahwa server telah ditutup, terdengar suara aneh dari dalam komputer.

*Ding!*

[System Update Completed.]

Aldrich mengernyit.

"Update? Bukannya server ditutup?"

Tiba-tiba, seluruh tubuhnya terasa berat.

Ia mencoba menggerakkan tangannya, tetapi tidak bisa.

Ketika membuka mata, ia tidak lagi melihat kamar tidurnya.

Ia melihat lantai marmer hitam.

Dan di hadapannya berdiri singgasana Nekropolis.

"Tempat apa ini...?"

Ia mengangkat tangannya.

Tangannya bukan lagi tangan manusia.

Jari-jarinya tampak seperti tulang yang diselimuti energi sihir gelap.

Aldrich mencoba berbicara.

"Jangan bilang..."

Sebuah jendela muncul di hadapannya.

**[SYSTEM]**

Selamat datang di Eternal Dominion.

Seluruh sistem telah berhasil dipindahkan.

Selamat bertahan hidup, Player.

Aldrich terdiam.

Ia akhirnya menyadari satu hal.

Dirinya benar-benar berada di dalam game.''',
      ),
      NovelChapter(
        title: 'NPC YANG MENJADI NYATA',
        content: '''Aldrich masih berdiri di tengah ruang singgasana.

Ia mencoba membuka menu sistem.

"Status."

Sebuah layar transparan muncul di hadapannya.

**[PLAYER STATUS]**

Nama: Aldrich

Level: 100

Ras: Undead Overlord

HP: ∞

MP: ∞

Kelas: Supreme Sorcerer

Lokasi: Nekropolis

Namun, ada satu bagian yang membuatnya terkejut.

[Logout: Tidak Tersedia]

"Kenapa tombol logout tidak ada?"

Ia mencoba beberapa kali.

Tidak berhasil.

Tiba-tiba, terdengar suara langkah kaki dari belakang.

"Yang Mulia."

Aldrich menoleh.

Seorang wanita berambut perak dengan pakaian zirah hitam sedang berlutut di hadapannya.

Seraphina.

NPC penjaga tertinggi yang dahulu ia buat sendiri.

"Seraphina?"

Wanita itu mengangkat kepalanya.

"Benar, Yang Mulia. Saya Seraphina, penjaga tertinggi Nekropolis."

Aldrich terdiam.

Biasanya, Seraphina hanya mengucapkan dialog yang sudah ditentukan. Namun, kali ini suaranya terdengar begitu alami.

"Apakah Anda baik-baik saja, Yang Mulia?" tanyanya.

"Aku..."

Aldrich belum sempat menjawab ketika pintu besar ruang singgasana terbuka.

Valerian memasuki ruangan bersama Elowen dan Grom.

Mereka semua langsung berlutut.

"Selamat datang kembali, Raja kami."

Aldrich memandang mereka satu per satu.

"Apa kalian... masih mengingatku?"

Seraphina menjawab dengan tenang.

"Tentu saja, Yang Mulia. Kami tidak pernah melupakan pencipta dan penguasa kami."

Pencipta?

Aldrich merasa sedikit aneh mendengar kata tersebut.

Ia mencoba memahami situasinya.

Jika ini masih permainan, mengapa NPC bisa berbicara dengan bebas?

Dan jika ini bukan permainan, mengapa seluruh sistem masih bisa diakses?

"Seraphina."

"Ya, Yang Mulia?"

"Berapa lama aku tidak berada di sini?"

Seraphina menundukkan kepalanya.

"Menurut catatan kami, Yang Mulia tidak pernah meninggalkan Nekropolis. Namun, dunia di luar telah berubah."

Aldrich terkejut.

"Berubah bagaimana?"

Elowen maju selangkah.

"Wilayah yang dahulu kosong kini memiliki hutan, kerajaan, desa, dan berbagai bangsa. Bahkan langitnya berbeda dari sebelumnya."

Aldrich terdiam.

Dunia game telah berubah menjadi dunia sungguhan.

Ia kemudian berdiri dari singgasananya.

"Kalau begitu, kita harus mencari tahu apa yang sebenarnya terjadi."

Seraphina tersenyum tipis.

"Perintah Anda adalah hukum bagi kami, Yang Mulia."''',
      ),
      NovelChapter(
        title: 'DUNIA DI LUAR NEKROPOLIS',
        content:
            '''Tiga hari telah berlalu sejak Aldrich terbangun di dunia baru.

Selama waktu tersebut, ia mempelajari berbagai perubahan yang terjadi.

Nekropolis masih memiliki fasilitas seperti dalam game. Ruang penyimpanan, gudang senjata, laboratorium sihir, dan aula pemanggilan masih dapat digunakan.

Namun, ada sesuatu yang berbeda.

Semua makhluk di dalamnya sekarang hidup.

Mereka makan, berbicara, tidur, dan memiliki keinginan masing-masing.

Aldrich berdiri di balkon tertinggi kastil.

Di kejauhan, terbentang hutan luas yang tidak pernah ia lihat sebelumnya.

"Ini benar-benar berbeda dari peta permainan."

Elowen berdiri di sampingnya.

"Menurut pengamatan saya, wilayah ini tidak memiliki batas peta seperti dunia lama."

"Seberapa luas?"

"Kami belum mengetahui batasnya."

Aldrich memandang hutan tersebut.

"Kalau begitu, kirim beberapa pengintai. Jangan menyerang siapa pun kecuali mereka mengancam kita."

Valerian membungkuk.

"Perintah diterima."

Beberapa jam kemudian, kelompok pengintai kembali membawa laporan.

Mereka menemukan sebuah desa manusia sekitar dua puluh kilometer dari Nekropolis.

Desa itu bernama Arvend.

Namun, ada hal lain yang lebih menarik.

"Yang Mulia," ujar Valerian, "penduduk desa tersebut tidak mengetahui keberadaan Nekropolis."

"Apakah mereka memiliki kerajaan?"

"Benar. Menurut informasi yang kami dapatkan, wilayah ini berada di bawah Kerajaan Valthera."

Aldrich mengangguk.

"Dunia ini memiliki kerajaan sungguhan."

Ia kemudian melihat layar sistem.

**[WORLD INFORMATION UPDATED]**

Lokasi baru ditemukan:

- Desa Arvend
- Kerajaan Valthera
- Hutan Sylvaris
- Pegunungan Drakmor
- Kota Suci Luminara
Aldrich tersenyum tipis.

Setidaknya, ia mulai mendapatkan gambaran tentang dunia tersebut.

Namun, ia belum tahu bahwa kedatangan Nekropolis akan segera menarik perhatian kekuatan besar.''',
      ),
      NovelChapter(
        title: 'KERAJAAN MANUSIA',
        illustration: 'assets/story_illustrations/raja_terakhir_dari_dunia_kelam_bab_04.png',
        content: '''Kerajaan Valthera merupakan salah satu kerajaan manusia terbesar di benua Aetherion.

Kerajaan tersebut memiliki pasukan yang kuat, wilayah perdagangan luas, serta hubungan diplomatik dengan beberapa bangsa lain.

Di dalam istana, Raja Edric sedang menerima laporan dari seorang prajurit.

"Yang Mulia, kami menemukan sebuah bangunan besar di wilayah utara."

Raja mengangkat alis.

"Bangunan?"

"Lebih tepatnya sebuah kastil. Kami belum pernah melihat bangunan seperti itu sebelumnya."

"Siapa pemiliknya?"

"Kami tidak mengetahuinya."

Sang raja berdiri dari singgasananya.

"Apakah ada pasukan yang menjaga tempat itu?"

"Ada. Namun, kami tidak dapat memastikan jumlahnya."

Seorang penasihat tua maju.

"Yang Mulia, mungkin itu adalah markas kelompok penyihir."

Raja Edric mengangguk.

"Kirim utusan. Kita harus mengetahui siapa yang tinggal di sana."

Sementara itu, di Nekropolis, Aldrich menerima laporan dari Seraphina.

"Yang Mulia, ada kelompok manusia yang mendekati wilayah kita."

"Berapa jumlahnya?"

"Sepuluh orang. Mereka membawa bendera kerajaan."

Aldrich memahami situasinya.

Kerajaan manusia mulai menyadari keberadaan mereka.

"Jangan menyerang. Biarkan mereka datang."

Seraphina membungkuk.

"Apakah mereka akan diizinkan memasuki Nekropolis?"

Aldrich berpikir sejenak.

"Belum. Aku ingin mengetahui tujuan mereka terlebih dahulu."

Ia tidak ingin membuat kesalahan di dunia yang belum dipahaminya.

Bagaimanapun, ia sekarang bukan lagi pemain yang bisa mengulang permainan jika melakukan kesalahan.''',
      ),
      NovelChapter(
        title: 'KESETIAAN PARA PENJAGA',
        content: '''Aldrich mulai menyadari bahwa para penjaga Nekropolis memiliki kepribadian yang jauh lebih kompleks dibandingkan NPC biasa.

Seraphina sangat setia dan selalu ingin melindunginya.

Valerian lebih mengutamakan strategi dan kekuatan militer.

Elowen memiliki rasa ingin tahu yang tinggi terhadap sihir.

Sementara Grom lebih menyukai hal-hal sederhana dan terus terang.

Pada suatu malam, Aldrich sedang membaca laporan di ruang kerjanya.

Seraphina datang membawa secangkir minuman.

"Yang Mulia, Anda belum beristirahat."

"Aku tidak membutuhkan tidur."

"Namun, Anda tetap membutuhkan waktu untuk beristirahat."

Aldrich menatapnya.

"Kau sekarang bisa mengkhawatirkan sesuatu?"

Seraphina terdiam sesaat.

"Apakah itu sesuatu yang aneh, Yang Mulia?"

Aldrich tidak langsung menjawab.

Dahulu, ia membuat Seraphina agar menjadi penjaga yang selalu memprioritaskan keselamatan pemimpin guild.

Namun, sekarang sikapnya terasa berbeda.

Seolah-olah ia benar-benar memiliki perasaan.

"Seraphina, apakah kau senang berada di sini?"

"Tentu saja."

"Kenapa?"

Seraphina menundukkan kepalanya.

"Karena di sinilah tempat kami dilahirkan. Dan karena Anda adalah orang yang menciptakan kami."

Aldrich kembali memandang laporan.

Ia mulai menyadari bahwa dunia ini bukan sekadar permainan lagi.

Mereka semua memiliki kehidupan sendiri.

Dan ia adalah satu-satunya orang yang mengetahui bahwa dunia ini dahulu hanyalah sebuah game.''',
      ),
      NovelChapter(
        title: 'UTUSAN DARI VALTHERA',
        content:
            '''Pagi itu, sebuah rombongan kerajaan tiba di gerbang Nekropolis.

Mereka membawa bendera Kerajaan Valthera.

Aldrich menerima laporan dari penjaga.

"Yang Mulia, mereka meminta izin untuk bertemu."

"Siapa pemimpin rombongan?"

"Seorang bangsawan bernama Lord Cedric."

Aldrich mengangguk.

"Persilakan masuk ke aula pertemuan."

Beberapa menit kemudian, rombongan tersebut memasuki kastil.

Lord Cedric tampak terkejut melihat interior Nekropolis.

Pilar hitam menjulang tinggi. Patung-patung makhluk misterius berdiri di sepanjang lorong.

Ia belum pernah melihat bangunan seperti ini.

Ketika memasuki aula, ia melihat sosok berjubah hitam duduk di singgasana.

Itulah Aldrich.

Lord Cedric segera membungkuk.

"Salam hormat. Saya Cedric, utusan Kerajaan Valthera."

Aldrich memandangnya.

"Selamat datang di Nekropolis."

Cedric mencoba mempertahankan ketenangannya.

"Kerajaan kami ingin mengetahui siapa penguasa wilayah ini."

"Saya Aldrich. Penguasa Nekropolis."

"Apakah Anda berasal dari kerajaan lain?"

Aldrich menjawab tanpa ragu.

"Anggap saja begitu."

Cedric kemudian menyampaikan tujuan kedatangannya.

Kerajaan Valthera ingin menjalin hubungan diplomatik dan meminta agar Nekropolis tidak mengganggu wilayah mereka.

Aldrich mendengarkan dengan tenang.

"Selama kerajaan kalian tidak mengganggu wilayah kami, kami tidak memiliki alasan untuk menyerang."

Cedric menghela napas lega.

Namun, sebelum pergi, ia sempat melihat Seraphina yang berdiri di belakang Aldrich.

Aura yang dikeluarkan wanita itu membuatnya merasa tidak nyaman.

Ia menyadari bahwa sosok yang duduk di singgasana bukanlah satu-satunya makhluk berbahaya di tempat ini.''',
      ),
      NovelChapter(
        title: 'BAYANGAN KEKAISARAN',
        content:
            '''Di sebelah timur benua Aetherion terdapat Kekaisaran Drakmor.

Wilayah tersebut dikenal sebagai tempat tinggal berbagai ras naga dan makhluk bersisik.

Kekaisaran itu dipimpin oleh Kaisar Vaelthar, seekor naga kuno yang mampu berubah menjadi manusia.

Suatu hari, seorang penyihir kerajaan membawa laporan.

"Yang Mulia, terdapat kekuatan baru di wilayah utara."

Vaelthar membuka matanya.

"Kekuatan baru?"

"Benar. Sebuah kastil bernama Nekropolis. Kami menduga penguasanya adalah penyihir tingkat tinggi."

Sang kaisar tersenyum.

"Menarik."

Ia kemudian berdiri.

"Sudah lama tidak ada kekuatan baru yang muncul di benua ini."

Penyihir tersebut menunduk.

"Apakah kita perlu mengirim pasukan?"

"Tidak. Kirim pengamat terlebih dahulu."

Sementara itu, Aldrich menerima laporan dari Elowen.

"Yang Mulia, terdapat energi sihir yang sangat besar dari arah timur."

"Seberapa besar?"

"Sulit dipastikan. Namun, energi itu jauh melampaui penyihir manusia biasa."

Aldrich melihat peta.

"Jadi, ada makhluk kuat lain di dunia ini."

Elowen mengangguk.

"Kemungkinan besar."

Aldrich tidak merasa terlalu khawatir.

Di dalam game, ia memiliki banyak kemampuan yang bahkan tidak pernah digunakan karena terlalu kuat.

Namun, ia tetap tidak ingin meremehkan dunia ini.

"Awasi wilayah timur. Jangan memulai konflik."''',
      ),
      NovelChapter(
        title: 'PARA PEMBURU RAJA IBLIS',
        illustration: 'assets/story_illustrations/raja_terakhir_dari_dunia_kelam_bab_08.png',
        content: '''Di bagian selatan Aetherion berdiri Kota Suci Luminara.

Kota tersebut merupakan pusat organisasi keagamaan terbesar di benua itu.

Para pendetanya percaya bahwa dunia harus dilindungi dari makhluk kegelapan.

Ketika kabar mengenai Nekropolis sampai ke telinga mereka, para pemimpin agama segera mengadakan pertemuan.

"Kastil yang dipenuhi energi kegelapan tidak boleh dibiarkan begitu saja," ujar seorang pendeta.

Seorang ksatria berjubah putih mengangguk.

"Apakah kita akan mengirim pasukan?"

Pemimpin organisasi tersebut menjawab.

"Kirim kelompok penyelidik. Kita harus memastikan apakah penguasa kastil itu benar-benar ancaman."

Beberapa hari kemudian, kelompok penyelidik tiba di dekat wilayah Nekropolis.

Mereka membawa artefak suci yang dapat mendeteksi energi gelap.

Namun, ketika artefak tersebut diarahkan ke kastil, alat itu justru retak.

Salah satu ksatria mundur.

"Apa yang terjadi?"

Pemimpin kelompok itu memandang kastil dari kejauhan.

"Ada sesuatu yang jauh lebih kuat daripada yang kita perkirakan."

Di Nekropolis, Elowen melaporkan kejadian tersebut.

"Yang Mulia, sepertinya ada organisasi keagamaan yang mulai memperhatikan kita."

Aldrich menghela napas.

"Sepertinya keberadaan kita tidak bisa dirahasiakan selamanya."''',
      ),
      NovelChapter(
        title: 'PEMAIN YANG LAIN',
        content: '''Pada suatu malam, Aldrich sedang memeriksa sistem permainan.

Ia mencoba membuka daftar teman lama.

Namun, seluruh nama pemain tidak lagi tersedia.

Tiba-tiba sebuah notifikasi muncul.

**[SYSTEM ALERT]**

Peringatan!

Terdeteksi keberadaan entitas dengan status pemain.

Lokasi: Tidak diketahui.

Aldrich berdiri dari kursinya.

"Apa?"

Ia membaca pesan tersebut berulang kali.

Selama ini ia mengira hanya dirinya yang terjebak di dunia ini.

Namun, sistem mengatakan ada entitas lain yang memiliki status pemain.

Ia segera memanggil Elowen.

"Periksa seluruh wilayah. Aku ingin mengetahui apakah ada seseorang yang memiliki kemampuan seperti pemain."

Elowen membungkuk.

"Baik, Yang Mulia."

Sementara itu, jauh di sebuah reruntuhan kuno, seorang pria membuka matanya.

Ia mengenakan zirah berwarna emas dan membawa pedang besar.

Sebuah jendela sistem muncul di hadapannya.

**[PLAYER STATUS]**

Nama: Tidak diketahui

Level: 100

Ras: Celestial Knight

Title: The First Hero

Pria tersebut memandang langit.

"Jadi, aku benar-benar sampai di dunia ini."

Ia kemudian tersenyum.

"Kalau begitu, mari kita lihat apakah pemain lain juga berhasil bertahan."''',
      ),
      NovelChapter(
        title: 'RAJA DARI DUNIA KELAM',
        content:
            '''Sudah beberapa bulan sejak Aldrich terjebak di dunia Aetherion.

Selama waktu tersebut, Nekropolis mulai dikenal oleh kerajaan-kerajaan di sekitarnya.

Kerajaan Valthera menganggap mereka sebagai kekuatan misterius.

Kekaisaran Drakmor mulai mengirim pengamat.

Kota Suci Luminara menganggap Nekropolis sebagai ancaman yang harus diawasi.

Namun, Aldrich tidak berniat menyerang siapa pun.

Ia justru mulai membangun wilayahnya.

Desa-desa di sekitar Nekropolis diberi perlindungan. Jalur perdagangan mulai dibuka. Para pengrajin dan penduduk yang bersedia bekerja sama diberi tempat tinggal.

Aldrich menyadari bahwa membangun kerajaan jauh lebih rumit daripada menyelesaikan misi dalam game.

Pada suatu hari, Valerian datang membawa laporan.

"Yang Mulia, terdapat pasukan yang bergerak menuju wilayah utara."

"Pasukan siapa?"

"Kami belum mengetahui identitasnya. Namun, jumlah mereka cukup besar."

Aldrich berdiri.

"Apakah mereka mengancam desa-desa kita?"

"Benar."

Seraphina langsung maju.

"Berikan izin kepada saya untuk menghancurkan mereka."

Aldrich mengangkat tangannya.

"Tunggu."

Ia melihat peta wilayah.

Jika pasukan tersebut dibiarkan, penduduk desa akan berada dalam bahaya.

Namun, ia juga tidak ingin menimbulkan perang besar.

"Valerian, kerahkan pasukan penjaga. Lindungi penduduk desa."

"Baik, Yang Mulia."

"Seraphina, ikut denganku."

Seraphina tersenyum.

"Seperti yang Anda perintahkan."

Untuk pertama kalinya sejak tiba di dunia ini, Aldrich meninggalkan Nekropolis bersama para penjaganya.

Di kejauhan, pasukan musuh mulai terlihat.

Mereka terdiri dari ribuan prajurit yang mengenakan lambang kerajaan asing.

Komandan mereka mengangkat pedang.

"Siapa pun penguasa wilayah ini, keluarlah!"

Aldrich berjalan ke depan.

Tidak ada rasa takut di wajahnya.

Ia mengangkat satu tangan.

Sistem permainan muncul di hadapannya.

**[SKILL AVAILABLE]**

- Dark Dominion
- Eternal Night
- Abyssal Prison
- Absolute Zero
- World Destruction
Aldrich memandang daftar kemampuan tersebut.

Ia tahu beberapa skill itu memiliki kekuatan yang sangat besar.

Namun, ia hanya membutuhkan satu kemampuan untuk menghentikan pasukan di hadapannya.

"Dark Dominion."

Tanah mulai bergetar.

Bayangan hitam menyebar di sepanjang medan perang.

Para prajurit terdiam ketika melihat sosok-sosok ksatria hitam muncul dari dalam tanah.

Mereka bukan manusia.

Mereka adalah pasukan penjaga Nekropolis.

Komandan musuh kehilangan kata-kata.

"Apa... makhluk-makhluk itu?"

Aldrich melangkah maju.

"Ini adalah wilayahku."

Suaranya terdengar tenang, tetapi menggema di seluruh medan perang.

"Selama kalian tidak mengganggu pendudukku, aku tidak memiliki alasan untuk menyerang."

Tidak ada seorang pun yang berani menjawab.

Pasukan musuh akhirnya mundur.

Pertempuran berakhir tanpa kehancuran besar.

Seraphina berdiri di samping Aldrich.

"Yang Mulia, seluruh musuh telah pergi."

Aldrich mengangguk.

"Bagus. Pastikan penduduk desa tidak terluka."

Namun, ketika ia hendak kembali, sebuah jendela sistem muncul.

**[WORLD ANNOUNCEMENT]**

Perhatian!

Salah satu pemain telah mengungkapkan kekuatan uniknya.

Nama pemain: Aldrich.

Title baru diperoleh:

**[THE DARK SOVEREIGN]**

Aldrich menatap layar itu.

"Jadi, sistem masih menganggapku sebagai pemain."

Tiba-tiba muncul satu pesan lagi.

**[PRIVATE MESSAGE]**

Pengirim: Unknown Player

"Sudah lama tidak bertemu, pemain terakhir Eclipse."

Aldrich membeku.

Ia membaca pesan itu sekali lagi.

Siapa orang tersebut?

Bagaimana ia mengetahui nama guild Eclipse?

Dan yang paling penting...

Apakah orang itu mengenalnya dari dunia sebelumnya?

Aldrich memandang langit yang mulai gelap.

Sepertinya, terjebak di dalam game hanyalah awal dari sesuatu yang jauh lebih besar.

**BERSAMBUNG — SEASON 2**''',
      ),
    ],
  ),
  NovelStory(
    title: 'Sebelum Kita Menjadi Asing',
    assetSlugOverride: 'sebelum_kita_menjadi_asing',
    coverAssetSlugOverride: 'sebelum_kita_menjadi_asing',
    author: 'Penulis KisahKu',
    genre: 'Romansa • Slice of Life',
    synopsis: 'Raka, siswa pendiam yang menutup diri setelah masalah keluarganya, bertemu Alena yang pindah ke sekolahnya. Perhatian kecil dan waktu bersama perlahan membuat keduanya dekat, tetapi masa lalu dapat mengubah segalanya.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'GADIS DI BANGKU DEKAT JENDELA',
        content: '''Pagi itu, suasana kelas XI-2 masih cukup ramai.

Beberapa siswa sibuk mengobrol, sebagian mengerjakan tugas yang belum selesai, sementara yang lain hanya bermain ponsel. Di bangku paling belakang dekat jendela, Raka mendengarkan musik menggunakan earphone.

"Rak!"

Dimas menepuk bahunya.

"Ada murid baru hari ini. Siapa tahu cantik."

Raka kembali memasang earphone, tetapi pintu kelas terbuka. Wali kelas masuk bersama seorang siswi.

"Anak-anak, hari ini kita kedatangan teman baru. Silakan perkenalkan diri."

"Halo, semuanya. Namaku Alena Putri. Aku pindahan dari Bandung. Senang bisa berkenalan dengan kalian."

Beberapa siswa menyambutnya. Dimas menyenggol Raka, sementara Alena melihat ke arah belakang kelas dan pandangan mereka sempat bertemu.

Alena tersenyum. Raka hanya mengangguk singkat.

Sepulang sekolah, hujan turun deras. Raka berdiri di depan gerbang dan tidak membawa payung. Alena berlari menghampirinya sambil membawa payung putih.

"Rumahmu arah mana?"

"Ke arah halte."

"Sama. Bareng saja?"

Mereka berjalan berdampingan. Awalnya hanya suara hujan yang memenuhi jalan, sampai Alena bertanya apakah Raka selalu pendiam.

"Memangnya harus banyak bicara?"

Alena tertawa.

"Nggak juga."

Di toko kecil di dekat jalan, Alena mengucapkan terima kasih karena Raka telah mengembalikan buku birunya yang tertinggal.

Sebelum berlari pulang, Alena berkata, "Besok ngobrol lagi, ya."

Raka menatapnya sebentar.

"Kita juga sudah ngobrol."

"Iya, tapi belum banyak."

Alena tersenyum dan melambaikan tangan.

Sesampainya di rumah, Raka menyimpan buku pelajaran dan membuka ponselnya. Ia membaca pesan Dimas, lalu melihat hujan yang masih turun.

Entah kenapa, ia mulai berharap besok datang sedikit lebih cepat.

*Kadang seseorang hadir tanpa kita rencanakan, dan kehadirannya perlahan mengubah banyak hal.*

— AKHIR CHAPTER 1 —''',
      ),
      NovelChapter(
        title: 'PERPUSTAKAAN SAAT HUJAN',
        content: '''Keesokan harinya, Raka datang lebih awal dari biasanya. Ia duduk di bangkunya sambil membaca buku pelajaran.

Alena datang dan menyapanya dengan ceria.

"Selamat pagi!"

"Pagi."

"Kamu datang pagi juga?"

"Memangnya kenapa?"

"Biasanya orang yang duduk paling belakang datangnya paling akhir."

"Itu stereotip."

Alena tertawa.

Hari itu Raka dan Alena mendapat tugas kelompok. Kebetulan, mereka berada dalam kelompok yang sama.

"Sepulang sekolah kita ke perpustakaan, ya," kata Alena.

Perpustakaan sekolah cukup sepi sore itu. Raka mencari bahan tugas di depan komputer, sementara Alena mencatat informasi di buku tulisnya.

"Raka, kamu suka membaca?"

"Tergantung bukunya."

"Kalau novel?"

"Kadang."

Alena menyukai cerita tentang seseorang yang berusaha menemukan tempat untuk pulang.

"Semua orang punya tempat yang ingin mereka tuju," katanya, "walaupun tidak semua orang bisa kembali ke sana."

Ketika hujan turun, Raka mengeluarkan payung hitam dari tasnya.

"Pakai saja."

"Lalu kamu?"

"Aku bisa menunggu."

"Kalau begitu, kita tunggu bersama."

Mereka duduk dalam kesunyian perpustakaan sampai Alena bertanya mengapa Raka jarang berkumpul dengan teman-temannya.

"Mungkin aku lebih nyaman sendiri."

Alena mengangguk.

"Yang penting, jangan terlalu sering sendirian kalau sebenarnya kamu ingin ditemani."

Ketika hujan reda, mereka berjalan pulang bersama.

"Besok kita kerjakan tugas lagi, ya."

Raka menghela napas.

"Memangnya belum selesai?"

"Belum. Kamu tadi kebanyakan diam."

"Kamu banyak bicara."

Alena tertawa.

Sebelum berpisah di gerbang, ia berkata bahwa ia senang bisa mengenal Raka.

"Begitu juga," jawab Raka.

Malam itu, Raka menemukan secarik kertas kecil di antara halaman bukunya. Tulisan tangan Alena mengatakan agar ia tidak lupa istirahat.

Raka menyimpan kertas itu.

Ia belum menyadari bahwa seseorang yang dahulu dianggap sebagai teman sekelas mulai menjadi bagian penting dari hari-harinya.

— AKHIR CHAPTER 2 —''',
      ),
      NovelChapter(
        title: 'HAL-HAL KECIL TENTANGMU',
        content: '''Sudah hampir dua minggu sejak Alena pindah ke sekolah Raka.

Awalnya, Raka mengira kehadiran Alena hanya akan menjadi hal biasa. Namun, semakin hari, ia mulai terbiasa dengan suara gadis itu yang selalu menyapanya setiap pagi.

"Raka!"

Seperti biasa, Alena datang dengan senyum lebar.

"Pagi."

"Kamu sudah sarapan?"

"Sudah."

"Enak, ya. Aku belum."

Raka membuka tasnya dan mengeluarkan sebuah roti.

"Nih."

Alena memandang roti itu.

"Buat aku?"

"Kalau nggak mau, balikin."

Alena langsung mengambilnya.

"Mau, dong. Makasih!"

Dimas yang duduk di belakang mereka memperhatikan sambil tersenyum jahil.

"Wah, sekarang sudah saling berbagi makanan."

Raka menoleh.

"Berisik."

Alena hanya tertawa.

Saat jam istirahat, mereka bertiga pergi ke kantin.

Dimas sibuk bercerita tentang pertandingan sepak bola antarkelas, sementara Alena sesekali menanggapi.

Raka lebih banyak mendengarkan.

Namun, ketika Alena hendak mengambil minuman, Raka menyadari bahwa gadis itu sedang menghitung uang di dompetnya.

"Kurang?" tanyanya.

Alena menggeleng.

"Nggak. Aku cuma mau hemat."

Raka tidak bertanya lebih jauh.

Setelah membeli minuman, mereka kembali ke kelas.

Di perjalanan, Alena tiba-tiba bercerita.

"Raka, kamu tahu nggak? Aku dulu punya kebiasaan menulis hal-hal kecil setiap hari."

"Seperti apa?"

"Misalnya, hari ini langitnya bagus, ada orang yang membantuku, atau aku menemukan makanan enak."

"Kenapa ditulis?"

"Supaya suatu hari nanti, kalau aku merasa hidupku buruk, aku bisa membaca kembali hal-hal baik yang pernah terjadi."

Raka terdiam.

"Berarti buku biru itu isinya seperti itu?"

Alena mengangguk.

"Iya. Tapi ada beberapa halaman yang nggak boleh dibaca orang lain."

"Tenang. Aku nggak tertarik."

Alena pura-pura cemberut.

"Jahat banget."

Mereka tertawa.

Sore harinya, Raka pulang sendirian.

Di tengah perjalanan, ia berhenti di sebuah toko alat tulis.

Ia melihat sebuah buku kecil berwarna biru.

Tanpa banyak berpikir, ia membelinya.

Sesampainya di rumah, ia meletakkannya di meja belajar.

Raka membuka halaman pertama dan menulis satu kalimat.

*Hari ini, aku mulai terbiasa menunggu seseorang datang ke kelas.*

Ia menutup buku itu.

Kemudian menyadari sesuatu.

Selama ini, ia selalu menganggap hari-harinya berjalan sama.

Tetapi sekarang, ada seseorang yang membuat hari biasa terasa sedikit berbeda.

**— Akhir Chapter 3 —**''',
      ),
      NovelChapter(
        title: 'SESEORANG DARI MASA LALU',
        content:
            '''Pagi itu, suasana sekolah terlihat lebih ramai dari biasanya.

Raka sedang berjalan menuju kelas ketika seseorang memanggil namanya.

"Raka?"

Ia berhenti.

Seorang gadis berdiri beberapa langkah di depannya.

Rambutnya sebahu dan wajahnya terlihat tidak asing.

"Nadya?"

Gadis itu tersenyum.

"Lama nggak ketemu."

Nadya adalah teman lama Raka ketika masih SMP. Mereka pernah sangat dekat, tetapi hubungan mereka perlahan renggang setelah suatu masalah terjadi.

"Ngapain di sini?" tanya Raka.

"Aku sekarang sekolah di sini. Baru pindah minggu lalu."

Raka mengangguk.

"Oh."

Nadya tertawa kecil.

"Kamu masih sama seperti dulu."

Sebelum Raka sempat menjawab, Alena datang dari belakang.

"Raka!"

Alena menghampiri mereka.

Namun, ia berhenti ketika melihat Nadya.

"Oh, maaf. Aku mengganggu?"

"Nggak," jawab Raka. "Ini Nadya, teman lama."

Nadya tersenyum kepada Alena.

"Halo. Kamu?"

"Alena."

Mereka berjabat tangan.

Sejak kedatangan Nadya, suasana di antara Raka dan Alena sedikit berubah.

Nadya sering mengajak Raka berbicara. Mereka terkadang membahas kenangan masa SMP yang tidak diketahui Alena.

Suatu hari, ketika mereka sedang berada di kantin, Nadya mengatakan sesuatu.

"Rak, kamu masih ingat tempat yang dulu sering kita kunjungi?"

"Yang dekat taman?"

"Iya. Kapan-kapan ke sana lagi, yuk."

Alena yang duduk di samping Raka hanya diam.

Dimas mencoba mengalihkan pembicaraan.

"Eh, tugas matematika sudah selesai belum?"

Namun, Alena terlihat kurang bersemangat.

Sepulang sekolah, Raka menemukan Alena duduk sendirian di bangku taman.

"Kamu belum pulang?"

Alena menggeleng.

Raka duduk di sebelahnya.

"Kamu kenapa?"

"Nggak apa-apa."

Raka mengenali jawaban itu.

"Kalau nggak apa-apa, biasanya kamu nggak diam seperti ini."

Alena tersenyum tipis.

"Aku cuma merasa sedikit aneh."

"Aneh bagaimana?"

"Kamu punya banyak cerita dengan Nadya. Sementara aku baru mengenalmu beberapa minggu."

Raka terdiam.

"Dia memang teman lama."

"Aku tahu."

Alena berdiri.

"Sudahlah. Aku pulang dulu."

Raka ingin mengatakan sesuatu, tetapi tidak menemukan kata yang tepat.

Ia hanya melihat Alena berjalan menjauh.

Untuk pertama kalinya, Raka merasa bahwa ada sesuatu yang tidak bisa diselesaikan hanya dengan diam.

**— Akhir Chapter 4 —**''',
      ),
      NovelChapter(
        title: 'HARI YANG INGIN DIULANG',
        content: '''Hari Sabtu tiba.

Raka menerima pesan dari Alena pada pagi hari.

**Alena:** "Hari ini kamu sibuk nggak?"

**Raka:** "Kenapa?"

**Alena:** "Mau minta ditemani ke toko buku. Boleh?"

Raka berpikir sebentar.

**Raka:** "Jam berapa?"

**Alena:** "Jam 10."

**Raka:** "Oke."

Pukul sepuluh tepat, Raka sudah berada di depan toko buku.

Tidak lama kemudian, Alena datang.

"Maaf, lama?"

"Nggak. Baru datang."

Alena tersenyum.

"Kalau begitu, ayo."

Mereka masuk ke toko buku.

Alena langsung menuju bagian novel, sementara Raka berjalan mengikutinya.

"Menurutmu, cerita yang bagus itu seperti apa?" tanya Alena.

"Yang akhirnya jelas."

Alena tertawa.

"Berarti kamu nggak suka cerita yang menggantung?"

"Nggak."

"Aku justru suka cerita yang akhirnya terbuka. Karena kita bisa membayangkan sendiri apa yang terjadi setelahnya."

Raka mengambil sebuah buku dari rak.

"Kalau semua orang membayangkan akhir yang berbeda, berarti nggak ada yang benar."

Alena tersenyum.

"Memangnya hidup harus selalu punya jawaban yang benar?"

Raka tidak menjawab.

Setelah membeli beberapa buku, mereka berjalan menuju taman kota.

Mereka duduk di bangku panjang sambil menikmati suasana sore.

Alena membuka salah satu bukunya.

"Raka."

"Hm?"

"Menurutmu, orang bisa berubah karena seseorang?"

"Sepertinya bisa."

"Kalau kamu?"

Raka menatap langit.

"Mungkin."

Alena tersenyum.

"Aku juga."

Mereka terdiam cukup lama.

Kemudian Alena membuka tasnya dan mengeluarkan sebuah kamera kecil.

"Ayo foto."

"Buat apa?"

"Buat kenangan."

Raka akhirnya berdiri di sampingnya.

Alena mengambil beberapa foto.

Pada foto terakhir, Raka terlihat sedang tertawa kecil karena Alena membuat ekspresi lucu.

"Bagus!" ujar Alena.

"Jangan disebarkan."

"Kenapa?"

"Memalukan."

Alena tertawa.

Sebelum pulang, mereka berhenti di depan halte.

Alena memandang foto di kameranya.

"Raka, hari ini menyenangkan."

Raka mengangguk.

"Iya."

"Aku harap kita bisa melakukan ini lagi."

Raka menatapnya.

"Kalau kamu mau, kita bisa."

Alena tersenyum.

Hari itu mungkin hanya sebuah hari Sabtu biasa bagi orang lain.

Namun, bagi mereka, hari itu menjadi salah satu kenangan yang ingin diulang.

**— Akhir Chapter 5 —**''',
      ),
      NovelChapter(
        title: 'RAHASIA YANG DISEMBUNYIKAN',
        content: '''Senin pagi, Alena tidak datang ke sekolah.

Raka awalnya tidak terlalu memikirkannya.

Namun, hingga jam pelajaran kedua, kursi Alena masih kosong.

Ia mencoba mengirim pesan.

**Raka:** "Kamu nggak masuk?"

Tidak ada balasan.

Saat istirahat, Raka bertanya kepada Nadia.

"Alena kenapa?"

Nadia terlihat ragu.

"Kamu belum tahu?"

"Tahu apa?"

Nadia menunduk.

"Alena mungkin akan pindah sekolah lagi."

Raka terdiam.

"Apa?"

"Orang tuanya sedang mengalami masalah. Ayahnya bekerja di luar kota, sementara ibunya ingin kembali ke Bandung."

"Kenapa dia nggak pernah cerita?"

Nadia menghela napas.

"Karena dia nggak mau orang lain merasa kasihan."

Raka tidak berkata apa-apa.

Sore harinya, Raka menerima pesan dari Alena.

**Alena:** "Besok kamu bisa ketemu aku?"

**Raka:** "Bisa. Kenapa?"

**Alena:** "Ada yang mau aku ceritakan."

Keesokan harinya, mereka bertemu di taman sekolah.

Alena duduk sambil memegang buku birunya.

"Aku dengar dari Nadia kamu mungkin pindah," kata Raka.

Alena menunduk.

"Iya."

"Kenapa nggak cerita?"

"Aku belum yakin."

Raka menarik napas.

"Sejak kapan?"

"Sejak sebelum aku pindah ke sekolah ini."

Alena kemudian menjelaskan bahwa orang tuanya sudah lama memiliki masalah. Kepindahannya ke kota tersebut sebenarnya hanya sementara.

Ia tidak tahu apakah akan tetap tinggal atau kembali ke Bandung.

"Aku takut kalau terlalu dekat dengan seseorang, nanti harus berpisah lagi," ujar Alena.

Raka memandangnya.

"Jadi selama ini kamu sengaja menjaga jarak?"

Alena mengangguk pelan.

"Aku nggak mau membuat siapa pun sedih."

Raka menunduk sebentar.

"Menurutku, kamu nggak bisa mengatur semuanya."

Alena menatapnya.

"Kadang, sesuatu memang harus berubah. Tapi bukan berarti semua kenangan harus dilupakan."

Mata Alena mulai berkaca-kaca.

"Raka, aku takut."

Raka tidak langsung menjawab.

Ia hanya duduk di sampingnya.

"Kamu nggak harus menghadapi semuanya sendirian."

Untuk pertama kalinya, Alena tidak berusaha menyembunyikan kesedihannya.

**— Akhir Chapter 6 —**''',
      ),
      NovelChapter(
        title: 'KITA MULAI BERUBAH',
        content: '''Sejak percakapan di taman, hubungan Raka dan Alena menjadi sedikit berbeda.

Mereka masih berbicara, tetapi tidak sesering sebelumnya.

Alena mulai sibuk mengurus kepindahannya. Sementara Raka berusaha memahami situasi tanpa terlalu banyak bertanya.

Namun, suatu hari, sebuah kesalahpahaman terjadi.

Saat jam istirahat, Raka mendengar percakapan Nadya dan Alena di dekat kelas.

"Jadi, kamu memang akan kembali ke Bandung?"

"Iya. Sepertinya begitu."

"Sudah bicara dengan Raka?"

Alena menggeleng.

"Belum. Aku belum tahu bagaimana mengatakannya."

Raka yang mendengar percakapan itu memilih pergi.

Ia merasa Alena kembali menyembunyikan sesuatu darinya.

Sore harinya, Alena menghampiri Raka.

"Kamu kenapa akhir-akhir ini?"

"Nggak kenapa-kenapa."

"Kamu menghindariku?"

Raka menutup buku yang sedang dibacanya.

"Kalau kamu memang mau pindah, kenapa nggak bilang?"

Alena terdiam.

"Aku belum tahu tanggalnya."

"Tapi kamu sudah memutuskan."

"Aku cuma belum yakin bagaimana menjelaskannya."

Raka menghela napas.

"Kenapa selalu begitu?"

"Begitu bagaimana?"

"Kamu selalu memutuskan semuanya sendiri, lalu baru memberitahuku ketika semuanya sudah terlambat."

Alena menunduk.

"Aku nggak bermaksud begitu."

"Tapi aku juga nggak tahu harus bagaimana."

Suasana menjadi sunyi.

Alena kemudian berkata pelan.

"Maaf."

Ia berjalan meninggalkan kelas.

Hari-hari berikutnya menjadi terasa canggung.

Dimas memperhatikan perubahan sikap Raka.

"Lu kenapa sama Alena?"

"Nggak ada."

"Jangan bohong. Biasanya dia selalu nyamperin lu."

Raka diam.

Dimas menghela napas.

"Rak, kalau ada masalah, selesaikan. Jangan cuma diam dan berharap semuanya membaik sendiri."

Raka tahu Dimas benar.

Namun, ia masih belum menemukan cara untuk memperbaiki keadaan.

Sementara itu, Alena mulai mengemasi barang-barangnya di rumah.

Di dalam sebuah kotak, ia menemukan foto mereka saat berada di taman kota.

Ia memandang foto tersebut cukup lama.

Kemudian menyimpannya di dalam buku biru.

Mungkin, suatu hari nanti, foto itu akan menjadi pengingat tentang seseorang yang pernah membuat hari-harinya lebih menyenangkan.

**— Akhir Chapter 7 —**''',
      ),
      NovelChapter(
        title: 'SURAT YANG TIDAK PERNAH DIKIRIM',
        content: '''Hari Jumat, Raka menemukan sebuah amplop putih di dalam laci mejanya.

Tidak ada nama pengirim.

Namun, ketika membukanya, ia langsung mengenali tulisan tangan tersebut.

Itu tulisan Alena.

Di dalamnya terdapat beberapa lembar kertas.

Raka mulai membaca.

*Raka.*

*Aku nggak tahu apakah kamu akan membaca surat ini atau tidak.*

*Aku ingin meminta maaf karena tidak menceritakan semuanya sejak awal.*

*Aku tahu kamu mungkin kecewa. Tapi sebenarnya aku juga takut.*

*Sejak pindah ke sekolah ini, aku bertemu banyak orang baru. Salah satunya kamu.*

*Awalnya aku hanya ingin menjalani hari-hariku seperti biasa. Tapi ternyata, ada banyak hal kecil yang membuatku bahagia.*

*Percakapan kita di perpustakaan, perjalanan pulang saat hujan, dan hari ketika kita pergi ke toko buku.*

*Aku nggak tahu apakah kamu menganggap semua itu penting.*

*Tapi bagiku, semuanya adalah kenangan yang berharga.*

*Terima kasih sudah menjadi bagian dari hari-hariku.*

*Alena.*

Raka menutup surat tersebut.

Ia menatap bangku kosong di depan kelas.

Alena tidak masuk hari itu.

Sepulang sekolah, Raka menemui Dimas.

"Dim, kamu tahu Alena di mana?"

"Katanya lagi mengurus kepindahan."

"Dia sudah tahu kapan pergi?"

Dimas menggeleng.

"Nggak tahu. Tapi kayaknya minggu depan."

Raka terdiam.

Ia menggenggam surat di tangannya.

"Menurut lu, gue harus gimana?"

Dimas menepuk bahunya.

"Temui dia. Jangan sampai lu menyesal karena nggak pernah menyampaikan apa yang sebenarnya lu rasakan."

Malam harinya, Raka membuka buku biru yang dibelinya beberapa minggu lalu.

Ia membaca tulisan-tulisannya sendiri.

Kemudian, ia membuka halaman kosong.

*Hari ini aku menerima surat dari seseorang.*

*Aku baru menyadari bahwa selama ini aku terlalu sibuk memikirkan bagaimana caranya agar seseorang tidak pergi, sampai lupa mengatakan bahwa kehadirannya sangat berarti.*

Raka menutup buku itu.

Besok, ia memutuskan akan menemui Alena.

Apa pun yang terjadi, ia tidak ingin membiarkan semuanya berakhir hanya karena mereka tidak berani berbicara.

**— Akhir Chapter 8 —**''',
      ),
      NovelChapter(
        title: 'SEBELUM PERPISAHAN',
        content: '''Pagi itu, Raka datang ke sekolah lebih awal.

Ia membawa sebuah buku kecil berwarna biru.

Ketika sampai di kelas, ia melihat Alena sedang duduk sendirian.

"Alena."

Gadis itu menoleh.

"Raka?"

Raka menghampirinya.

"Bisa bicara sebentar?"

Alena mengangguk.

Mereka berjalan menuju taman belakang sekolah.

Raka menyerahkan buku kecil yang dibawanya.

"Apa ini?" tanya Alena.

"Buka saja."

Alena membuka halaman pertama.

Di sana tertulis beberapa catatan kecil.

*Hari pertama Alena datang ke kelas.*

*Hari ketika dia meminjam payungku.*

*Hari ketika kami mengerjakan tugas di perpustakaan.*

*Hari ketika dia tertawa karena fotoku terlihat aneh.*

Alena terus membalik halaman.

Ia mulai tersenyum.

"Ini buku harian?"

Raka mengangguk.

"Kurang lebih."

Alena membaca halaman terakhir.

*Terima kasih sudah datang ke dalam hidupku. Aku nggak tahu berapa lama kita akan saling mengenal. Tapi aku senang pernah bertemu denganmu.*

Alena menutup buku tersebut.

"Raka..."

"Aku nggak tahu harus mengatakan apa. Tapi aku nggak mau kamu berpikir bahwa kepergianmu membuat semua yang pernah kita lakukan menjadi sia-sia."

Alena terdiam.

"Aku juga senang mengenalmu."

Raka menarik napas.

"Aku suka menghabiskan waktu bersamamu. Dan sejujurnya, aku nggak ingin semuanya berakhir."

Alena tersenyum kecil.

"Aku juga nggak ingin."

Untuk beberapa saat, mereka hanya saling memandang.

Kemudian Alena mengatakan sesuatu.

"Aku akan kembali ke Bandung hari Minggu."

Raka terdiam.

"Secepat itu?"

Alena mengangguk.

"Ibu sudah mengurus semuanya."

Raka menunduk.

"Kalau begitu, aku akan mengantarmu."

Alena tersenyum.

"Terima kasih."

Hari terakhir Alena di sekolah tiba.

Teman-teman sekelas mengadakan acara kecil untuknya.

Dimas memberikan hadiah berupa buku catatan, sementara Nadia memberikan foto mereka bersama.

Raka hanya berdiri di dekat jendela.

Alena menghampirinya.

"Raka."

"Hm?"

"Jangan terlalu sering menyendiri, ya."

Raka tersenyum tipis.

"Kamu juga jangan lupa makan."

Alena tertawa.

"Masih saja."

Bel pulang berbunyi.

Mereka berjalan bersama menuju gerbang.

Tidak banyak kata yang terucap.

Namun, keduanya tahu bahwa hari itu akan menjadi salah satu kenangan yang sulit dilupakan.

**— Akhir Chapter 9 —**''',
      ),
      NovelChapter(
        title: 'JIKA SUATU HARI KITA BERTEMU LAGI',
        illustration:
            'assets/story_illustrations/sebelum_kita_menjadi_asing_bab_10.png',
        content: '''[Sunset Farewell: An Anime Couple's Moment at the Train Station](https://images.openai.com/static-rsc-4/aWbpYwXv33SxOa7smg3haOlc4wJc_MRrfDcxyPIMtKaafMMT9Iga9ZVUzGWbr_fbTaXMp2ZBTtkgxbgAceq_b3RrIgQD321Yl857Ertlw0qZzpi0u_C7tQIoiI87hjxbpghlADREQHnUpvWKabiIi0RqkQUZ8eGNtU7QdTpTu2M?purpose=inline)

[art.alphacoders.com](https://art.alphacoders.com/arts/view/137650?utm_source=chatgpt.com)

Hari Minggu.

Stasiun kereta dipenuhi orang-orang yang akan melakukan perjalanan.

Raka berdiri di dekat peron sambil memegang sebuah kantong kecil.

Tidak lama kemudian, Alena datang bersama ibunya.

"Kamu benar-benar datang," ujar Alena.

"Kan sudah janji."

Alena tersenyum.

Mereka berdiri di dekat bangku tunggu.

Raka menyerahkan kantong kecil tersebut.

"Ini buat kamu."

Alena membukanya.

Di dalamnya terdapat sebuah gantungan kunci berbentuk buku kecil.

"Lucu banget."

"Katanya kamu suka buku."

Alena tertawa kecil.

"Aku suka."

Beberapa menit kemudian, pengumuman keberangkatan terdengar.

Alena harus segera masuk.

Ia menatap Raka.

"Sepertinya aku harus pergi."

Raka mengangguk.

"Hati-hati di jalan."

Alena memegang buku biru pemberian Raka.

"Aku akan menyimpan ini."

"Jangan sampai hilang."

"Nggak akan."

Mereka terdiam.

Alena kemudian berkata.

"Raka, boleh aku minta satu hal?"

"Apa?"

"Jangan berhenti menulis."

Raka tersenyum.

"Kenapa?"

"Karena aku ingin suatu hari nanti membaca cerita tentang apa saja yang terjadi setelah aku pergi."

Raka mengangguk.

"Kalau begitu, kamu juga harus tetap menulis."

Alena tersenyum.

"Iya."

Sebelum masuk, Alena menoleh sekali lagi.

"Raka."

"Hm?"

"Terima kasih untuk semuanya."

Raka mengangkat tangannya sedikit.

"Sampai bertemu lagi, Alena."

Alena membalas lambaian tangannya.

Kemudian ia pergi bersama ibunya.

Raka tetap berdiri di tempatnya sampai kereta mulai bergerak menjauh.

Ia tidak tahu kapan mereka akan bertemu lagi.

Namun, untuk pertama kalinya, ia tidak merasa bahwa sebuah perpisahan harus selalu menjadi akhir dari segalanya.

**Enam bulan kemudian.**

Raka duduk di bangku dekat jendela kelasnya.

Hari-harinya mulai kembali seperti biasa.

Ia masih berteman dengan Dimas. Nadya juga sesekali mengajaknya berbicara.

Namun, ada satu kebiasaan baru yang tidak pernah ia tinggalkan.

Menulis.

Setiap malam, ia selalu mencatat hal-hal kecil yang terjadi dalam hidupnya.

Suatu sore, ketika sedang berjalan pulang, ponselnya berbunyi.

Sebuah pesan masuk.

**Alena:**

"Halo, Raka. Apa kabar?"

Raka berhenti berjalan.

Ia membaca pesan tersebut sekali lagi.

Kemudian membalas.

**Raka:**

"Aku baik. Kamu bagaimana?"

Tidak lama kemudian, balasan datang.

**Alena:**

"Aku juga baik. Ternyata aku masih menyimpan foto kita waktu di taman."

Raka membuka galeri ponselnya.

Foto yang sama masih ada di sana.

**Raka:**

"Aku juga masih punya."

**Alena:**

"Suatu hari nanti, kalau ada kesempatan, kita harus pergi ke toko buku lagi."

Raka tersenyum.

**Raka:**

"Iya. Kali ini jangan sampai kehujanan."

Alena mengirimkan emoji tertawa.

Raka memasukkan ponselnya ke dalam saku.

Ia kemudian membuka buku kecil berwarna biru miliknya.

Pada halaman terakhir, ia menulis:

*Ada orang yang datang untuk tinggal, ada pula yang datang hanya untuk mengajarkan sesuatu.*

*Aku tidak tahu bagaimana akhir cerita kami.*

*Tapi jika suatu hari nanti kami bertemu lagi, aku ingin menyapanya dengan senyum yang sama seperti hari pertama.*

*Karena bagaimanapun juga, dia pernah menjadi bagian paling indah dari hari-hariku.*

Raka menutup buku tersebut.

Langit sore perlahan berubah jingga.

Dan untuk pertama kalinya, ia tidak lagi takut dengan sesuatu yang disebut perpisahan.

Karena ia akhirnya memahami bahwa beberapa orang mungkin tidak selalu berada di samping kita, tetapi kenangan tentang mereka akan tetap tinggal.

**TAMAT — SEASON 1**''',
      ),
    ],
  ),
  NovelStory(
    title: 'Seribu Musim untuk Memahami Manusia',
    assetSlugOverride: 'seribu_musim_untuk_memahami_manusia',
    coverAssetSlugOverride: 'seribu_musim_untuk_memahami_manusia',
    author: 'Penulis KisahKu',
    genre: 'Fantasy • Drama • Petualangan',
    synopsis: 'Seratus tahun setelah Raja Iblis dikalahkan, elf penyihir Elaria menghadiri pemakaman Pahlawan Fajar Arven dan menyadari bahwa ia tidak pernah memahami kehidupan manusia. Ia memulai perjalanan untuk mempelajari arti waktu dan perpisahan.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'SETELAH SANG RAJA IBLIS MATI',
        content: '''Lima puluh tahun telah berlalu sejak Raja Iblis dikalahkan.

Kerajaan-kerajaan yang dahulu hancur akibat perang kini telah dibangun kembali. Hutan yang terbakar mulai ditumbuhi pepohonan. Jalan-jalan perdagangan kembali ramai, dan para petualang kini lebih sering memburu monster daripada menghadapi pasukan kegelapan.

Dunia akhirnya damai.

Setidaknya, begitulah yang dikatakan manusia.

Di sebuah bukit yang menghadap Kota Edras, seorang elf berambut perak sedang duduk di bawah pohon.

Namanya Elaria.

Ia mengenakan jubah biru tua dan membawa tongkat sihir yang sudah menemaninya selama ratusan tahun.

Di tangannya terdapat sebuah undangan.

*Untuk Elaria Veyne.*

*Dengan berat hati, kami memberitahukan bahwa Arven telah meninggal dunia pada usia 78 tahun.*

Elaria membaca surat itu sekali lagi.

"Sudah meninggal?"

Ia memandang langit.

"Padahal terakhir kali aku bertemu dengannya, dia masih bisa berjalan."

Bagi manusia, lima puluh tahun merupakan waktu yang sangat panjang.

Namun bagi seorang elf, lima puluh tahun terasa seperti musim semi yang berlalu begitu saja.

Elaria berdiri dan mulai berjalan menuju kota.

Pemakaman Arven berlangsung sederhana.

Beberapa penduduk kota datang untuk memberikan penghormatan terakhir kepada pria yang dahulu dikenal sebagai Pahlawan Fajar.

Di depan makamnya berdiri seorang wanita tua.

Rambutnya telah memutih dan tubuhnya terlihat rapuh.

Elaria mengenalinya.

"Mirelle?"

Wanita itu menoleh.

Untuk beberapa saat, ia hanya memandang Elaria.

Kemudian tersenyum.

"Elaria... Kamu tidak berubah sama sekali."

Elaria mendekat.

"Sudah lama."

Mirelle mengangguk.

"Benar. Sangat lama."

Elaria memandang makam di hadapannya.

"Apakah Arven sakit?"

"Beberapa tahun terakhir tubuhnya semakin lemah. Tapi dia selalu mengatakan masih ingin bertemu denganmu."

Elaria terdiam.

"Kenapa dia tidak mengirim surat?"

Mirelle tersenyum sedih.

"Dia pernah mengirim beberapa surat. Mungkin surat-surat itu tidak pernah sampai."

Elaria menunduk.

Ia tidak tahu harus mengatakan apa.

Setelah pemakaman selesai, Mirelle mengajak Elaria duduk di bangku dekat taman.

"Arven sering bercerita tentang perjalanan kalian."

"Dia sering membuat masalah."

Mirelle tertawa kecil.

"Dia juga sering mengatakan bahwa kamu adalah orang paling sulit diajak mengobrol."

"Memang begitu."

Keduanya terdiam.

Mirelle kemudian mengeluarkan sebuah foto lama.

Foto itu memperlihatkan lima orang berdiri di depan sebuah kastil yang runtuh.

Elaria mengenali semuanya.

Arven, Mirelle, Doran, dirinya sendiri, dan seorang pemanah bernama Sylas.

Mereka dahulu adalah kelompok Pahlawan Fajar.

Elaria memperhatikan foto tersebut.

"Kenapa Arven menyimpan ini?"

"Karena itu adalah salah satu kenangan paling berharga dalam hidupnya."

Elaria menatap foto itu lebih lama.

Baginya, perjalanan tersebut hanyalah sepuluh tahun dari kehidupannya yang panjang.

Namun, bagi Arven, itu adalah masa muda yang tidak akan pernah terulang.

Untuk pertama kalinya, Elaria merasa ada sesuatu yang tidak ia pahami.

"Apakah manusia selalu seperti ini?" tanyanya.

"Seperti apa?"

"Begitu cepat pergi."

Mirelle tersenyum tipis.

"Memang begitulah kehidupan manusia."

Elaria kembali melihat foto tersebut.

"Aku ingin bertemu mereka lagi."

Mirelle menatapnya.

"Kalau begitu, jangan menunggu terlalu lama."

Malam itu, Elaria menginap di penginapan kota.

Ia mengeluarkan sebuah buku catatan tua.

Pada halaman pertama tertulis:

*Perjalanan mengalahkan Raja Iblis.*

Ia membuka halaman demi halaman.

Ada catatan tentang monster, tempat yang pernah dikunjungi, jenis sihir yang ditemukan, dan berbagai benda menarik.

Namun, hampir tidak ada catatan tentang teman-temannya.

Elaria mengambil pena.

Ia menulis sebuah kalimat baru.

*Arven telah meninggal.*

Setelah berpikir sejenak, ia menambahkan:

*Aku ternyata masih memiliki banyak hal yang belum kuketahui tentangnya.*

Malam itu, untuk pertama kalinya setelah sekian lama, Elaria tidak langsung tertidur.''',
      ),
      NovelChapter(
        title: 'KOTA YANG MASIH MENGINGAT',
        content: '''Beberapa hari setelah pemakaman Arven, Elaria memutuskan tinggal sementara di Kota Edras.

Kota tersebut telah berubah cukup banyak.

Dahulu, jalanannya dipenuhi bangunan kayu dan toko kecil. Sekarang, bangunan batu berdiri di sepanjang jalan utama.

Namun, ada beberapa tempat yang masih sama.

Salah satunya adalah kedai tua bernama *Tanduk Emas*.

Elaria memasuki kedai tersebut.

Seorang pemilik kedai yang sudah lanjut usia sedang membersihkan meja.

"Selamat datang."

Elaria duduk di dekat jendela.

"Satu teh."

Pemilik kedai memandangnya cukup lama.

"Tunggu sebentar..."

Ia kemudian mendekat.

"Apakah Anda... Elaria?"

Elaria mengangguk.

Wajah pria itu berubah menjadi senyuman.

"Benar-benar Anda! Kakek saya sering bercerita tentang kelompok Pahlawan Fajar."

"Begitu?"

"Katanya, Anda pernah menghancurkan setengah atap kedai ini ketika mencoba membuat sihir."

Elaria terdiam.

"Itu kecelakaan."

Pemilik kedai tertawa.

"Kakek saya mengatakan hal yang sama."

Ia kemudian menyajikan teh.

"Arven sering datang ke sini. Bahkan setelah perang selesai."

Elaria memandangnya.

"Arven?"

"Benar. Dia selalu memesan minuman yang sama."

"Apa?"

"Teh hangat dengan sedikit madu."

Elaria mengangguk.

Ia tidak tahu hal itu.

Pemilik kedai kemudian menunjuk sebuah meja di sudut ruangan.

"Biasanya dia duduk di sana."

Elaria memandang meja tersebut.

"Apakah dia sering datang sendirian?"

"Kadang. Tapi setiap datang, dia selalu bercerita tentang teman-temannya."

Elaria menunduk.

Selama perjalanan dahulu, ia sering menganggap Arven terlalu banyak bicara.

Ia tidak pernah menyadari bahwa pria itu mungkin sedang berusaha menyimpan setiap kenangan.

Sore harinya, Elaria mengunjungi sebuah toko perlengkapan petualang.

Di sana ia menemukan sebuah peta lama.

Peta tersebut menunjukkan jalur yang pernah dilalui kelompok Pahlawan Fajar.

Elaria membelinya.

Ketika keluar dari toko, ia melihat seorang gadis muda sedang berusaha mengangkat sebuah peti besar.

"Berat sekali!"

Peti itu hampir terjatuh.

Elaria mengangkat satu tangan.

Sihir kecil muncul di bawah peti tersebut dan membuatnya melayang.

Gadis itu terkejut.

"Eh?"

"Letakkan saja di sana."

Peti tersebut perlahan turun.

Gadis itu tersenyum lebar.

"Terima kasih!"

Elaria mengangguk.

Gadis itu kemudian memperhatikan telinga panjang Elaria.

"Anda elf?"

"Benar."

"Wah! Aku belum pernah bertemu elf secara langsung."

Elaria hanya tersenyum tipis.

Gadis itu memperkenalkan dirinya.

"Namaku Lunia!"

Elaria mengangguk.

"Senang bertemu denganmu."

"Apakah Anda seorang penyihir?"

"Kurang lebih."

"Apakah Anda seorang petualang?"

Elaria berpikir sebentar.

"Dahulu."

Lunia terlihat kagum.

"Kalau begitu, apakah Anda mengenal kelompok Pahlawan Fajar?"

Elaria memandang gadis itu.

"Aku salah satu anggotanya."

Mata Lunia langsung membesar.

"Benarkah?!"

Elaria menghela napas.

Sepertinya, kehidupannya yang tenang di kota ini tidak akan berlangsung lama.''',
      ),
      NovelChapter(
        title: 'GADIS YANG INGIN MENJADI PETUALANG',
        content: '''Lunia ternyata sangat menyukai cerita petualangan.

Sejak mengetahui identitas Elaria, ia terus mengikutinya dan mengajukan berbagai pertanyaan.

"Apakah benar kalian pernah melawan naga?"

"Benar."

"Apakah kalian pernah memasuki dungeon kuno?"

"Sering."

"Apakah Anda pernah bertarung melawan Raja Iblis?"

Elaria mengangguk.

Lunia hampir tidak bisa menyembunyikan kegembiraannya.

"Hebat sekali!"

Elaria meminum tehnya.

"Pertarungan itu tidak sehebat yang kamu bayangkan."

"Kenapa?"

"Karena perjalanan panjang lebih melelahkan daripada pertarungannya."

Lunia terdiam.

Kemudian ia tersenyum.

"Aku ingin menjadi petualang seperti Anda."

Elaria menatapnya.

"Kenapa?"

"Karena aku ingin melihat dunia."

Elaria mengingat sesuatu.

Dahulu, Arven juga mengatakan hal serupa.

Beberapa hari kemudian, Lunia datang ke penginapan tempat Elaria tinggal.

"Aku punya permintaan!"

Elaria sedang membaca buku sihir.

"Apa?"

"Bolehkah aku ikut perjalanan Anda?"

Elaria menutup bukunya.

"Tidak."

"Kenapa?"

"Perjalanan jauh itu melelahkan. Kamu juga belum memiliki pengalaman."

"Aku bisa belajar!"

Elaria menggeleng.

Lunia tidak menyerah.

"Kalau begitu, ajari aku sihir dasar."

Elaria memandang gadis tersebut.

"Kenapa harus aku?"

"Karena Anda adalah penyihir hebat."

Elaria terdiam cukup lama.

Akhirnya ia menghela napas.

"Baiklah. Tapi hanya dasar."

Lunia langsung tersenyum.

Pelajaran pertama dimulai di halaman belakang penginapan.

Elaria meletakkan sebuah batu kecil di atas meja.

"Untuk menggunakan sihir, kamu harus memahami aliran mana di dalam tubuhmu."

Lunia mengangguk serius.

"Baik!"

"Jangan terburu-buru."

Lunia mengangkat tangannya.

Beberapa detik kemudian, batu itu bergerak sedikit.

"Berhasil!"

Elaria memperhatikan batu tersebut.

"Lumayan."

Lunia tersenyum bangga.

Namun, beberapa saat kemudian, batu itu terlempar ke arah jendela.

*Prang!*

Kaca penginapan pecah.

Elaria menutup mata.

"Sepertinya aku harus mulai dari pelajaran memperbaiki jendela."

Lunia tertawa gugup.

Hari itu, Elaria mulai memahami bahwa menemani seseorang belajar membutuhkan kesabaran yang jauh lebih besar daripada yang ia bayangkan.''',
      ),
      NovelChapter(
        title: 'DESA DI UJUNG MUSIM GUGUR',
        content: '''Setelah beberapa minggu tinggal di Edras, Elaria memutuskan melanjutkan perjalanan.

Lunia berhasil mendapatkan izin dari keluarganya untuk ikut sampai ke desa berikutnya.

Mereka berjalan melewati jalan setapak yang dikelilingi pepohonan.

Daun-daun berwarna merah dan kuning berguguran.

"Indah sekali," ujar Lunia.

Elaria mengangguk.

"Ini musim gugur."

"Aku tahu."

"Kalau begitu kenapa bertanya?"

Lunia tertawa.

Mereka berjalan cukup lama hingga tiba di sebuah desa kecil bernama Velmora.

Desa itu terkenal karena festival musim gugurnya.

Penduduk desa sedang mempersiapkan berbagai makanan dan hiasan.

Seorang nenek menyambut mereka.

"Kalian datang tepat waktu. Festival akan dimulai besok."

Lunia langsung bersemangat.

"Festival apa?"

"Festival Panen. Kami merayakan hasil panen dan mengenang orang-orang yang telah membantu desa ini."

Elaria memperhatikan hiasan yang digantung di sepanjang jalan.

Sebuah papan kayu berisi nama-nama penduduk yang telah meninggal.

Di antara nama tersebut, terdapat nama seorang petani tua yang dahulu pernah membantu kelompok Pahlawan Fajar.

Elaria mengingat wajahnya.

"Dulu dia masih muda."

Nenek itu tersenyum.

"Anda mengenalnya?"

"Dia pernah membantu kami ketika melewati desa ini."

"Dia selalu bercerita tentang kalian."

Lunia menoleh kepada Elaria.

"Kalian benar-benar pernah mengunjungi banyak tempat."

Elaria mengangguk.

Namun, ia tidak pernah berpikir bahwa orang-orang yang mereka temui dahulu akan mengingat perjalanan itu selama hidup mereka.

Malamnya, penduduk desa mengadakan pesta kecil.

Lunia ikut menari bersama anak-anak desa.

Elaria duduk di dekat api unggun.

Seorang anak kecil datang menghampirinya.

"Nenek elf, kenapa tidak ikut menari?"

Elaria menoleh.

"Aku tidak bisa."

"Kenapa?"

"Belum pernah belajar."

Anak itu mengulurkan tangan.

"Aku ajari!"

Elaria memandang tangan kecil tersebut.

Kemudian ia berdiri.

Gerakannya kaku dan beberapa kali hampir salah langkah.

Anak-anak tertawa.

Lunia juga ikut tertawa dari kejauhan.

Elaria tidak merasa tersinggung.

Malam itu, ia justru menikmati sesuatu yang sederhana.

Tidak ada monster.

Tidak ada peperangan.

Tidak ada misi menyelamatkan dunia.

Hanya sebuah desa kecil yang merayakan hasil panen bersama orang-orang yang mereka sayangi.

Ketika kembali ke penginapan, Elaria menulis di buku catatannya:

*Hari ini aku menghadiri festival musim gugur.*

*Lunia tertawa sangat keras ketika melihatku menari.*

*Sepertinya manusia memiliki banyak cara sederhana untuk merasa bahagia.*''',
      ),
      NovelChapter(
        title: 'PANDAI BESI YANG SUDAH TUA',
        content: '''Perjalanan Elaria dan Lunia membawa mereka menuju Pegunungan Durn.

Di sana terdapat sebuah kota kecil yang terkenal dengan hasil kerajinan besinya.

Elaria mengenal tempat tersebut.

Dahulu, Doran pernah tinggal di sana.

Mereka menemukan sebuah bengkel tua di pinggir kota.

Seorang kurcaci sedang memukul besi di depan tungku.

"Selamat siang," ujar Elaria.

Kurcaci itu berhenti.

Ia memandang wajah Elaria.

Kemudian tertawa keras.

"HA! Aku tahu telinga itu!"

Elaria tersenyum kecil.

"Doran."

Kurcaci tua tersebut berjalan menghampirinya.

"Kau akhirnya datang juga!"

Doran memeluk Elaria dengan kedua tangannya.

"Sudah berapa lama?"

"Lima puluh tahun."

"Lima puluh tahun?! Bagiku baru seperti kemarin!"

Elaria tertawa kecil.

Lunia memperhatikan mereka dengan kagum.

"Jadi, Anda benar-benar mengenal semua anggota Pahlawan Fajar?"

Doran mengangguk.

"Sayangnya, sebagian besar sudah pergi."

Ia kemudian mengajak mereka masuk ke bengkel.

Di dalam bengkel terdapat berbagai senjata tua.

Salah satunya adalah pedang milik Arven.

Elaria mendekatinya.

"Kenapa pedang ini ada di sini?"

Doran mengusap jenggotnya.

"Arven pernah datang beberapa tahun lalu. Dia memintaku memperbaiki pedangnya, tetapi akhirnya tidak pernah mengambilnya."

Elaria menyentuh gagang pedang tersebut.

"Dia masih menggunakan pedang ini?"

"Sesekali. Katanya pedang itu mengingatkannya pada perjalanan kalian."

Doran kemudian duduk.

"Kau tahu, Elaria? Arven sering datang kemari."

"Untuk apa?"

"Untuk berbicara tentang masa lalu."

Doran tertawa kecil.

"Dia selalu mengingat kejadian-kejadian kecil. Bahkan pertengkaran kalian karena masalah makanan."

Elaria mengingat kejadian tersebut.

Ia memang pernah berdebat dengan Arven karena pria itu menghabiskan makanan yang seharusnya menjadi bagiannya.

"Dia benar-benar mengingat hal seperti itu?"

"Manusia memang seperti itu. Kami tidak punya waktu sebanyak kalian, jadi hal-hal kecil terkadang menjadi sangat berharga."

Elaria terdiam.

Sebelum mereka pergi, Doran memberikan sebuah benda kecil.

Sebuah liontin berbentuk bintang.

"Ini milik Arven. Dia menitipkannya untukmu."

Elaria menerima benda tersebut.

"Apa katanya?"

Doran tersenyum.

"Katanya, kalau suatu hari kau kembali, berikan ini kepadanya."

Elaria memandang liontin itu.

"Dia seharusnya memberikan langsung."

Doran tidak menjawab.

Ia hanya tersenyum.

Elaria kemudian menyimpan liontin tersebut.

Hari itu, ia kembali menyadari bahwa manusia bisa menyimpan begitu banyak kenangan dalam benda-benda sederhana.''',
      ),
      NovelChapter(
        title: 'SURAT YANG TERLAMBAT DIBACA',
        content:
            '''Di kota berikutnya, Elaria menerima sebuah paket dari Mirelle.

Paket itu berisi beberapa surat lama yang dahulu dikirim Arven.

Mirelle menyertakan sebuah pesan.

*Elaria, aku menemukan surat-surat ini di rumah lama Arven. Sepertinya beberapa di antaranya tidak pernah sampai kepadamu.*

Elaria duduk di penginapan dan membuka surat pertama.

*Elaria.*

*Aku harap kau masih mengingat perjalanan kita.*

*Lunia? Tidak, bukan. Itu nama gadis yang mungkin akan kutemui di masa depan. Aku hanya sedang menulis agar tidak lupa.*

*Beberapa tahun terakhir aku mulai merasa tubuhku semakin lemah. Dokter mengatakan itu hal biasa.*

*Namun, ada satu hal yang membuatku penasaran.*

*Apakah kau masih melakukan perjalanan?*

Elaria membuka surat berikutnya.

*Hari ini aku pergi ke bukit tempat kita pertama kali bertemu.*

*Aku duduk cukup lama di sana.*

*Aku ingat bagaimana kau menolak bergabung dengan kelompok kami karena menganggap manusia terlalu merepotkan.*

Elaria tersenyum kecil.

Ia mengingat kejadian itu.

Arven memang membutuhkan waktu berhari-hari untuk meyakinkannya.

Surat ketiga lebih pendek.

*Elaria, jika suatu hari kau kembali ke kota ini, aku ingin mengajakmu melihat matahari terbit dari bukit timur.*

*Dahulu kita pernah berjanji akan melakukannya setelah perang selesai.*

*Sayangnya, sepertinya aku terlalu sering menunda.*

Elaria berhenti membaca.

Ia memandang jendela.

Matahari hampir tenggelam.

Selama bertahun-tahun, ia tidak pernah menganggap janji tersebut penting.

Baginya, bukit itu akan selalu ada.

Matahari akan selalu terbit.

Dan mereka masih memiliki banyak waktu.

Namun, ternyata tidak semua orang memiliki waktu yang sama.

Malam itu, Lunia menemukan Elaria duduk di dekat jendela.

"Anda belum tidur?"

"Belum."

Lunia melihat surat di tangannya.

"Surat dari teman Anda?"

Elaria mengangguk.

"Apakah isinya menyedihkan?"

Elaria berpikir sebentar.

"Sedikit."

Lunia duduk di sebelahnya.

"Kalau begitu, jangan disimpan sendiri."

Elaria memandang gadis tersebut.

"Apa maksudmu?"

"Ceritakan saja. Kadang, bercerita membuat sesuatu terasa lebih ringan."

Elaria kemudian mulai bercerita tentang Arven.

Tentang perjalanan mereka, pertengkaran kecil, dan janji yang belum sempat ditepati.

Lunia mendengarkan tanpa menyela.

Ketika Elaria selesai, Lunia berkata:

"Kalau begitu, kita bisa pergi ke bukit itu."

Elaria menoleh.

"Untuk apa?"

"Untuk menepati janji yang belum sempat dilakukan."

Elaria tersenyum tipis.

"Benar juga."''',
      ),
      NovelChapter(
        title: 'TEMPAT YANG PERNAH KITA JANJIKAN',
        content: '''Pagi hari, Elaria dan Lunia tiba di bukit timur.

Langit masih gelap.

Mereka duduk di atas rumput sambil menunggu matahari terbit.

Lunia menguap.

"Kenapa harus sepagi ini?"

"Karena matahari terbit pada pagi hari."

"Aku tahu..."

Elaria tersenyum kecil.

Beberapa menit berlalu.

Cahaya jingga mulai muncul di balik pegunungan.

Lunia memandang langit.

"Wah..."

Elaria juga memperhatikan pemandangan tersebut.

Ia membayangkan Arven duduk di tempat yang sama, puluhan tahun lalu.

Mungkin pria itu pernah datang sendirian.

Mungkin ia juga menunggu matahari seperti mereka sekarang.

"Indah, ya?" tanya Lunia.

Elaria mengangguk.

"Benar."

"Apakah Anda sedih karena teman Anda tidak bisa melihatnya lagi?"

Elaria terdiam.

"Aku tidak tahu."

Lunia menoleh.

"Kenapa?"

"Karena selama ini aku tidak pernah berpikir bahwa suatu hari dia tidak akan ada."

Lunia kembali melihat matahari.

"Menurutku, mungkin dia pernah melihat matahari terbit di sini."

Elaria memandangnya.

"Benar."

Ia tersenyum.

"Dan mungkin itu sudah cukup."

Setelah matahari terbit, mereka berjalan menuruni bukit.

Di tengah perjalanan, Lunia tersandung batu kecil dan hampir jatuh.

Elaria menangkap tangannya.

"Hati-hati."

Lunia tertawa malu.

"Maaf."

Elaria tidak melepaskan tangannya sampai mereka tiba di jalan yang lebih rata.

Lunia kemudian bertanya.

"Apakah Anda akan terus mengembara setelah ini?"

"Sepertinya."

"Bolehkah aku terus ikut?"

Elaria memandang gadis itu.

"Perjalanan kita masih panjang. Kamu mungkin akan merasa bosan."

Lunia tersenyum.

"Kalau bersama Anda, sepertinya tidak."

Elaria menghela napas.

"Baiklah."

Lunia bersorak kecil.

Elaria kembali berjalan.

Namun, kali ini ia tidak merasa keberatan dengan seseorang yang berjalan di sampingnya.''',
      ),
      NovelChapter(
        title: 'KEHIDUPAN YANG TIDAK ABADI',
        content: '''Dua tahun berlalu.

Elaria dan Lunia telah mengunjungi banyak tempat.

Mereka pernah membantu sebuah desa menghadapi monster hutan, menemukan reruntuhan penyihir kuno, dan mengantarkan obat ke sebuah kota kecil.

Lunia kini telah menjadi penyihir pemula yang cukup terampil.

Suatu hari, mereka tiba di sebuah desa bernama Lothen.

Desa itu terkenal dengan taman bunga yang luas.

Di sana tinggal seorang wanita tua yang dahulu merupakan teman perjalanan Mirelle.

Namanya Selma.

Elaria mengunjungi rumahnya.

"Selma?"

Wanita itu membuka pintu.

"Siapa?"

"Ini aku. Elaria."

Selma memperhatikan wajahnya.

Kemudian tersenyum.

"Oh... Elf dari kelompok Arven."

Mereka duduk di ruang tamu.

Selma mulai bercerita tentang masa lalu.

Tentang bagaimana Mirelle pernah membantu desa tersebut ketika wabah penyakit menyebar.

Tentang bagaimana Arven membangun jembatan kecil untuk menghubungkan dua bagian desa.

Tentang bagaimana Doran membuat alat pertanian tanpa meminta bayaran.

Elaria mendengarkan dengan saksama.

Ia baru menyadari bahwa teman-temannya pernah melakukan begitu banyak hal yang tidak pernah ia ketahui.

"Mereka semua orang baik," ujar Selma.

Elaria mengangguk.

"Benar."

Selma kemudian bertanya.

"Apakah mereka masih hidup?"

Elaria menunduk.

"Sebagian besar sudah meninggal."

Selma terdiam.

Kemudian ia tersenyum.

"Setidaknya mereka pernah ada."

Kalimat itu terus terngiang di kepala Elaria.

Sore harinya, Elaria berjalan di taman bunga bersama Lunia.

"Menurutmu, apa yang terjadi setelah seseorang meninggal?" tanya Lunia.

Elaria berpikir.

"Aku tidak tahu."

"Anda sudah hidup selama ratusan tahun. Pasti sudah melihat banyak orang meninggal."

"Benar."

"Apakah itu tidak membuat Anda terbiasa?"

Elaria berhenti berjalan.

"Tidak."

Lunia memandangnya.

Elaria melanjutkan.

"Awalnya aku mengira, karena aku hidup lebih lama, aku akan terbiasa melihat orang-orang pergi."

Ia memandang bunga-bunga di taman.

"Ternyata, setiap orang memiliki sesuatu yang berbeda. Kehilangan satu orang tidak pernah sama dengan kehilangan orang lain."

Lunia terdiam.

Kemudian ia tersenyum.

"Kalau begitu, mari kita membuat lebih banyak kenangan."

Elaria mengangguk.

"Ya."

Hari itu, mereka membeli beberapa bunga dan menanamnya di taman desa.

Elaria tidak tahu berapa lama bunga tersebut akan hidup.

Namun, ia mulai memahami bahwa sesuatu tidak harus bertahan selamanya agar memiliki arti.''',
      ),
      NovelChapter(
        title: 'NAMA-NAMA YANG TERTINGGAL',
        content: '''Bertahun-tahun berlalu.

Lunia kini berusia 25 tahun.

Ia telah menjadi penyihir yang cukup terkenal di beberapa kota.

Sementara Elaria masih terlihat sama seperti dahulu.

Mereka kembali ke Kota Edras setelah perjalanan panjang.

Di sana, Elaria menerima kabar bahwa Mirelle telah meninggal dunia.

Ia meninggal dengan tenang di rumah perawatannya.

Elaria datang mengunjungi makamnya.

Di samping makam Mirelle terdapat sebuah batu kecil bertuliskan:

*Untuk orang-orang yang pernah membuat dunia menjadi lebih baik.*

Elaria duduk cukup lama.

Lunia berdiri di belakangnya.

"Apakah Anda baik-baik saja?"

Elaria mengangguk.

"Aku hanya berpikir."

"Tentang apa?"

"Dahulu, aku mengira perang adalah hal terbesar yang pernah dilakukan kelompok kami."

Ia memandang makam Mirelle.

"Tapi ternyata, setelah perang berakhir, mereka tetap melakukan banyak hal. Arven membantu penduduk desa. Mirelle merawat orang sakit. Doran membuat peralatan bagi para petani."

Lunia duduk di sampingnya.

"Dan Anda?"

Elaria terdiam.

"Aku hanya mengumpulkan sihir."

Lunia tersenyum.

"Anda juga membantu banyak orang."

Elaria menoleh.

"Benarkah?"

"Tentu saja. Anda membantu desa, mengajari anak-anak sihir, dan menemani saya selama perjalanan."

Elaria tersenyum kecil.

"Begitu rupanya."

Malam harinya, Elaria membuka buku catatannya.

Halaman-halamannya kini dipenuhi tulisan.

Tentang Arven.

Tentang Mirelle.

Tentang Doran.

Tentang desa-desa yang pernah mereka kunjungi.

Dan tentang Lunia.

Ia membalik halaman terakhir.

Kemudian menulis:

*Dahulu aku tidak pernah mengerti mengapa manusia begitu menghargai kenangan.*

*Mereka menyimpan foto, surat, benda-benda kecil, bahkan cerita tentang hal-hal yang sudah lama berlalu.*

*Sekarang aku mulai mengerti.*

*Karena bagi mereka, waktu tidak pernah cukup panjang.*

Elaria menutup buku itu.

Di luar jendela, bintang-bintang terlihat memenuhi langit.

Ia memandangnya cukup lama.

Kemudian berkata pelan:

"Terima kasih, Arven."''',
      ),
      NovelChapter(
        title: 'PERJALANAN YANG BELUM SELESAI',
        illustration: 'assets/story_illustrations/seribu_musim_untuk_memahami_manusia_bab_10.png',
        content: '''[Why Frieren Beyond Journey's End Hits So Hard
 – Rescene Studio](https://images.openai.com/static-rsc-4/PEtzjHvogeQY-e19yngCQfJOfvD6N1W_BZwqhhR2FQNsyhifAerLn-P-hsJBeyfMOSYhdOppheb_c6dqNnVIlNFjXS0pkLMunHMUfPpvkOSdO0sM-QV3p-mAUxeFreGmNxc1YufMgKH9hbeQubMx0uYnmcnXis2Z9RZP_-yoLQA?purpose=inline)

[rescenestudio.com](https://rescenestudio.com/blogs/news/why-frieren-beyond-journeys-end-hits-so-hard?utm_source=chatgpt.com)

Pagi itu, Elaria dan Lunia meninggalkan Kota Edras.

Mereka membawa dua tas perjalanan dan sebuah peta tua.

Lunia berjalan sambil melihat peta.

"Kita akan pergi ke mana sekarang?"

Elaria memandang jalan di hadapannya.

"Ada sebuah desa di sebelah barat."

"Untuk mencari sihir?"

"Bukan."

Lunia terlihat terkejut.

"Lalu?"

"Arven pernah bercerita tentang desa itu. Katanya, ada sebuah danau yang airnya bisa memantulkan bintang dengan sangat jelas."

Lunia tersenyum.

"Kita akan melihatnya?"

"Ya."

Lunia melompat kecil.

"Bagus! Aku ingin melihatnya!"

Mereka melanjutkan perjalanan.

Setelah beberapa saat, Lunia bertanya.

"Elaria."

"Hm?"

"Apakah Anda masih merasa waktu berjalan terlalu cepat?"

Elaria berpikir sebentar.

"Dahulu, aku selalu merasa manusia terlalu terburu-buru."

"Kalau sekarang?"

"Sekarang aku mulai memahami alasannya."

Lunia tersenyum.

Elaria kemudian berhenti berjalan.

Ia memandang pepohonan yang tertiup angin.

"Selama ratusan tahun, aku selalu berpikir bahwa aku memiliki banyak waktu untuk melakukan apa pun."

Ia melanjutkan langkahnya.

"Tapi ternyata, memiliki banyak waktu bukan berarti aku harus menunda semuanya."

Lunia mengangguk.

"Benar."

Elaria menoleh kepadanya.

"Kalau ada seseorang yang ingin kamu temui, temuilah. Kalau ada tempat yang ingin kamu kunjungi, pergilah. Jangan menunggu terlalu lama."

Lunia tersenyum.

"Apakah itu nasihat dari pengalaman Anda?"

"Kurang lebih."

Mereka tertawa kecil.

Malam tiba.

Mereka beristirahat di sebuah bukit.

Lunia sudah tertidur di dekat api unggun.

Elaria masih terjaga.

Ia membuka buku catatan dan melihat tulisan-tulisan lama.

Pada halaman paling awal terdapat catatan tentang perjalanan mengalahkan Raja Iblis.

Pada halaman-halaman berikutnya terdapat nama teman-temannya.

Arven.

Mirelle.

Doran.

Sylas.

Dan sekarang, Lunia.

Elaria mengambil pena.

Ia menulis sebuah kalimat baru.

*Dahulu aku mengembara untuk menemukan sihir yang belum pernah kulihat.*

*Sekarang aku mengembara untuk mengenal dunia dan orang-orang yang ada di dalamnya.*

Ia berhenti sebentar.

Kemudian menambahkan:

*Mungkin, inilah arti sebuah perjalanan yang sesungguhnya.*

Elaria menutup buku tersebut.

Ia memandang Lunia yang sedang tertidur.

Kemudian tersenyum kecil.

"Besok kita lanjutkan perjalanan."

Angin malam bertiup pelan.

Di langit, bintang-bintang bersinar seperti biasanya.

Dunia telah berubah sejak Raja Iblis dikalahkan.

Orang-orang yang dahulu berjuang bersama Elaria telah pergi satu per satu.

Namun, perjalanan tidak benar-benar berakhir.

Selama masih ada tempat yang belum dikunjungi, cerita yang belum didengar, dan orang-orang yang belum dikenal, Elaria masih memiliki alasan untuk terus melangkah.

**TAMAT — SEASON 1**''',
      ),
    ],
  ),
  NovelStory(
    title: 'Sebelum Lagu Terakhir Berakhir',
    assetSlugOverride: 'sebelum_lagu_terakhir_berakhir',
    coverAssetSlugOverride: 'sebelum_lagu_terakhir_berakhir',
    author: 'Penulis KisahKu',
    genre: 'Romansa • Musik • Slice of Life',
    synopsis: 'Alya, vokalis band idol Starlight, tanpa sengaja bertemu Raka di stasiun setelah keduanya melewatkan kereta terakhir. Pertemuan sederhana itu mengubah cara mereka memahami mimpi, rahasia, dan cinta.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Kereta Terakhir yang Terlewat',
        illustration: 'assets/story_illustrations/sebelum_lagu_terakhir_berakhir_bab_01.png',
        content: '''Pukul 23.48.

Suara langkah kaki terdengar menggema di lorong stasiun yang mulai sepi.

Seorang perempuan berlari kecil sambil memegang tas selempangnya.

"Tunggu! Tunggu sebentar!"

Namun, saat ia tiba di depan gerbang tiket, kereta terakhir sudah berangkat.

Perempuan itu berhenti dan menatap papan jadwal.

*Kereta berikutnya akan beroperasi mulai pukul 05.00.*

"Serius? Cuma telat dua menit..."

Namanya Alya Renata. Usianya sembilan belas tahun dan ia merupakan vokalis utama Starlight, sebuah band idol yang sedang berada di puncak popularitas.

Wajahnya sering muncul di televisi, poster, dan berbagai iklan. Namun malam ini, ia hanya ingin pulang tanpa dikenali siapa pun.

Karena itulah ia mengenakan hoodie abu-abu, masker, dan topi.

Alya duduk di bangku tunggu dan menghela napas.

"Besok latihan jam sepuluh lagi..."

Beberapa menit kemudian, seorang laki-laki datang dengan napas terengah-engah.

"Ah... sial."

Namanya Raka Aditya. Ia mahasiswa yang bekerja paruh waktu di sebuah toko musik.

Raka juga terlambat mengejar kereta terakhir.

Ia melihat Alya duduk sendirian, lalu mengambil tempat di ujung bangku yang sama.

"Kereta terakhir juga?"

Alya sedikit terkejut.

"Iya."

"Berarti kita senasib."

Raka tertawa kecil.

Mereka kemudian berbincang sambil menunggu waktu berlalu. Raka bercerita tentang pekerjaannya di toko musik, sedangkan Alya mengaku bekerja di sebuah perusahaan hiburan.

Ketika Raka mengeluarkan ponselnya, Alya melihat aplikasi musik yang terbuka.

"Starlight?" tanyanya.

Raka langsung bersemangat.

"Kamu suka juga?"

Alya mengangguk.

"Suka beberapa lagunya."

"Aku penggemar mereka. Terutama vokalisnya."

Alya menahan senyum di balik masker.

"Kenapa?"

"Karena suaranya bagus. Rasanya seperti dia benar-benar memahami lagu yang dinyanyikannya."

Alya terdiam.

"Kalau suatu hari kamu bertemu dengannya, apa yang akan kamu katakan?"

Raka berpikir sejenak.

"Aku akan bilang terima kasih. Lagu-lagunya pernah membantu aku melewati hari yang berat."

Alya menunduk.

Untuk pertama kalinya malam itu, seseorang membicarakan musiknya tanpa meminta foto atau tanda tangan.

Pukul 04.52, pengumuman kereta pertama terdengar.

Mereka berdiri dan bersiap menuju peron masing-masing.

"Oh iya, namamu siapa?" tanya Raka.

Alya sempat ragu.

"Aira."

"Kalau aku Raka. Senang bertemu denganmu, Aira."

Alya tersenyum.

"Senang bertemu denganmu juga."

Sebelum berpisah, Raka memberikan rekomendasi lagu Starlight berjudul *Until Tomorrow*.

Alya mengangguk dan berjanji akan mendengarkannya.

Ketika kereta mulai bergerak, Alya membuka ponselnya dan memutar lagu tersebut.

Lagu itu adalah lagu yang ia tulis sendiri.

Ia kemudian mengirim pesan kepada sahabatnya, Keira.

**Alya:** Kei, menurutmu aneh nggak kalau ada seseorang menyukai lagu kita, tapi nggak tahu kalau kita yang menyanyikannya?

**Keira:** Kamu habis ketemu siapa?

**Alya:** Seseorang yang menarik.

Alya memandang jendela kereta.

Malam itu, ia berharap bisa bertemu Raka lagi.

Bukan sebagai Alya Renata, sang vokalis Starlight.

Melainkan sebagai Aira.''',
      ),
      NovelChapter(
        title: 'Gadis Bernama Aira',
        content: '''

Tiga hari setelah pertemuan di stasiun, Alya kembali menjalani rutinitasnya.

Latihan vokal, latihan koreografi, wawancara, pemotretan, dan rapat bersama manajemen.

Semuanya terasa seperti biasa.

Namun, ada satu hal yang terus mengganggu pikirannya.

Raka.

"Hei, Alya!"

Keira menepuk bahunya.

"Kamu dari tadi melamun."

Alya tersentak.

"Enggak."

"Jangan bohong. Sejak tadi kamu melihat ponsel."

Keira mendekat dan mencoba mengintip layar.

Alya buru-buru mematikannya.

"Rahasia!"

Keira langsung tertawa.

"Wah, menarik sekali."

Sementara itu, di toko musik tempat Raka bekerja, sebuah kejadian kecil sedang berlangsung.

Raka sedang merapikan beberapa CD ketika pintu toko terbuka.

Ting!

Seorang perempuan masuk mengenakan hoodie abu-abu dan masker.

Raka tidak langsung memperhatikannya.

Namun, ketika perempuan itu mendekati rak CD Starlight, Raka merasa pernah melihatnya.

"Eh?"

Perempuan itu menoleh.

Raka menunjuk wajahnya.

"Kamu... Aira?"

Perempuan tersebut langsung terkejut.

"Raka?"

Raka tertawa.

"Benar-benar kamu! Kebetulan sekali."

Alya sebenarnya sengaja datang ke toko tersebut setelah menemukan alamatnya dari nama toko yang disebutkan Raka saat mereka bertemu.

Namun, ia tidak menyangka akan langsung bertemu dengannya.

"Aku cuma sedang lewat," jawab Alya.

"Sedang mencari CD?"

"Iya. Aku ingin melihat-lihat."

Raka kemudian menunjukkan beberapa album Starlight.

"Kalau kamu suka mereka, aku rekomendasikan album ini."

Alya mengambil album tersebut.

"Ini album terbaru, kan?"

"Iya. Tapi menurutku album pertama mereka lebih bagus."

"Kenapa?"

"Karena terasa lebih jujur. Mereka belum terlalu terkenal waktu itu, jadi lagunya terasa lebih sederhana."

Alya tersenyum kecil.

"Aku juga suka album pertama mereka."

Raka kemudian menawarkan kursi di dekat meja kasir.

Mereka berbincang cukup lama hingga Raka hampir lupa bahwa ia sedang bekerja.

Sebelum pulang, Alya membeli satu CD Starlight.

"Terima kasih sudah merekomendasikannya."

"Sama-sama. Datang lagi kalau mau."

Alya mengangguk.

Saat berjalan keluar, Raka tiba-tiba memanggilnya.

"Aira!"

Alya menoleh.

"Ya?"

"Kalau kamu tidak keberatan, boleh minta kontakmu?"

Alya terdiam sebentar.

Kemudian ia tersenyum.

"Boleh."

Malam itu, Raka mendapatkan nomor telepon perempuan yang ditemuinya di stasiun.

Ia tidak tahu bahwa perempuan tersebut adalah orang yang fotonya terpampang di poster besar tepat di seberang jalan toko musiknya.''',
      ),
      NovelChapter(
        title: 'Lagu yang Selalu Kudengar',
        content: '''

Sejak pertemuan di toko musik, Raka dan Alya mulai sering bertukar pesan.

Awalnya hanya percakapan sederhana.

**Raka:** Sudah dengar album yang kemarin?

**Aira:** Sudah.

**Raka:** Bagaimana menurutmu?

**Aira:** Bagus. Terutama lagu terakhir.

**Raka:** Nah, kan! Aku juga suka lagu itu.

Percakapan yang awalnya singkat perlahan menjadi lebih panjang.

Mereka membicarakan musik, film, makanan, dan hal-hal sederhana lainnya.

Suatu sore, Raka mengajak Alya pergi ke sebuah kafe kecil yang sering ia kunjungi.

Alya datang menggunakan pakaian sederhana seperti biasanya.

"Kamu sudah lama menunggu?" tanyanya.

"Baru lima menit."

Alya duduk di hadapannya.

"Tempatnya nyaman."

"Makanya aku sering ke sini."

Raka mengeluarkan sebuah buku kecil dari tasnya.

Alya melihat beberapa tulisan dan coretan notasi musik.

"Itu apa?"

Raka sedikit gugup.

"Ah, ini cuma catatan."

"Kamu menulis lagu?"

"Sedikit."

"Boleh aku lihat?"

Raka menyerahkan buku tersebut.

Alya membaca beberapa baris lirik yang ditulis Raka.

Tulisan itu sederhana, tetapi terasa tulus.

"Bagus."

Raka langsung menggeleng.

"Belum selesai."

"Kenapa belum?"

"Aku tidak tahu bagaimana melanjutkannya."

Alya mengembalikan buku tersebut.

"Mungkin kamu terlalu memikirkan bagaimana lagu itu akan terdengar."

Raka menatapnya.

"Menurutmu?"

"Menurutku, tulis saja apa yang ingin kamu ceritakan. Tidak semua lagu harus sempurna."

Raka tersenyum.

"Kamu terdengar seperti penyanyi profesional."

Alya tertawa kecil.

"Mungkin aku memang suka musik."

Mereka menghabiskan sore itu dengan mendengarkan lagu bersama.

Saat sebuah lagu Starlight diputar, Raka memberikan satu sisi earphone kepada Alya.

"Kamu tahu? Ini lagu yang paling sering aku dengarkan saat sedang lelah."

Alya menatap layar ponselnya.

"Kenapa?"

"Karena lagu ini mengingatkanku bahwa tidak apa-apa kalau hari ini gagal. Besok masih ada kesempatan."

Alya tersenyum.

"Kalau begitu, aku senang kamu menyukainya."

Hari itu, Alya pulang dengan perasaan yang sulit dijelaskan.

Ia mulai menyukai percakapan sederhana bersama Raka.

Bahkan, ia mulai menantikan pesan darinya setiap malam.''',
      ),
      NovelChapter(
        title: 'Dunia yang Berbeda',
        content: '''

Hari Sabtu menjadi hari yang sangat sibuk bagi Starlight.

Mereka dijadwalkan tampil dalam sebuah konser musik besar.

Raka sudah membeli tiket sejak beberapa minggu sebelumnya.

Dimas, sahabatnya, ikut menemani.

"Rak, kamu yakin mau datang sepagi ini?"

"Ya. Aku ingin dapat tempat yang bagus."

"Padahal konsernya masih beberapa jam lagi."

Raka mengangkat tiketnya.

"Ini Starlight, Dim."

Dimas tertawa.

"Iya, iya. Aku tahu kamu penggemar berat mereka."

Di belakang panggung, Alya sedang mempersiapkan diri.

Keira mendekatinya.

"Kamu tahu? Hari ini banyak sekali penggemar yang datang."

Alya mengangguk.

"Semoga semuanya berjalan lancar."

Miranda, manajer mereka, masuk ke ruang tunggu.

"Lima menit lagi kalian naik panggung."

Alya menarik napas panjang.

Ia selalu menyukai momen sebelum pertunjukan dimulai.

Ketika lampu panggung padam, teriakan penonton langsung memenuhi arena.

Musik pembuka terdengar.

Starlight muncul di atas panggung.

Raka berdiri di antara ribuan penonton.

"STAAARLIGHT!"

Dimas menutup salah satu telinganya.

"Berisik banget!"

Raka tertawa.

Namun, ketika Alya mulai menyanyikan lagu pertama, ia terdiam.

Suara itu.

Suara yang selama ini ia dengarkan melalui earphone.

Kini terdengar langsung di hadapannya.

Raka tersenyum lebar.

"Dia benar-benar hebat..."

Setelah beberapa lagu, Alya mengambil mikrofon.

"Terima kasih sudah datang malam ini!"

Penonton bersorak.

Alya memandang ke arah penonton.

Matanya tanpa sengaja berhenti pada seorang laki-laki yang berdiri di bagian tengah.

Raka.

Ia mengenali wajah itu.

Raka sedang mengangkat lightstick sambil tersenyum.

Alya hampir kehilangan fokus.

Keira yang berdiri di sebelahnya menyadari hal tersebut.

Namun, Alya segera kembali bernyanyi.

Malam itu, Raka pulang dengan hati senang.

Ia mengunggah foto konser ke media sosial.

**Raka:** Konser terbaik tahun ini. Suara Alya benar-benar luar biasa!

Di tempat lain, Alya membaca unggahan itu.

Ia tersenyum sendiri.

Namun, kemudian ia melihat foto dirinya di panggung.

Sebuah pengingat bahwa dunia mereka sebenarnya sangat berbeda.

Raka mengenal Alya sebagai seorang idol.

Tetapi Aira adalah seseorang yang mulai ia sukai.

Dan kedua identitas itu tidak mungkin terus dipisahkan.''',
      ),
      NovelChapter(
        title: 'Rahasia di Balik Panggung',
        content: '''

Beberapa hari setelah konser, Alya mulai merasa kesulitan mengatur waktunya.

Jadwal Starlight semakin padat karena mereka akan merilis album baru.

Latihan berlangsung hampir setiap hari.

Sementara itu, Raka juga memiliki kesibukan kuliah dan pekerjaan.

Mereka semakin jarang bertemu.

Suatu malam, Raka mengirim pesan.

**Raka:** Minggu ini kamu sibuk?

**Aira:** Sedikit.

**Raka:** Mau makan bersama kalau ada waktu?

Alya membaca pesan itu cukup lama.

Ia ingin bertemu Raka.

Namun, Miranda baru saja memberitahunya bahwa jadwal latihan akan ditambah.

**Aira:** Maaf, sepertinya belum bisa.

**Raka:** Tidak apa-apa. Jangan terlalu memaksakan diri.

Alya tersenyum kecil.

Raka selalu mengatakan hal seperti itu.

Sementara itu, Keira mulai menyadari perubahan sikap Alya.

"Kamu sedang dekat dengan seseorang?"

Alya langsung menoleh.

"Kenapa tiba-tiba bertanya begitu?"

"Karena kamu selalu tersenyum setiap melihat ponsel."

Alya diam.

Keira mendekat.

"Siapa orangnya?"

"Teman."

"Teman biasa?"

Alya tidak menjawab.

Keira tersenyum jahil.

"Jadi benar!"

Alya menutupi wajahnya dengan bantal.

"Jangan berisik!"

Namun, percakapan mereka ternyata didengar Miranda yang baru masuk.

"Alya."

Alya langsung duduk tegak.

"Ya?"

"Apakah kamu sedang berhubungan dengan seseorang?"

Ruangan menjadi hening.

Alya menunduk.

"Belum..."

Miranda menghela napas.

"Aku tidak melarangmu berteman dengan siapa pun. Tapi kamu harus ingat bahwa sekarang kamu membawa nama Starlight."

"Aku tahu."

"Jangan sampai ada hal yang mengganggu pekerjaanmu."

Alya mengangguk.

Malam itu, Alya kembali mengirim pesan kepada Raka.

**Aira:** Maaf kalau akhir-akhir ini aku jarang membalas.

**Raka:** Tidak perlu minta maaf. Semua orang punya kesibukan.

**Aira:** Kamu tidak kesal?

**Raka:** Tidak. Aku juga tidak ingin menjadi alasan kamu merasa terbebani.

Alya membaca pesan itu berulang kali.

Ia mulai takut kehilangan seseorang yang bahkan belum benar-benar ia miliki.''',
      ),
      NovelChapter(
        title: 'Orang yang Tidak Mengenalku',
        content: '''

Hari Minggu sore.

Raka sedang membantu menjaga toko musik ketika Alya datang.

Kali ini, Alya terlihat sedikit berbeda. Ia tidak langsung menghampiri rak CD seperti biasanya.

"Raka."

Raka menoleh.

"Aira! Kamu datang."

Alya mengangguk.

"Kamu sedang sibuk?"

"Tidak terlalu."

Mereka duduk di dekat meja kasir.

Raka memperhatikan wajah Alya.

"Kamu kelihatan lelah."

"Memangnya?"

"Iya. Ada masalah?"

Alya menggeleng.

"Hanya banyak pekerjaan."

Raka tidak memaksanya bercerita.

Ia kemudian mengambil sebuah minuman dari kulkas kecil.

"Nih."

Alya menerimanya.

"Terima kasih."

Beberapa saat kemudian, mereka mulai membicarakan musik.

Raka mengeluarkan buku catatan yang pernah diperlihatkannya.

"Aku sudah melanjutkan lagu yang kemarin."

Alya membaca tulisan tersebut.

Kali ini liriknya lebih panjang.

"Bagus sekali."

"Menurutmu?"

"Iya. Kamu sudah menemukan bagian akhirnya?"

Raka menggeleng.

"Belum."

Alya berpikir sebentar.

"Mungkin lagu ini belum perlu berakhir."

Raka menatapnya.

"Kenapa?"

"Karena terkadang ada cerita yang masih ingin dilanjutkan."

Raka tersenyum.

"Kamu selalu punya jawaban yang menarik."

Tiba-tiba, ponsel Alya berdering.

Nama Miranda muncul di layar.

Alya langsung berdiri.

"Maaf, aku harus pergi."

"Baiklah."

Alya berjalan menuju pintu.

Namun, sebelum keluar, ia menoleh.

"Raka."

"Ya?"

"Kalau suatu hari kamu mengetahui sesuatu tentangku yang mungkin membuatmu terkejut, apa kamu akan tetap mau berteman denganku?"

Raka terlihat bingung.

"Tentu saja. Memangnya kamu melakukan sesuatu yang aneh?"

Alya tertawa kecil.

"Belum."

"Kalau begitu, tidak masalah."

Alya tersenyum.

Namun, ketika ia keluar dari toko, sebuah mobil hitam sudah menunggunya.

Di dalam mobil, Miranda terlihat serius.

"Alya, kamu tidak bisa terus seperti ini."

Alya terdiam.

Miranda kemudian menunjukkan sebuah foto.

Foto Alya yang sedang keluar dari toko musik bersama Raka.

"Orang ini siapa?"

Alya tidak menjawab.

Untuk pertama kalinya, rahasianya mulai terancam.''',
      ),
      NovelChapter(
        title: 'Lagu yang Belum Selesai',
        content: '''

Beberapa hari berlalu.

Raka sedang duduk di kamarnya sambil memetik gitar.

Di hadapannya terdapat buku catatan yang sudah hampir penuh.

Ia sedang mengerjakan lagu yang beberapa minggu terakhir terus ia pikirkan.

Lagu itu terinspirasi dari seseorang.

Seseorang yang ditemuinya di stasiun.

Seseorang bernama Aira.

Raka mulai menyanyikan melodinya pelan.

Ia kemudian berhenti.

"Kurang sesuatu..."

Dimas yang sedang duduk di kasur langsung menoleh.

"Kurang apa?"

"Entahlah."

"Kalau lagu, ya tinggal diselesaikan."

Raka tertawa.

"Semudah itu?"

"Kalau tidak selesai, ya simpan saja. Besok dilanjutkan."

Dimas mengambil ponsel.

"Ngomong-ngomong, kamu akhir-akhir ini sering sekali pergi."

"Memangnya?"

"Iya. Jangan-jangan kamu sedang dekat dengan seseorang."

Raka terdiam.

Dimas langsung menunjuknya.

"Nah! Benar, kan?"

"Berisik."

"Siapa namanya?"

"Aira."

Dimas tertawa.

"Nama yang bagus."

Raka hanya tersenyum.

Sementara itu, Alya sedang berada di studio latihan.

Ia baru selesai merekam vokal untuk album terbaru Starlight.

Keira mendekatinya.

"Bagaimana dengan temanmu itu?"

Alya meletakkan headphone.

"Masih baik."

"Sudah bilang siapa dirimu?"

Alya menggeleng.

Keira duduk di sebelahnya.

"Alya, kamu tidak bisa menyembunyikan itu selamanya."

"Aku tahu."

"Terus?"

Alya memandang mikrofon di depannya.

"Aku takut semuanya berubah."

Keira terdiam.

Alya melanjutkan.

"Ketika bersama dia, aku tidak perlu menjadi seseorang yang selalu tersenyum di depan kamera. Aku bisa menjadi diriku sendiri."

Keira tersenyum lembut.

"Kalau begitu, mungkin kamu harus memberinya kesempatan untuk mengenal dirimu yang sebenarnya."

Malam itu, Raka mengirimkan rekaman lagu kepada Alya.

**Raka:** Aku akhirnya menyelesaikannya.

Alya memasang earphone dan memutar rekaman tersebut.

Melodinya sederhana, dimainkan dengan gitar akustik.

Liriknya menceritakan seseorang yang bertemu orang asing pada malam ketika ia melewatkan kereta terakhir.

Alya tersenyum.

**Aira:** Aku suka lagunya.

**Raka:** Benarkah?

**Aira:** Iya. Rasanya hangat.

**Raka:** Aku menulisnya karena teringat seseorang.

Alya menatap layar.

**Aira:** Siapa?

**Raka:** Rahasia.

Alya tertawa kecil.

Ia tidak tahu bahwa lagu itu sebenarnya ditulis untuk dirinya.''',
      ),
      NovelChapter(
        title: 'Nama yang Sebenarnya',
        content: '''

Hari yang selama ini ditakuti Alya akhirnya datang.

Starlight mengumumkan acara khusus untuk penggemar. Beberapa orang terpilih mendapatkan kesempatan mengunjungi studio dan bertemu anggota band.

Raka berhasil mendapatkan undangan melalui undian resmi.

Ia sangat senang.

Dimas bahkan ikut mengantarnya.

"Selamat, penggemar nomor satu."

"Jangan mengejek."

"Kalau bertemu Alya, jangan pingsan."

Raka tertawa.

"Memangnya aku anak kecil?"

Di dalam studio, para anggota Starlight sedang bersiap.

Alya mengetahui bahwa Raka termasuk salah satu pengunjung hari itu.

Ia berdiri di depan cermin cukup lama.

Keira mendekatinya.

"Kamu siap?"

Alya mengangguk, meski wajahnya terlihat gugup.

Acara dimulai.

Para penggemar masuk secara bergantian untuk menyapa anggota band.

Raka akhirnya mendapat giliran.

Ia berjalan memasuki ruangan dan melihat seluruh anggota Starlight duduk di depan meja.

"Selamat datang!" sapa Keira.

Raka tersenyum.

"Terima kasih."

Kemudian matanya berhenti pada sosok di tengah.

Alya.

Vokalis yang selama ini ia kagumi.

Raka tersenyum lebar.

"Senang sekali akhirnya bisa bertemu denganmu."

Alya tersenyum, tetapi kali ini ia terlihat gugup.

"Terima kasih sudah datang."

Raka kemudian duduk dan berbincang dengan anggota lainnya.

Ketika acara hampir selesai, Alya meminta izin kepada staf untuk berbicara sebentar dengan Raka di ruang sebelah.

Raka terlihat bingung.

"Ada apa?"

Alya menarik napas panjang.

"Raka, ada sesuatu yang harus aku ceritakan."

"Ya?"

Alya perlahan membuka masker yang selama ini ia kenakan saat bertemu Raka.

Kemudian ia menatapnya.

"Namaku bukan Aira."

Raka terdiam.

"Namaku Alya Renata."

Dunia Raka terasa berhenti sesaat.

Ia menatap perempuan di depannya.

Alya.

Alya dari Starlight.

Perempuan yang selama ini menjadi idol favoritnya.

Perempuan yang fotonya selalu ia simpan di ponsel.

Perempuan yang pernah ia ceritakan kepada Aira.

"Kamu..."

Alya menunduk.

"Maaf karena sudah berbohong."

Raka tidak langsung menjawab.

Ia masih mencoba memahami semuanya.

"Jadi selama ini..."

"Iya. Aku adalah Alya yang selama ini kamu sukai sebagai penyanyi."

Raka duduk perlahan.

Ia kemudian tertawa kecil karena tidak tahu harus bereaksi bagaimana.

"Jadi perempuan yang pernah aku temui di stasiun itu..."

"Adalah aku."

Raka menatap Alya cukup lama.

"Aku tidak tahu harus berkata apa."

Alya menunduk lebih dalam.

"Kalau kamu marah, aku mengerti."

Namun, Raka justru menggeleng.

"Aku tidak marah karena kamu seorang idol."

Alya mengangkat wajahnya.

"Aku hanya sedikit sedih karena kamu merasa harus menyembunyikan hal itu dariku."

Alya terdiam.

Raka melanjutkan.

"Tapi aku ingin tahu satu hal."

"Apa?"

"Selama kita bersama, apakah kamu benar-benar menikmati waktu itu?"

Alya tersenyum tipis.

"Iya. Itu adalah salah satu bagian terbaik dari hariku."

Raka mengangguk.

"Kalau begitu, aku tidak keberatan mengenalmu lagi."

Alya menahan senyum.

Namun, kini mereka sama-sama tahu bahwa hubungan mereka tidak akan sesederhana sebelumnya.''',
      ),
      NovelChapter(
        title: 'Antara Cinta dan Mimpi',
        content: '''

Setelah mengetahui identitas Alya, hubungan mereka berubah.

Bukan karena Raka berhenti menyukai Alya.

Justru karena sekarang ia memahami betapa besar dunia yang harus dijaga perempuan itu.

Mereka tidak bisa lagi bertemu sembarangan.

Setiap pertemuan harus direncanakan.

Setiap pesan harus berhati-hati.

Alya juga mulai mendapat tekanan dari manajemen.

Suatu hari, Miranda memanggilnya ke ruang rapat.

"Alya, ada beberapa foto yang mulai beredar."

Alya menatap layar.

Terlihat foto dirinya bersama Raka di toko musik.

"Siapa laki-laki itu?"

Alya diam sejenak.

"Temanku."

Miranda menghela napas.

"Kamu tahu bagaimana publik bisa bereaksi."

"Aku tahu."

"Karier Starlight sedang berkembang. Jangan sampai masalah pribadi mengganggu semuanya."

Alya menunduk.

Sementara itu, Raka mulai merasa tidak nyaman.

Ia tidak ingin menjadi alasan Alya mendapatkan masalah.

Suatu malam, mereka bertemu di sebuah taman kecil.

Alya datang menggunakan topi dan masker.

Raka sudah menunggu di bangku.

"Maaf menunggu lama."

"Tidak apa-apa."

Alya duduk di sebelahnya.

Mereka terdiam beberapa saat.

Kemudian Raka membuka suara.

"Alya."

"Hm?"

"Menurutmu, kita sebaiknya bagaimana?"

Alya menatapnya.

"Maksudmu?"

"Aku tidak ingin membuat hidupmu semakin sulit."

Alya terdiam.

Raka melanjutkan.

"Aku tahu kamu punya mimpi. Kamu sudah bekerja keras untuk sampai di posisi sekarang."

Alya menggenggam kedua tangannya.

"Aku juga ingin tetap bertemu denganmu."

"Tapi..."

"Aku tahu risikonya."

Raka menatap Alya.

"Kalau begitu, kita harus menemukan cara agar keduanya tetap bisa berjalan."

Alya tersenyum sedih.

Namun, tidak semua hal dapat diselesaikan semudah itu.

Beberapa hari kemudian, Raka menerima pesan dari Alya.

**Alya:** Maaf. Untuk sementara, mungkin kita tidak bisa bertemu dulu.

Raka membaca pesan itu lama sekali.

**Raka:** Tidak apa-apa. Fokuslah pada pekerjaanmu.

**Alya:** Kamu tidak kecewa?

**Raka:** Tentu aku ingin bertemu denganmu. Tapi aku juga ingin melihatmu berhasil meraih mimpimu.

Alya menatap layar ponselnya.

Air matanya hampir jatuh.

Ia kemudian membalas.

**Alya:** Terima kasih, Raka.

Malam itu, mereka tidak saling bertemu.

Namun, Raka tetap mendengarkan lagu Starlight sebelum tidur.

Dan Alya tetap membaca pesan terakhir Raka sebelum naik panggung.''',
      ),
      NovelChapter(
        title: 'Sebelum Lagu Terakhir Berakhir',
        illustration: 'assets/story_illustrations/sebelum_lagu_terakhir_berakhir_bab_10.png',
        content: '''

Tiga bulan berlalu.

Starlight sedang mempersiapkan konser terbesar mereka sejak debut.

Konser tersebut menjadi penutup rangkaian tur nasional sekaligus perayaan album terbaru.

Alya semakin sibuk.

Namun, ada sesuatu yang berbeda dalam dirinya.

Ia mulai menulis lagu lagi.

Bukan lagu tentang popularitas, bukan pula lagu tentang impian menjadi penyanyi terkenal.

Melainkan lagu tentang seseorang yang pernah ia temui pada malam ketika ia kehilangan kereta terakhir.

Judulnya: **Sebelum Lagu Terakhir Berakhir**.

Keira membaca lirik lagu tersebut.

"Ini tentang Raka?"

Alya mengangguk.

Keira tersenyum.

"Bagus sekali."

"Aku belum tahu apakah akan memasukkannya ke konser."

"Kenapa?"

Alya memandang lembaran lirik.

"Karena aku tidak tahu apakah dia akan mendengarnya."

Keira tertawa kecil.

"Kalau dia benar-benar menyukaimu, tentu dia akan mendengarkan."

Hari konser tiba.

Raka mendapatkan tiket dari Dimas yang kebetulan tidak bisa hadir.

Ia datang sendirian.

Lampu arena mulai padam.

Ribuan penonton bersorak ketika Starlight muncul di atas panggung.

Alya berdiri di tengah panggung.

Ia menyapa para penggemar.

"Terima kasih sudah datang malam ini!"

Konser berlangsung meriah.

Mereka menyanyikan lagu-lagu populer, menampilkan koreografi, dan berinteraksi dengan penonton.

Menjelang akhir acara, Alya mengambil mikrofon.

"Ada satu lagu yang ingin kami bawakan malam ini."

Penonton mulai tenang.

"Lagu ini sedikit berbeda dari lagu-lagu kami sebelumnya. Aku menulisnya berdasarkan sebuah pertemuan sederhana."

Alya menarik napas.

"Semoga orang yang menjadi alasan lagu ini ditulis juga sedang mendengarkannya."

Musik mulai dimainkan.

Melodi gitar akustik terdengar lembut.

Alya mulai bernyanyi.

Lagu itu menceritakan dua orang asing yang bertemu di stasiun, dua orang yang sama-sama melewatkan kereta terakhir, dan percakapan sederhana yang ternyata mengubah kehidupan mereka.

Raka terdiam.

Ia mengenali cerita itu.

Bahkan beberapa kalimat di dalam lagu terasa sangat familiar.

Ia tersenyum.

"Alya..."

Di atas panggung, Alya terus bernyanyi.

Untuk pertama kalinya, ia tidak merasa sedang menyanyikan lagu untuk jutaan orang.

Ia merasa sedang menceritakan sesuatu kepada satu orang.

Seseorang yang membuatnya memahami bahwa dirinya bisa dicintai bukan hanya karena suara dan wajahnya.

Tetapi juga karena dirinya sendiri.

Setelah konser selesai, Raka menerima pesan.

**Alya:** Kamu sudah pulang?

**Raka:** Belum. Masih di sekitar arena.

**Alya:** Bisa tunggu sebentar?

**Raka:** Bisa.

Beberapa menit kemudian, Alya muncul di pintu keluar samping.

Ia mengenakan hoodie abu-abu yang sama seperti malam pertama mereka bertemu.

Raka tersenyum ketika melihatnya.

"Sudah lama tidak bertemu."

Alya mengangguk.

"Iya."

Mereka berjalan menuju sebuah taman kecil tidak jauh dari arena.

Malam itu terasa seperti mengulang pertemuan pertama mereka.

Hanya saja, kali ini mereka tidak perlu berpura-pura menjadi orang lain.

"Aku mendengar lagunya," kata Raka.

Alya menoleh.

"Bagaimana?"

Raka tersenyum.

"Bagus sekali."

"Benarkah?"

"Iya. Tapi ada satu hal yang ingin kutanyakan."

"Apa?"

"Apakah lagu itu benar-benar tentang kita?"

Alya menatapnya beberapa saat.

Kemudian ia mengangguk.

"Iya."

Raka tertawa kecil.

"Aku merasa tersanjung."

Alya ikut tertawa.

Beberapa saat kemudian, Alya berhenti berjalan.

"Raka."

"Ya?"

"Aku ingin mengatakan sesuatu."

Raka menunggu.

Alya menarik napas.

"Aku tidak tahu bagaimana masa depanku nanti. Aku masih harus bekerja, tampil, dan mengejar banyak hal. Mungkin akan ada banyak waktu ketika aku tidak bisa bertemu denganmu."

Raka mengangguk.

"Aku mengerti."

"Tapi aku ingin tetap mengenalmu. Bukan hanya sebagai seseorang yang pernah kutemui di stasiun."

Alya menatapnya.

"Aku ingin mengenalmu sebagai Alya. Sebagai diriku sendiri."

Raka tersenyum.

"Kalau begitu, aku juga ingin mengenalmu."

Alya menunduk malu.

Raka kemudian berkata pelan.

"Sejujurnya, dulu aku pikir idol yang kusukai hanya bisa kulihat dari jauh."

Ia berhenti sebentar.

"Tapi sekarang aku sadar, orang yang kusukai ternyata juga punya hari buruk, bisa merasa lelah, dan kadang hanya ingin minum susu stroberi di stasiun."

Alya tertawa.

"Itu bagian yang paling tidak penting!"

"Menurutku penting."

Mereka tertawa bersama.

Kemudian Raka mengeluarkan buku catatannya.

"Aku juga membawa sesuatu."

Alya melihatnya.

"Apa itu?"

"Lagu yang pernah kuceritakan."

Raka membuka halaman terakhir.

Di sana tertulis sebuah judul.

**Sampai Kereta Berikutnya Datang.**

"Aku ingin suatu hari bisa menyelesaikan lagu ini bersamamu."

Alya memandang tulisan tersebut.

Kemudian ia tersenyum lebar.

"Aku mau."

Mereka kembali berjalan menyusuri jalanan malam.

Tidak ada kamera.

Tidak ada sorotan panggung.

Hanya dua orang yang berjalan berdampingan.

Bagi Alya, Raka bukanlah penggemar yang berhasil mendapatkan perhatian idolanya.

Dan bagi Raka, Alya bukan sekadar penyanyi terkenal yang selama ini ia kagumi.

Mereka hanyalah dua orang yang bertemu secara tidak sengaja, lalu perlahan menemukan tempat untuk saling berbagi cerita.

Beberapa minggu kemudian, Starlight merilis album baru.

Lagu *Sebelum Lagu Terakhir Berakhir* menjadi salah satu lagu paling populer dalam album tersebut.

Sementara itu, Raka akhirnya berhasil menyelesaikan lagu ciptaannya.

Suatu sore, mereka bertemu di toko musik tempat Raka bekerja.

Alya duduk di kursi dekat meja kasir sambil memegang sebuah minuman stroberi.

"Raka."

"Hm?"

"Kalau nanti aku terkenal semakin besar, kamu masih mau bertemu denganku?"

Raka tersenyum.

"Selama kamu masih mau datang ke toko ini, tentu saja."

Alya tertawa.

"Jawabanmu selalu sederhana."

"Karena aku memang orang sederhana."

Alya memandangnya beberapa saat.

Kemudian ia berkata pelan.

"Kalau begitu, jangan bosan menungguku."

Raka menggeleng.

"Aku tidak keberatan menunggu. Tapi jangan sampai kamu melewatkan kereta terakhir lagi."

Alya tertawa.

"Baiklah. Aku akan berusaha."

Di luar toko, matahari mulai tenggelam.

Musik dari radio kecil terdengar memenuhi ruangan.

Dan untuk pertama kalinya, Alya merasa tidak perlu terburu-buru mengejar waktu.

Karena sekarang ia tahu, ada seseorang yang ingin berjalan bersamanya, bahkan ketika perjalanan itu tidak selalu mudah.

**Terkadang, lagu terbaik tidak dimulai dari panggung besar atau suara tepuk tangan. Terkadang, lagu terbaik dimulai dari dua orang asing yang bertemu di sebuah stasiun, setelah sama-sama melewatkan kereta terakhir.**

**TAMAT — SEASON 1**''',
      ),
    ],
  ),
  NovelStory(
    title: 'HEROES: Dewa di Mata Manusia',
    assetSlugOverride: 'heroes_dewa_di_mata_manusia',
    coverAssetSlugOverride: 'heroes_dewa_di_mata_manusia',
    author: 'Penulis KisahKu',
    genre: 'Superhero • Action • Political Drama',
    synopsis: 'Tahun 2045, organisasi HEROES mengatur manusia super bernama Apex yang disembah sebagai penyelamat dunia. Di balik citranya, Apex paling populer, Solaris, percaya manusia seharusnya tunduk pada kekuatannya.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Dewa yang Turun dari Langit',
        illustration:
            'assets/story_illustrations/heroes_dewa_di_mata_manusia_bab_01.png',
        content: '''Tahun 2045.

Langit kota New York dipenuhi awan kelabu. Sirene terdengar dari berbagai penjuru kota. Sebuah gedung perkantoran terbakar setelah terjadi ledakan di lantai atas.

Orang-orang berlarian menjauhi bangunan tersebut. Petugas pemadam kebakaran berusaha mengendalikan situasi, sementara beberapa orang masih terjebak di dalam.

Di tengah kekacauan itu, sebuah suara terdengar dari langit.

"Tenanglah. Aku sudah datang."

Cahaya keemasan muncul di antara gedung-gedung tinggi.

Seorang pria berambut pirang dengan pakaian putih keemasan turun perlahan. Jubah merahnya bergerak tertiup angin.

Namanya Adrian Voss.

Namun, dunia mengenalnya dengan nama **Solaris**.

"Solaris!"

"Dia datang!"

"Syukurlah, kita selamat!"

Orang-orang mulai bersorak. Beberapa mengangkat ponsel untuk merekam kedatangannya.

Solaris mengangkat satu tangannya.

Dalam sekejap, cahaya keemasan menyelimuti tubuhnya. Ia terbang menuju gedung yang terbakar, lalu mengangkat bagian bangunan yang runtuh untuk membuka jalan keluar.

Beberapa menit kemudian, seluruh orang yang terjebak berhasil dievakuasi.

Kamera televisi langsung menyorot wajahnya.

"Solaris kembali menyelamatkan ratusan warga! Pahlawan nomor satu dunia sekali lagi membuktikan kekuatannya!"

Solaris tersenyum.

Namun, setelah kamera dimatikan, senyum itu menghilang.

"Berapa banyak kamera yang merekamku?"

Seorang staf HEROES menjawab, "Semua stasiun televisi utama, Tuan."

"Bagus."

Solaris memandang gedung yang terbakar.

"Pastikan rekaman penyelamatan tadi menjadi berita utama."

Staf itu mengangguk.

Di tempat lain, seorang jurnalis muda bernama Noah Bennett sedang menonton siaran tersebut melalui televisi kecil di kantornya.

Ia memperhatikan sesuatu yang aneh.

Menurut laporan resmi, seluruh korban telah dievakuasi dengan selamat. Namun, sebuah video warga yang beredar di internet memperlihatkan bahwa ada bagian gedung yang runtuh sebelum Solaris tiba.

Noah membuka laptopnya dan membandingkan kedua rekaman tersebut.

"Waktunya tidak cocok..."

Ia mulai mencari laporan lama mengenai kejadian serupa.

Semakin banyak ia membaca, semakin banyak kejanggalan yang ditemukan.

Beberapa insiden yang melibatkan superhero ternyata memiliki laporan berbeda antara pihak kepolisian dan HEROES International.

Noah menyandarkan tubuhnya.

"Jangan-jangan selama ini ada sesuatu yang disembunyikan."

Di sebuah apartemen mewah, Solaris berdiri di depan jendela besar. Kota terlihat kecil dari ketinggiannya.

Ia menatap layar televisi yang menampilkan wajahnya.

Berita utama hari itu berbunyi:

**SOLARIS, PAHLAWAN TERHEBAT SEPANJANG SEJARAH.**

Adrian tersenyum tipis.

"Manusia memang membutuhkan seseorang untuk disembah."

Ia mematikan televisi.

"Dan seseorang itu adalah aku."''',
      ),
      NovelChapter(
        title: 'Pahlawan di Depan Kamera',
        content:
            '''Gedung pusat HEROES International berdiri megah di tengah kota.

Bangunan itu lebih menyerupai perusahaan teknologi raksasa daripada markas para pahlawan. Di dalamnya terdapat studio televisi, ruang konferensi, pusat pelatihan, dan kantor para manajer.

Hari itu, sebuah konferensi pers digelar untuk memperkenalkan para superhero peringkat tertinggi.

Solaris duduk di tengah panggung.

Di sebelah kirinya terdapat Vortex, superhero yang dikenal dengan kecepatan dan kekuatan listriknya. Di sebelah kanan duduk Seraphine, pahlawan yang selalu tampil dengan senyum ramah.

"Solaris, apa pesan Anda kepada masyarakat setelah penyelamatan kemarin?" tanya seorang wartawan.

Solaris mendekatkan mikrofon.

"Jangan takut. Selama aku masih berada di sini, dunia akan baik-baik saja."

Para wartawan bertepuk tangan.

Vortex meliriknya.

"Jawaban yang sama seperti biasanya," bisiknya.

Solaris mendengarnya, tetapi tidak bereaksi.

Setelah konferensi selesai, mereka kembali ke ruang khusus para Apex.

Vortex melemparkan botol minuman ke meja.

"Seluruh berita selalu tentangmu."

Solaris membuka sarung tangannya.

"Karena aku memang pantas mendapatkannya."

"Kau pikir aku tidak pantas?"

Solaris menoleh.

"Damian, popularitas bukan sesuatu yang bisa diminta. Itu sesuatu yang harus kau miliki."

Vortex mengepalkan tangannya. Percikan listrik kecil muncul di sekitar jarinya.

Seraphine hanya memperhatikan mereka.

"Jangan bertengkar. Kita semua berada di pihak yang sama."

Solaris tertawa kecil.

"Benarkah?"

Ia berjalan melewati Vortex.

"Kalau begitu, buktikan bahwa kau berguna."

Di lantai bawah, Noah datang ke kantor HEROES untuk meminta wawancara mengenai laporan penyelamatan.

Namun, permintaannya ditolak.

"Maaf, semua informasi sudah disampaikan melalui konferensi pers," kata seorang staf.

"Saya hanya ingin melihat laporan kejadian secara lengkap."

"Dokumen tersebut bersifat internal."

Noah mengeluarkan kartu persnya.

"Saya punya hak untuk meminta klarifikasi."

Staf itu tersenyum kaku.

"Silakan ajukan permohonan resmi."

Noah meninggalkan gedung dengan perasaan tidak nyaman.

Di seberang jalan, seorang pria berjaket gelap memperhatikannya.

Pria itu bernama William Kane.

Ia mengenali logo media yang tertera pada kartu pers Noah.

William mengeluarkan ponsel lamanya dan mengetik sebuah pesan.

**Ada jurnalis yang mulai menggali laporan lama.**

Pesan itu dikirim kepada seseorang dengan nama kontak: Ghost.

Beberapa detik kemudian, balasan muncul.

**Aku akan mencari tahu siapa dia.**

William memasukkan ponselnya ke saku.

"Sepertinya permainan ini mulai menarik."''',
      ),
      NovelChapter(
        title: 'Manusia Tidak Berarti',
        content: '''Sebuah insiden terjadi di pusat kota.

Seorang Apex yang kehilangan kendali atas kekuatannya menyebabkan kerusakan di sebuah kawasan perdagangan.

HEROES International segera mengirim Titan untuk menangani kejadian tersebut.

Titan turun dari kendaraan khusus dan langsung menghadapi Apex yang mengamuk.

"Berhenti membuat masalah!"

Ia menghantam tanah hingga lawannya terjatuh.

Namun, serangan itu juga menyebabkan beberapa kendaraan di sekitar lokasi rusak.

Seorang pria tua berteriak.

"Mobil saya! Itu satu-satunya kendaraan yang saya punya!"

Titan menoleh.

"Kalau tidak mau rusak, jangan berada di sini."

Pria tua itu terdiam.

Seorang petugas HEROES segera mendekati Titan.

"Pak, ada warga yang terluka karena dampak benturan tadi."

Titan menghela napas.

"Selalu saja manusia biasa menjadi masalah."

Kejadian tersebut disiarkan secara langsung.

Namun, rekaman yang ditampilkan televisi hanya memperlihatkan Titan berhasil menghentikan Apex yang mengamuk. Bagian kerusakan di sekitar lokasi tidak ditayangkan.

Noah melihat siaran itu.

Ia kemudian membuka sebuah rekaman dari warga yang dikirimkan kepadanya.

Dalam video tersebut, terlihat Titan mengabaikan beberapa warga yang meminta bantuan.

Noah segera menghubungi sumbernya.

"Apakah kamu bersedia memberikan kesaksian?"

"Jangan sebut nama saya," jawab orang itu. "Saya tidak ingin berurusan dengan HEROES."

Noah mulai memahami bahwa masyarakat takut berbicara.

Sementara itu, di markas HEROES, Solaris sedang berbincang dengan direktur organisasi.

"Bagaimana reaksi publik?" tanyanya.

"Sangat baik. Popularitas Titan sedikit meningkat."

"Bagaimana dengan kerusakan di lokasi?"

"Sudah ditangani bagian hubungan masyarakat."

Solaris mengangguk.

"Bagus. Jangan biarkan hal kecil merusak citra kita."

Direktur tersenyum.

"Anda memang selalu memahami situasi, Adrian."

Solaris menatapnya.

"Tentu saja. Aku memahami manusia lebih baik daripada mereka memahami dirinya sendiri."

Malam harinya, Noah menerima sebuah pesan anonim.

Pesan itu hanya berisi satu kalimat:

**Jika ingin mengetahui kebenaran tentang HEROES, berhentilah mencari di tempat yang terlihat.**

Di bawahnya terdapat sebuah alamat.

Noah membaca pesan itu berkali-kali.

Ia tidak tahu siapa pengirimnya.

Namun, ia memutuskan untuk datang.''',
      ),
      NovelChapter(
        title: 'Anjing yang Mengintai',
        content: '''Bangunan tua itu terletak di kawasan industri yang sudah lama ditinggalkan.

Noah memasuki ruangan gelap dengan langkah hati-hati.

"Permisi?"

Tidak ada jawaban.

Tiba-tiba, suara seseorang terdengar dari belakang.

"Kau terlambat."

Noah berbalik.

Seorang pria berjaket hitam berdiri di dekat pintu. Wajahnya terlihat lelah, dengan bekas luka kecil di dekat alis.

"Siapa Anda?"

"William Kane."

"Apakah Anda yang mengirim pesan?"

William tidak langsung menjawab.

Ia berjalan menuju meja dan meletakkan sebuah map.

"Aku tahu apa yang sedang kau cari."

Noah melihat isi map tersebut.

Di dalamnya terdapat beberapa salinan laporan kejadian, dokumen internal, dan potongan berita lama.

"Ini..."

"Laporan yang tidak pernah ditampilkan kepada masyarakat."

Noah membolak-balik dokumen tersebut.

"Apa maksud semua ini?"

William menarik kursi.

"Dulu aku bekerja untuk HEROES. Tugasku menyelidiki insiden yang melibatkan para Apex."

"Jadi Anda mantan pegawai mereka?"

"Mantan penyelidik."

William duduk.

"Awalnya aku percaya bahwa mereka benar-benar pahlawan. Aku pikir mereka hanya membutuhkan pengawasan agar tidak menyalahgunakan kekuatan."

Ia berhenti sejenak.

"Ternyata aku salah."

Noah menatapnya.

"Apa yang terjadi?"

"Ada laporan yang diubah. Ada korban yang tidak dimasukkan dalam catatan resmi. Ada kejadian yang sengaja ditutup-tutupi karena melibatkan superhero populer."

William mengeluarkan satu foto.

Foto itu memperlihatkan Solaris sedang berdiri di depan gedung yang rusak.

"Orang ini?"

"Solaris."

"Apa hubungannya dengan semua ini?"

William menatap foto tersebut.

"Dia bukan sekadar pahlawan yang sombong. Dia adalah pusat dari masalah yang jauh lebih besar."

Noah mengerutkan kening.

"Kenapa Anda tidak melaporkannya?"

"Aku pernah mencoba."

William tertawa hambar.

"Setelah itu, pekerjaanku hilang. Namaku dicap sebagai orang yang tidak stabil. Semua bukti yang kukumpulkan menghilang."

Noah terdiam.

"Jadi, apa yang Anda inginkan dari saya?"

William mencondongkan tubuh.

"Aku ingin dunia melihat apa yang sebenarnya terjadi."

Ia menggeser sebuah kartu kecil ke arah Noah.

Di kartu itu tertulis:

**BLACK VEIL.**

"Apa itu?"

"Orang-orang yang tidak lagi percaya pada para pahlawan."

William berdiri.

"Kami bukan pahlawan, Noah. Kami hanya manusia yang menolak berlutut."''',
      ),
      NovelChapter(
        title: 'Pemujaan',
        content: '''Popularitas Solaris terus meningkat.

Di seluruh dunia, wajahnya terpampang di layar besar. Produk dengan namanya terjual dalam jumlah besar. Anak-anak mengenakan kostum yang menyerupai pakaian putih keemasannya.

Bahkan, beberapa kelompok masyarakat mulai mengadakan pertemuan untuk memuji Solaris.

Mereka menyebutnya sebagai pelindung umat manusia.

Adrian menikmati semua itu.

Di ruang pribadinya, ia menonton rekaman masyarakat yang meneriakkan namanya.

"Solaris! Solaris! Solaris!"

Ia tersenyum puas.

Seorang staf masuk membawa laporan.

"Tuan Voss, ada kelompok masyarakat yang mengajukan pembangunan patung Anda di pusat kota."

"Setujui."

"Namun, pemerintah kota belum memberikan izin."

Solaris menoleh.

"Kalau begitu, buat mereka memahami pentingnya hal tersebut."

Staf itu mengangguk dan pergi.

Di tempat lain, Noah bertemu dengan William dan dua anggota BLACK VEIL.

Evelyn Cross, yang menggunakan nama Ghost, sedang bekerja di depan beberapa layar komputer.

"Jadi, ini jurnalis yang kau ceritakan?" tanya Evelyn.

"Namaku Noah," jawab Noah.

"Aku tahu."

Evelyn menunjukkan sebuah rangkaian laporan.

"Ini beberapa laporan yang pernah diubah oleh HEROES. Aku menemukan pola yang sama di berbagai kejadian."

Noah memperhatikan layar.

"Semua laporan memiliki format perubahan yang serupa."

"Benar. Ada orang di dalam organisasi yang mengatur informasi sebelum dipublikasikan."

Marcus Reed, anggota lain yang dijuluki Bear, berdiri di dekat pintu.

"Jadi sekarang kita punya satu orang lagi yang harus dijaga?"

William mengangguk.

"Dia akan membantu kita."

Marcus menghela napas.

"Semoga saja dia tidak membuat masalah."

Noah menatap mereka.

"Kalau kalian punya semua bukti ini, kenapa tidak langsung menyebarkannya?"

William menjawab singkat.

"Karena bukti tidak berarti apa-apa jika dunia tidak percaya."

Evelyn menambahkan, "Mereka sudah membangun citra Solaris selama bertahun-tahun. Satu berita tidak akan cukup untuk menghancurkannya."

William mengambil foto Solaris dari meja.

"Karena itu, kita tidak akan menyerang popularitasnya terlebih dahulu."

Noah bertanya, "Lalu apa?"

William menatapnya.

"Kita akan mencari tahu apa yang sebenarnya dia inginkan."''',
      ),
      NovelChapter(
        title: 'Pahlawan yang Dibuang',
        content:
            '''Tidak semua Apex mendapatkan kehidupan mewah seperti Solaris.

Di sebuah fasilitas pelatihan HEROES, seorang superhero peringkat rendah bernama Aegis sedang menjalani evaluasi.

Kekuatannya adalah menciptakan perisai energi dalam waktu terbatas.

Selama bertahun-tahun, ia membantu menyelamatkan warga dalam berbagai kejadian kecil.

Namun, popularitasnya tidak pernah meningkat.

Suatu hari, ia dipanggil oleh manajemen.

"Kami memutuskan untuk mengakhiri kontrak Anda."

Aegis terkejut.

"Apa? Kenapa?"

"Popularitas Anda tidak memenuhi target organisasi."

"Tapi saya masih bisa membantu masyarakat."

"Ini bukan hanya tentang kemampuan. Kami juga harus mempertimbangkan nilai komersial."

Aegis terdiam.

Setelah keluar dari gedung, ia melihat poster besar Solaris.

Di bawah foto tersebut tertulis:

**PAHLAWAN YANG SELALU ADA UNTUK KITA.**

Aegis tertawa kecil.

"Jadi, menjadi pahlawan sekarang harus terkenal?"

Di sisi lain kota, William menerima kabar tentang pemecatan Aegis.

Ia segera meminta Evelyn mencari kontak mantan superhero tersebut.

"Aku ingin bertemu dengannya," kata William.

Evelyn mengangkat alis.

"Untuk apa?"

"Dia mungkin tahu bagaimana sistem HEROES bekerja dari dalam."

Beberapa hari kemudian, William menemui Aegis di sebuah kedai kecil.

"Aku mendengar kau baru saja meninggalkan HEROES."

Aegis menatapnya.

"Kalau kau datang untuk menawarkan pekerjaan, aku tidak tertarik."

William menggeleng.

"Aku datang karena ingin mendengar ceritamu."

Aegis tertawa.

"Cerita tentang apa? Tentang bagaimana organisasi yang katanya melindungi manusia justru membuang orang yang tidak lagi menguntungkan mereka?"

William tidak menjawab.

Aegis kemudian menceritakan berbagai hal yang pernah ia lihat selama bekerja di sana.

Ia mengungkapkan bahwa beberapa keputusan penyelamatan tidak hanya mempertimbangkan keselamatan warga, tetapi juga kepentingan media dan sponsor.

Noah yang ikut hadir mencatat setiap perkataan.

"Apakah kau bersedia memberikan kesaksian?" tanya Noah.

Aegis berpikir sejenak.

"Aku tidak ingin menjadi pahlawan lagi."

William menjawab, "Kami tidak meminta itu."

Aegis menatap mereka.

"Kalian hanya ingin seseorang mengatakan kebenaran?"

William mengangguk.

Aegis akhirnya setuju.

Untuk pertama kalinya, seseorang dari dalam HEROES bersedia berbicara.''',
      ),
      NovelChapter(
        title: 'Kebenaran di Balik HEROES',
        content: '''Evelyn berhasil menemukan sebuah dokumen internal yang menunjukkan adanya sistem pengelolaan citra superhero.

Dokumen itu berisi laporan mengenai popularitas, kerja sama sponsor, dan strategi komunikasi HEROES.

Namun, ada satu bagian yang menarik perhatian mereka.

Sebuah program bernama **PROJECT ASCENSION**.

"Apa ini?" tanya Noah.

Evelyn memperbesar dokumen tersebut.

"Sepertinya program khusus untuk para Apex peringkat tertinggi."

William membaca beberapa halaman.

"Tujuannya?"

"Memperkuat pengaruh HEROES terhadap masyarakat melalui figur superhero."

Noah mengerutkan kening.

"Maksudnya?"

Evelyn menghela napas.

"Mereka ingin masyarakat bergantung pada para Apex. Semakin banyak orang yang percaya bahwa hanya superhero yang mampu menjaga dunia, semakin besar kekuasaan HEROES."

Marcus menyilangkan tangan.

"Jadi, mereka ingin menguasai dunia?"

"Belum tentu secara langsung," jawab William. "Tapi mereka sedang membangun kondisi agar masyarakat tidak bisa hidup tanpa mereka."

Noah memperhatikan nama-nama dalam dokumen.

Solaris tercatat sebagai pusat dari program tersebut.

"Adrian Voss tahu tentang ini?"

William mengangguk pelan.

"Kurasa bukan hanya tahu."

Di markas HEROES, Solaris sedang berbicara dengan direktur.

"Apakah perkembangan program berjalan sesuai rencana?"

Direktur menjawab, "Cukup baik. Kepercayaan masyarakat terhadap Apex terus meningkat."

"Bagaimana dengan mereka yang menentang?"

"Kami sedang memantau beberapa kelompok."

Solaris menatap layar yang menampilkan foto William Kane.

"Siapa dia?"

Direktur tampak terkejut.

"Mantan penyelidik kami. Dia sudah lama tidak menjadi masalah."

Solaris memperhatikan foto itu lebih lama.

"Kalau begitu, kenapa namanya muncul dalam laporan?"

Direktur tidak menjawab.

Solaris tersenyum tipis.

"Temukan dia."

Malam itu, William menerima pesan dari Evelyn.

**Kita ketahuan. Seseorang dari HEROES mulai mencari anggota BLACK VEIL.**

William membaca pesan tersebut.

Ia menatap Noah.

"Sepertinya mereka sudah menyadari bahwa kita masih ada."

Noah bertanya, "Apa yang akan kita lakukan?"

William mengambil mantel hitamnya.

"Kita lanjutkan."''',
      ),
      NovelChapter(
        title: 'Dewa Tidak Menerima Kritik',
        content: '''Sebuah artikel diterbitkan oleh Noah.

Judulnya cukup sederhana:

**APAKAH HEROES SELALU MENGATAKAN KEBENARAN?**

Artikel tersebut berisi kesaksian Aegis, perbedaan laporan kejadian, serta dokumen yang menunjukkan manipulasi informasi.

Dalam beberapa jam, artikel itu menyebar luas.

Sebagian masyarakat mulai mempertanyakan HEROES.

Namun, sebagian lainnya menganggap Noah hanya mencari perhatian.

Televisi nasional kemudian menyiarkan konferensi pers mendadak.

Solaris berdiri di depan puluhan wartawan.

"Aku sudah membaca artikel yang beredar."

Ia tersenyum tenang.

"Aku tidak keberatan dikritik. Namun, menyebarkan informasi yang tidak benar dapat membahayakan kepercayaan masyarakat."

Seorang wartawan mengangkat tangan.

"Apakah Anda membantah adanya manipulasi laporan?"

Solaris menatapnya.

"Organisasi kami bekerja setiap hari untuk melindungi manusia. Apakah kalian pikir kami punya waktu untuk membuat kebohongan?"

Wartawan lain bertanya, "Bagaimana dengan kesaksian mantan anggota HEROES?"

Solaris tersenyum.

"Orang yang kecewa sering kali menciptakan cerita untuk membenarkan dirinya sendiri."

Konferensi pers berakhir.

Di belakang panggung, senyum Solaris langsung menghilang.

"Siapa jurnalis itu?"

Direktur menjawab, "Noah Bennett."

Solaris mengangguk.

"Temukan semua informasi tentangnya."

Sementara itu, Noah mulai menerima banyak pesan ancaman dan tuduhan.

Ia duduk di ruang BLACK VEIL sambil membaca komentar di internet.

"Sebagian besar orang tidak percaya."

Evelyn menjawab, "Kebenaran tidak selalu langsung dipercaya."

William berdiri di dekat jendela.

"Solaris sedang melindungi sesuatu. Kalau dia sampai turun tangan sendiri, berarti kita sudah cukup dekat."

Noah menatap William.

"Apakah dia benar-benar seberbahaya itu?"

William terdiam beberapa saat.

"Adrian Voss bukan orang yang bisa menerima bahwa dirinya salah."

Ia berbalik.

"Orang seperti itu tidak mencari kebenaran. Mereka mencari alasan agar selalu dianggap benar."''',
      ),
      NovelChapter(
        title: 'Perburuan Sang Dewa',
        content: '''HEROES International akhirnya mengambil tindakan.

Mereka mengumumkan bahwa sebuah kelompok rahasia bernama BLACK VEIL sedang menyebarkan informasi palsu dan mengganggu keamanan publik.

Berita tersebut menjadi perbincangan besar.

Foto William, Evelyn, Marcus, dan Noah mulai muncul di berbagai media.

Mereka disebut sebagai kelompok ekstremis yang berbahaya.

Noah menatap layar televisi dengan wajah tegang.

"Mereka membalikkan semuanya."

Evelyn menutup laptopnya.

"Itulah yang mereka lakukan selama ini. Mereka tidak perlu membuktikan kita salah jika mereka bisa membuat orang-orang takut kepada kita."

Marcus berdiri.

"Kita harus pindah."

William mengangguk.

"Siapkan tempat lain."

Sementara itu, Vortex mendatangi Solaris.

"Aku melihat berita tentang BLACK VEIL."

Solaris tidak mengalihkan pandangan dari jendela.

"Dan?"

"Menurutmu mereka benar-benar ancaman?"

Solaris tersenyum.

"Ancaman bukan ditentukan oleh seberapa kuat seseorang."

Ia menoleh.

"Ancaman ditentukan oleh seberapa jauh seseorang bisa memengaruhi pikiran manusia."

Vortex mengerti maksudnya.

"Jadi, kau takut mereka akan membuat masyarakat berhenti percaya kepadamu?"

Solaris mendekat.

"Hati-hati dengan ucapanmu, Damian."

Vortex tidak menjawab.

Di tempat persembunyian baru, William menerima sebuah pesan dari nomor tidak dikenal.

**Kau pikir bisa bersembunyi selamanya?**

William membaca pesan itu tanpa ekspresi.

Kemudian sebuah panggilan masuk.

Ia mengangkatnya.

Suara pria terdengar dari seberang.

"Sudah lama, William."

William langsung mengenali suara itu.

Adrian Voss.

"Aku tahu kau masih hidup," lanjut Solaris.

William terdiam.

Solaris tertawa kecil.

"Kau seharusnya tetap diam setelah aku membiarkanmu pergi."

William menjawab pelan.

"Aku tidak pernah meminta izin darimu untuk hidup."

Suasana hening beberapa detik.

Lalu Solaris berkata:

"Kalau begitu, bersiaplah melihat dunia yang selama ini kau kenal berubah."

Panggilan terputus.

William memasukkan ponsel ke sakunya.

Noah memperhatikannya.

"Siapa tadi?"

William menatap layar televisi yang menampilkan wajah Solaris.

"Orang yang selama ini kita cari."''',
      ),
      NovelChapter(
        title: 'Sang Dewa Tidak Pernah Salah',
        content: '''Dunia mulai terpecah.

Sebagian masyarakat masih memuja Solaris. Sebagian lainnya mulai mempertanyakan HEROES. Namun, kebanyakan orang tidak tahu siapa yang harus dipercaya.

HEROES mengadakan acara besar di pusat kota untuk memperingati sepuluh tahun berdirinya organisasi tersebut.

Ribuan orang hadir.

Layar raksasa menampilkan perjalanan Solaris sejak pertama kali muncul sebagai superhero.

Ia berdiri di atas panggung dengan pakaian putih keemasannya.

"Sepuluh tahun lalu, dunia membutuhkan harapan."

Orang-orang bertepuk tangan.

"Aku datang bukan untuk mendapatkan pujian. Aku datang karena manusia membutuhkan perlindungan."

Sorakan semakin keras.

Di antara kerumunan, Noah berdiri bersama Evelyn dan Marcus.

Mereka berhasil memperoleh salinan dokumen yang lebih lengkap mengenai PROJECT ASCENSION.

Evelyn membuka perangkat kecilnya.

"Dokumen sudah siap."

Noah melihat panggung.

"Kita harus melakukannya sekarang?"

William menjawab melalui alat komunikasi.

"Tunggu sampai dia selesai berbicara."

Di atas panggung, Solaris mengangkat kedua tangannya.

"Selama aku masih hidup, tidak akan ada yang bisa mengambil masa depan manusia!"

Tiba-tiba, layar besar di belakangnya berubah.

Bukan lagi rekaman penyelamatan.

Melainkan dokumen internal HEROES.

Nama PROJECT ASCENSION muncul di seluruh layar.

Orang-orang mulai berbisik.

Solaris menoleh.

Wajahnya berubah.

"Siapa yang melakukan ini?"

Rekaman dokumen mulai ditampilkan, memperlihatkan bagaimana HEROES mengelola citra superhero dan mengarahkan informasi kepada masyarakat.

Suasana acara berubah kacau.

Para wartawan langsung merekam layar.

Solaris menatap ke arah kerumunan.

Kemudian sebuah suara terdengar melalui pengeras suara.

"Selama bertahun-tahun, kalian percaya bahwa para pahlawan selalu mengatakan kebenaran."

William muncul di salah satu layar.

"Namun, siapa yang mengawasi mereka?"

Solaris mengepalkan tangan.

"Matikan layar itu!"

Petugas HEROES berusaha mengambil alih sistem, tetapi dokumen sudah tersebar ke berbagai media.

William melanjutkan.

"Kalian memberikan kekuatan kepada mereka. Kalian memberikan kepercayaan kepada mereka. Tetapi siapa yang memastikan bahwa kekuatan itu tidak digunakan untuk menguasai kalian?"

Kerumunan semakin gaduh.

Solaris terbang meninggalkan panggung dan menghilang dari pandangan kamera.

Di sebuah gedung yang jauh dari lokasi acara, William menatap siaran langsung.

Noah berdiri di sampingnya.

"Kita berhasil?"

William tidak langsung menjawab.

"Belum."

Noah mengerutkan kening.

"Kenapa?"

William menunjuk layar.

Berita terbaru muncul.

**SOLARIS MENYATAKAN DOKUMEN YANG BEREDAR ADALAH HASIL REKAYASA. HEROES AKAN MELAKUKAN PENYELIDIKAN INTERNAL.**

Noah menghela napas.

"Mereka masih bisa menyangkalnya."

William tersenyum tipis.

"Karena itulah kita membutuhkan lebih banyak bukti."

Tiba-tiba, Evelyn menerima sebuah pesan.

Wajahnya berubah serius.

"William..."

"Ada apa?"

Evelyn memperlihatkan layar.

Sebuah foto gedung HEROES muncul. Di bawahnya terdapat pesan singkat.

**Kalian berhasil menarik perhatianku. Sekarang giliranku. — S**

William menatap pesan tersebut.

Di tempat lain, Solaris berdiri di depan jendela apartemennya.

Wajahnya tidak lagi menunjukkan senyum ramah yang biasa dilihat masyarakat.

Ia memandang kota yang dipenuhi layar besar dengan wajahnya sendiri.

"Manusia benar-benar tidak tahu diri."

Solaris mengepalkan tangannya.

"Aku menyelamatkan mereka. Aku memberikan harapan kepada mereka."

Ia menatap bayangannya sendiri di kaca.

"Dan sekarang mereka berani mempertanyakan diriku?"

Di layar televisi, wajah William muncul dalam sebuah laporan berita.

Solaris tersenyum dingin.

"Baiklah, William Kane."

Ia berjalan menjauh dari jendela.

"Kalau manusia tidak lagi ingin memiliki dewa..."

Cahaya keemasan mulai muncul di sekitar tubuhnya.

"...maka aku akan menunjukkan kepada mereka mengapa mereka membutuhkannya."

**Season 1 berakhir.**''',
      ),
    ],
  ),
  NovelStory(
    title: 'Pemuda Biasa dari Lunaris',
    assetSlugOverride: 'pemuda_biasa_dari_lunaris',
    coverAssetSlugOverride: 'pemuda_biasa_dari_lunaris',
    author: 'Penulis KisahKu',
    genre: 'Fantasy • Magic • Martial Arts • Adventure • Action',
    synopsis: 'Aren Valther menyembunyikan bakat sihir dan bela dirinya demi hidup bebas. Setelah diusir keluarganya, ia tinggal di Lunaris sebagai pemuda biasa, tetapi kekuatannya perlahan menarik perhatian dunia.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Anak yang Dianggap Tidak Berguna',
        content: '''Kerajaan Astoria dikenal sebagai salah satu kerajaan dengan perkembangan sihir dan ilmu bela diri terbaik di dunia.

Di kerajaan tersebut, terdapat lima keluarga bangsawan besar yang memiliki pengaruh kuat. Salah satunya adalah keluarga Valther.

Keluarga Valther terkenal karena melahirkan para pendekar dan penyihir hebat selama beberapa generasi. Banyak anggota keluarga mereka menjadi ksatria kerajaan, komandan pasukan, bahkan penyihir istana.

Namun, tidak semua anak yang lahir dari keluarga tersebut memiliki kemampuan luar biasa.

Hari itu, sebuah pengumuman penting diadakan di kediaman utama keluarga Valther. Seluruh anggota keluarga berkumpul di aula besar.

Di tengah ruangan, seorang anak laki-laki berambut hitam berdiri dengan ekspresi tenang.

Namanya Aren Valther.

Usianya baru menginjak lima belas tahun.

Di hadapannya berdiri seorang pria paruh baya dengan rambut pirang dan tatapan tajam. Pria itu adalah Duke Alaric Valther, kepala keluarga sekaligus ayah Aren.

"Letakkan tanganmu di atas kristal pengukur mana," perintah Alaric.

Aren mengangguk. Ia meletakkan telapak tangannya pada kristal berwarna biru.

Beberapa detik berlalu.

Tidak terjadi apa-apa.

Kristal itu hanya mengeluarkan cahaya redup.

Salah satu tetua keluarga menggelengkan kepala.

"Lagi-lagi hasilnya sama."

"Jumlah mana miliknya bahkan tidak cukup untuk menggunakan sihir tingkat dasar."

Bisikan mulai terdengar dari berbagai arah.

Aren hanya diam.

Padahal, ia tahu betul bahwa kristal tersebut tidak menunjukkan kekuatan sebenarnya.

Ia sengaja menekan seluruh energi sihir di dalam tubuhnya.

Jika ia menginginkannya, kristal itu mungkin tidak akan mampu menahan energi yang dimilikinya.

Namun, ia tidak berniat memperlihatkannya.

"Selanjutnya, lakukan pengujian martial art," kata Alaric.

Aren dibawa menuju halaman latihan.

Di sana, seorang instruktur sudah menunggu dengan tongkat latihan.

"Serang saya," perintah instruktur.

Aren mengambil tongkat kayu.

Ia mengayunkannya dengan gerakan yang sangat sederhana.

Instruktur itu dengan mudah menghindar.

"Gerakanmu terlalu lambat!"

Aren kembali menyerang.

Kali ini, instruktur tersebut menahan serangannya dan membuat tongkat kayu Aren terlepas.

"Sudah cukup."

Para tetua kembali berbisik.

"Benar-benar tidak memiliki bakat."

"Bagaimana mungkin anak Duke Valther seperti itu?"

"Dia bahkan lebih buruk daripada anak keluarga biasa."

Aren mengambil tongkatnya dan menundukkan kepala.

"Maaf."

Di antara kerumunan, seorang gadis berambut pirang memperhatikan dirinya.

Namanya Serena Valther.

Kakak kandung Aren.

Serena menghela napas.

"Aren, kenapa kau tidak pernah berusaha lebih keras?"

Aren menoleh.

"Aku sudah berusaha."

"Kalau begitu, hasilnya seharusnya tidak seperti ini."

Aren tidak menjawab.

Ia hanya tersenyum kecil.

Malam harinya, Aren dipanggil ke ruang keluarga.

Ayahnya duduk di kursi besar. Beberapa tetua juga hadir.

"Aren."

"Ya, Ayah?"

Alaric meletakkan sebuah dokumen di atas meja.

"Mulai besok, kau tidak lagi menjadi bagian dari keluarga Valther."

Aren terdiam.

"Apakah maksud Ayah...?"

"Kau akan meninggalkan kediaman ini."

Ruangan menjadi sunyi.

Salah satu tetua menambahkan, "Keluarga Valther tidak bisa mempertahankan seseorang yang tidak memiliki kemampuan."

Alaric melanjutkan.

"Nama Valther dibangun oleh kekuatan dan kehormatan. Kami tidak membutuhkan pewaris yang tidak mampu menggunakan sihir maupun martial art."

Aren memandang ayahnya.

"Jadi, aku diusir?"

"Anggap saja begitu."

Aren menundukkan kepala.

"Baiklah."

Tidak ada tangisan.

Tidak ada kemarahan.

Tidak ada permohonan agar dirinya dipertahankan.

Sikap tenangnya justru membuat Alaric sedikit heran.

"Kau tidak ingin membela diri?"

Aren tersenyum.

"Untuk apa?"

Alaric mengerutkan kening.

Aren melanjutkan.

"Jika Ayah sudah memutuskan, aku tidak punya alasan untuk mengubahnya."

Ia berbalik dan meninggalkan ruangan.

Malam itu, Aren hanya membawa sebuah tas kecil berisi pakaian dan beberapa koin.

Sebelum pergi, ia berhenti di depan gerbang keluarga Valther.

Ia menatap lambang keluarga yang terukir di atasnya.

"Sepertinya akhirnya aku bebas."

Kemudian ia berjalan meninggalkan kediaman tersebut.

Aren tiba di sebuah bukit yang cukup jauh dari kediaman keluarga Valther.

Ia duduk di bawah pohon besar dan membuka tasnya.

"Baiklah."

Ia mengangkat tangan kanannya.

Sebuah lingkaran sihir berwarna biru muncul di telapak tangannya.

"Sudah cukup lama aku berpura-pura."

Aren menggerakkan jarinya.

Seketika, sebuah batu besar di hadapannya terangkat ke udara tanpa suara.

Ia lalu mengepalkan tangan.

Batu tersebut hancur menjadi butiran kecil.

Aren menghela napas.

"Seandainya mereka tahu bahwa aku sudah menguasai sihir tingkat lanjut sejak usia tujuh tahun..."

Kemudian berdiri dan mengambil sebuah pedang kayu dari dalam tas.

Ia mengayunkannya satu kali.

Angin di sekitar bukit berputar.

Daun-daun berjatuhan dari pepohonan.

Gerakannya begitu sederhana, tetapi mengandung pengendalian energi yang sangat sempurna.

Aren memandangi pedang tersebut.

"Aku juga sudah bosan dengan latihan keluarga."

Ia menyimpan kembali pedangnya.

Mulai sekarang, ia tidak ingin menjadi pewaris keluarga besar.

Ia tidak ingin menjadi ksatria kerajaan.

Ia juga tidak ingin dikenal sebagai jenius.

Ia hanya ingin menjalani kehidupan biasa.

Beberapa hari kemudian, Aren tiba di kota Lunaris.

Kota itu tidak sebesar ibu kota kerajaan, tetapi cukup ramai. Banyak pedagang, petualang, penyihir, dan pendekar tinggal di sana.

Aren berhenti di depan sebuah toko kecil.

Papan kayu di atas pintunya bertuliskan:

**TOKO PERLENGKAPAN PETUALANG — MILIK MIRA.**

Aren masuk.

Sebuah lonceng kecil berbunyi.

"Tunggu sebentar!"

Seorang wanita berambut cokelat muncul dari bagian belakang toko.

Wanita itu bernama Mira.

"Selamat datang. Ada yang bisa kubantu?"

Aren tersenyum.

"Saya sedang mencari pekerjaan."

Mira memperhatikannya dari atas sampai bawah.

"Kau masih muda."

"Saya berusia lima belas tahun."

"Apakah kau punya pengalaman?"

"Tidak banyak."

Mira menghela napas.

"Pekerjaan di sini tidak terlalu sulit. Kau hanya perlu merapikan barang, membantu pelanggan, dan mengangkat beberapa kotak."

Aren mengangguk.

"Itu tidak masalah."

Mira tersenyum.

"Baiklah. Kau bisa mulai besok."

Aren sedikit terkejut.

"Semudah itu?"

"Memangnya kau ingin mengikuti ujian masuk?"

Aren tertawa kecil.

"Tidak. Terima kasih."

Untuk pertama kalinya, seseorang menerimanya tanpa memedulikan nama keluarga atau bakatnya.

Dan Aren menyukai perasaan itu.

Ia belum tahu bahwa beberapa hari kemudian, sebuah kejadian di kota Lunaris akan membuat kehidupan barunya berubah.

Sebab, jauh di dalam hutan sebelah utara, sesuatu yang seharusnya tidak pernah muncul mulai bergerak.

Sebuah monster yang bahkan para petualang tingkat tinggi takut untuk menghadapinya.

Dan tanpa sengaja, monster itu sedang menuju Lunaris.

**Bersambung...**''',
      ),
      NovelChapter(
        title: 'Kehidupan Baru di Kota Lunaris',
        content: '''Pagi pertama Aren di kota Lunaris dimulai dengan suara lonceng gereja.

Ia membuka mata di sebuah kamar kecil yang disewanya di penginapan murah. Kamarnya tidak terlalu luas. Hanya ada tempat tidur, meja kayu, lemari kecil, dan jendela yang menghadap jalan utama.

Aren duduk di tepi tempat tidur.

"Jadi, ini kehidupan baruku."

Ia memandang kedua tangannya.

Tidak ada lambang keluarga Valther. Tidak ada pelayan yang menunggunya. Tidak ada jadwal latihan yang melelahkan.

Hanya dirinya sendiri.

Aren tersenyum.

"Rasanya menyenangkan."

Setelah bersiap, ia pergi menuju toko milik Mira.

Ketika tiba, Mira sedang mengangkat sebuah kotak besar.

"Aren! Kebetulan sekali. Bantu aku sebentar!"

"Baik!"

Aren mendekat dan mengangkat kotak itu.

Mira memperhatikannya.

"Wah, ternyata kau cukup kuat."

Aren tersenyum canggung.

"Sedikit latihan."

Padahal, kotak yang sedang ia angkat berisi perlengkapan logam yang biasanya membutuhkan dua orang dewasa untuk memindahkannya.

Mira tidak terlalu memikirkannya.

"Letakkan di gudang belakang."

"Baik."

Setelah menyelesaikan pekerjaan, Aren mulai mempelajari barang-barang yang dijual di toko.

Ada pedang, tongkat sihir, kristal mana, ramuan penyembuh, dan berbagai perlengkapan petualang.

Ia mengambil sebuah kristal kecil.

"Kristal mana kualitas rendah?"

Mira mengangguk.

"Benar. Banyak petualang pemula membelinya."

Aren memperhatikan kristal tersebut.

"Kalau susunan mananya diperbaiki, kristal ini bisa menyimpan energi lebih banyak."

Mira menatapnya.

"Kau tahu tentang itu?"

Aren langsung meletakkan kristal tersebut.

"Ah, aku hanya menebak."

Mira tertawa.

"Kalau memang tahu, suatu hari kau bisa menjadi penyihir hebat."

Aren hanya tersenyum.

Ia tidak ingin menjelaskan bahwa memperbaiki kristal seperti itu merupakan pekerjaan yang sangat mudah baginya.

Menjelang siang, seorang petualang datang ke toko.

Ia mengenakan pakaian kulit dan membawa pedang di pinggangnya.

"Mira! Aku mau membeli ramuan penyembuh."

"Berapa botol?"

"Tiga. Aku akan pergi ke hutan utara besok."

Mira mengambil ramuan dari rak.

"Hati-hati. Akhir-akhir ini banyak laporan monster muncul di sana."

Petualang itu tertawa.

"Tenang saja. Aku bukan pemula."

Aren yang sedang merapikan barang tiba-tiba mengangkat kepala.

"Hutan utara?"

Petualang itu menoleh.

"Kenapa?"

"Apa ada sesuatu yang aneh di sana?"

Petualang tersebut berpikir sebentar.

"Beberapa orang bilang mereka mendengar suara aneh pada malam hari. Tapi mungkin hanya monster biasa."

Aren terdiam.

Ia bisa merasakan sesuatu yang samar dari arah hutan.

Sebuah energi yang tidak biasa.

Namun, ia tidak ingin ikut campur.

Setidaknya untuk sekarang.

Sore hari, Aren selesai bekerja dan berjalan menuju penginapan.

Di sebuah persimpangan, ia melihat beberapa anak sedang bermain.

Salah satu anak menjatuhkan bola kayunya ke tengah jalan.

Sebuah kereta kuda melaju dari kejauhan.

"Bolaku!"

Anak itu berlari mengejarnya.

Aren menghela napas.

"Astaga..."

Dalam satu gerakan, Aren melangkah ke jalan dan mengambil bola tersebut.

Kereta kuda berhenti mendadak.

Kusirnya terkejut.

"Anak muda! Kau tidak apa-apa?"

Aren menyerahkan bola kepada anak kecil itu.

"Jangan bermain di jalan."

Anak itu mengangguk ketakutan.

Kusir memperhatikan Aren.

"Gerakanmu tadi cukup cepat."

Aren tertawa kecil.

"Beruntung saja."

Ia segera pergi sebelum orang tersebut bertanya lebih jauh.

Di atas sebuah bangunan, seseorang memperhatikan kejadian itu.

Seorang gadis berambut perak berdiri sambil membawa buku sihir.

Matanya mengikuti Aren sampai menghilang di antara kerumunan.

"Menarik..."

Gadis itu membuka sebuah buku kecil.

"Dia bukan orang biasa."

Namanya Liora Edevane.

Dan tanpa Aren sadari, pertemuan mereka sudah semakin dekat.''',
      ),
      NovelChapter(
        title: 'Pemuda di Toko Perlengkapan Petualang',
        content:
            '''Sudah satu minggu sejak Aren mulai bekerja di toko milik Mira.

Kehidupannya berjalan cukup tenang.

Setiap pagi ia membuka toko, membersihkan rak, membantu pelanggan, kemudian menghabiskan waktu membaca buku-buku yang tersedia.

Namun, ada satu hal yang mulai membuat Mira penasaran.

Aren selalu mampu menjawab pertanyaan pelanggan mengenai perlengkapan sihir.

"Apakah tongkat ini cocok untuk penyihir elemen api?"

Aren mengambil tongkat tersebut.

"Cocok, tetapi sebaiknya menggunakan kristal api yang lebih stabil."

"Bagaimana kau tahu?"

"Kurasa bentuk tongkatnya memang dirancang untuk itu."

Pelanggan mengangguk puas.

Mira yang mendengar percakapan tersebut hanya menggeleng.

"Anak ini sebenarnya punya banyak pengetahuan."

Pada siang hari, seorang pria besar masuk ke toko.

Namanya Garren, seorang petualang yang cukup terkenal di Lunaris.

"Mira! Aku ingin menjual beberapa barang."

Garren meletakkan sebuah pedang berkarat di atas meja.

"Ini pedang yang kutemukan di reruntuhan."

Mira memeriksanya.

"Pedang ini sudah rusak."

"Memang, tapi aku yakin masih ada nilainya."

Aren yang sedang membersihkan meja melirik pedang tersebut.

Ia memperhatikan bagian gagangnya.

"Pedang itu bukan pedang biasa."

Garren menoleh.

"Apa?"

Aren mendekat.

"Di dalamnya ada pola sihir yang tersembunyi. Mungkin pedang ini dulunya digunakan oleh seorang pendekar sihir."

Mira mengerutkan kening.

"Kau yakin?"

Aren mengangguk.

Garren langsung tertarik.

"Kalau begitu, bisa diperbaiki?"

Aren mengangkat bahu.

"Mungkin."

Garren tertawa.

"Kalau kau bisa memperbaikinya, aku akan memberikan sebagian hasil penjualannya."

Aren memandang Mira.

Mira mengangguk kecil.

Akhirnya Aren membawa pedang tersebut ke ruang belakang.

Ia meletakkannya di atas meja.

Kemudian mengalirkan sedikit mana melalui ujung jarinya.

Sebuah pola biru muncul di permukaan pedang.

Dalam sekejap, pola sihir yang tersembunyi mulai terlihat.

Aren tersenyum.

"Seperti yang kuduga."

Ia memperbaiki susunan mana yang rusak, lalu menghentikan alirannya.

Pedang tersebut kembali berkilau.

Namun, Aren sengaja tidak mengembalikan seluruh kemampuan aslinya.

"Seharusnya cukup."

Ketika Garren melihat hasilnya, ia hampir menjatuhkan rahangnya.

"Ini... kau benar-benar memperbaikinya?"

Aren mengangguk.

Garren memeriksa pedang itu.

"Mana di dalamnya stabil! Bagaimana kau melakukannya?"

Aren menjawab santai.

"Aku membaca beberapa buku."

Mira menatap Aren dengan curiga.

Namun, ia tidak bertanya lebih jauh.

Sementara itu, Garren memberikan beberapa koin emas sebagai imbalan.

Aren menerima uang tersebut.

"Terima kasih."

Setelah Garren pergi, Mira menghampirinya.

"Aren."

"Ya?"

"Sepertinya kau bukan anak biasa."

Aren tersenyum.

"Aku hanya pemuda yang sedang mencari pekerjaan."

Mira tertawa.

"Baiklah. Kalau itu jawabanmu."

Namun, di dalam hati, Mira mulai bertanya-tanya tentang masa lalu pemuda tersebut.''',
      ),
      NovelChapter(
        title: 'Gadis dari Akademi Sihir',
        content: '''Hari itu, Lunaris sedang mengadakan pasar mingguan.

Aren sedang membantu Mira mengatur barang dagangan di depan toko ketika seorang gadis berambut perak datang.

Gadis itu mengenakan pakaian akademi berwarna biru tua.

"Selamat siang."

Mira tersenyum.

"Selamat siang, Liora. Mencari sesuatu?"

"Aku ingin membeli kristal mana tingkat menengah."

Mira mengambil beberapa kristal.

"Untuk latihan akademi?"

Liora mengangguk.

Aren yang sedang mengatur barang memperhatikan kristal tersebut.

"Ada masalah dengan kristal yang sebelumnya?"

Liora menoleh.

"Memangnya kenapa?"

Aren menunjuk salah satu kristal.

"Kristal itu memiliki aliran mana yang tidak stabil. Jika digunakan terlalu lama, hasil sihirnya bisa terganggu."

Liora mengambil kristal tersebut.

Ia mengamati permukaannya.

"Bagaimana kau tahu?"

"Kelihatannya saja."

Liora tersenyum.

"Kalau begitu, bisakah kau menjelaskan bagian mana yang tidak stabil?"

Aren terdiam.

Ia tidak menyangka gadis itu akan bertanya lebih jauh.

"Bagian tengahnya."

Liora memperhatikan kristal itu menggunakan sihir pendeteksi.

Matanya membesar.

"Benar..."

Mira tertawa.

"Sepertinya Aren lebih tahu daripada yang terlihat."

Liora memandang pemuda itu.

"Namamu Aren?"

"Benar."

"Aku Liora Edevane. Murid Akademi Sihir Lunaris."

Aren mengangguk.

"Aku bekerja di sini."

Liora kemudian membeli beberapa kristal dan pergi.

Namun, sebelum meninggalkan toko, ia menoleh sekali lagi.

"Aren, apakah kau pernah belajar sihir?"

Aren menjawab singkat.

"Sedikit."

Liora tersenyum.

"Kalau begitu, mungkin kita akan bertemu lagi."

Setelah gadis itu pergi, Mira memandang Aren.

"Dia salah satu murid terbaik akademi."

"Begitu?"

"Ya. Dia bahkan sering mengikuti kompetisi sihir kerajaan."

Aren mengangguk.

Dalam pikirannya, ia hanya berharap gadis itu tidak terlalu penasaran.

Sayangnya, harapan tersebut tidak akan mudah terwujud.

Di akademi, Liora sedang berbicara dengan gurunya.

"Guru, saya menemukan seseorang yang memiliki pemahaman mana cukup tinggi."

"Siapa?"

"Seorang pemuda yang bekerja di toko perlengkapan petualang."

Gurunya tertawa.

"Jangan mudah menilai seseorang hanya dari satu percakapan."

"Tapi dia bisa mengetahui ketidakstabilan kristal tanpa menggunakan sihir pendeteksi."

Guru tersebut berhenti menulis.

"Benarkah?"

Liora mengangguk.

Guru itu kemudian tersenyum.

"Kalau begitu, aku ingin bertemu dengannya."''',
      ),
      NovelChapter(
        title: 'Petualang Peringkat Rendah',
        content:
            '''Aren mulai merasa bahwa kehidupan di Lunaris cukup menyenangkan.

Namun, ia menyadari bahwa uang yang dimilikinya semakin berkurang.

Bekerja di toko memang menghasilkan uang, tetapi tidak cukup untuk memenuhi semua kebutuhannya.

Karena itu, ia memutuskan untuk mendaftar sebagai petualang.

Guild petualang terletak di pusat kota.

Bangunannya cukup besar dan ramai oleh orang-orang dari berbagai daerah.

Aren masuk dan mendekati meja pendaftaran.

Seorang resepsionis menyambutnya.

"Selamat datang di Guild Petualang Lunaris. Ada yang bisa dibantu?"

"Saya ingin mendaftar."

"Baik. Silakan letakkan tangan Anda di kristal pengukur."

Aren meletakkan tangan di atas kristal.

Ia kembali menekan mana miliknya.

Kristal tersebut hanya menunjukkan jumlah energi yang sangat rendah.

Resepsionis mencatat hasilnya.

"Baik. Anda mendapatkan peringkat F."

Aren mengangguk.

"Terima kasih."

Sebuah kartu petualang diberikan kepadanya.

**Nama: Aren**

**Peringkat: F**

**Kelas: Belum ditentukan**

Aren memandangi kartu itu.

"Sepertinya cocok."

Resepsionis tertawa kecil.

"Jangan khawatir. Semua petualang memulai dari bawah."

Aren mengambil beberapa misi sederhana.

Mengumpulkan tanaman obat, mengantarkan barang, dan membersihkan area sekitar kota.

Ia menerima misi pertama berupa pengumpulan tanaman obat di hutan kecil dekat Lunaris.

Ketika tiba di sana, ia mulai mencari tanaman yang dibutuhkan.

Namun, tidak lama kemudian ia mendengar suara seseorang.

"Tolong!"

Aren menoleh.

Di antara pepohonan, seorang petualang muda sedang dikejar oleh monster serigala bertanduk.

Petualang itu tampak kesulitan.

Aren menghela napas.

"Aku baru saja datang."

Ia berjalan mendekat.

Monster itu melompat ke arah petualang tersebut.

Namun, sebelum mencapai sasarannya, tubuh monster itu berhenti di udara.

Aren mengangkat satu jari.

Sebuah lingkaran sihir kecil muncul.

Monster itu langsung tertahan oleh tekanan mana.

Aren kemudian menggerakkan tangannya.

Monster tersebut terlempar jauh ke semak-semak dan melarikan diri.

Petualang muda itu terkejut.

"Ka-kau siapa?"

Aren tersenyum.

"Hanya petualang yang sedang mengumpulkan tanaman."

Ia mengambil keranjang dan pergi.

Petualang tersebut hanya bisa menatap punggungnya.

"Barusan... apa yang sebenarnya terjadi?"

Di kejauhan, sebuah bayangan memperhatikan Aren.

Seseorang telah melihat kemampuan yang berusaha disembunyikannya.''',
      ),
      NovelChapter(
        title: 'Kekuatan yang Tidak Sengaja Terlihat',
        content: '''Kabar mengenai seorang petualang muda yang berhasil mengusir monster dengan mudah mulai tersebar di Guild Lunaris.

Beberapa orang menganggap cerita tersebut berlebihan.

Namun, petualang yang diselamatkan Aren terus bersikeras bahwa ia melihat sesuatu yang tidak biasa.

"Aku tidak bercanda! Dia bahkan tidak menggunakan tongkat sihir!"

Seorang petualang tertawa.

"Mungkin monster itu memang lemah."

"Dia menghentikannya hanya dengan satu jari!"

Di sudut ruangan, Aren sedang duduk sambil membaca papan misi.

Ia mendengar semua percakapan itu.

"Sepertinya aku harus lebih berhati-hati."

Tiba-tiba seseorang duduk di hadapannya.

Itu Liora.

"Kita bertemu lagi."

Aren menutup bukunya.

"Ah, kau."

Liora tersenyum.

"Kau juga seorang petualang?"

"Baru mendaftar."

"Berapa peringkatmu?"

Aren menunjukkan kartunya.

Liora membaca tulisan di sana.

"Peringkat F?"

"Benar."

Liora tampak sedikit terkejut.

"Kau serius?"

Aren mengangguk.

Liora kemudian memperhatikan dirinya.

"Aku mendengar cerita tentang seorang pemuda yang menghentikan monster tanpa tongkat sihir."

Aren terdiam.

"Sepertinya banyak cerita aneh beredar di kota ini."

Liora tertawa.

"Kurasa aku tahu siapa orang itu."

Aren menghela napas.

Sebelum mereka melanjutkan percakapan, seorang petugas guild datang.

"Permisi. Apakah Anda Aren?"

Aren mengangguk.

"Kami ingin meminta Anda mengikuti pemeriksaan ulang."

"Untuk apa?"

"Kristal pengukur sebelumnya menunjukkan hasil yang cukup aneh."

Aren tersenyum kaku.

"Apakah harus sekarang?"

"Jika Anda bersedia."

Aren berpikir sebentar.

Kemudian ia menjawab.

"Maaf, saya sedang ada urusan."

Ia berdiri dan meninggalkan guild.

Liora memperhatikan kepergiannya.

"Guru benar. Pemuda itu memang menyembunyikan sesuatu."''',
      ),
      NovelChapter(
        title: 'Monster di Hutan Terlarang',
        content: '''Beberapa hari kemudian, Lunaris digemparkan oleh laporan munculnya monster dari hutan utara.

Para petualang mulai berkumpul di Guild.

Seorang petugas mengumumkan bahwa beberapa warga yang sedang mencari kayu belum kembali.

Guild memutuskan untuk mengirim kelompok penyelidik.

Aren sebenarnya tidak ingin terlibat.

Namun, ia mendengar bahwa salah satu warga yang hilang adalah seorang anak kecil.

Ia akhirnya memutuskan untuk ikut.

"Apakah kau yakin ingin ikut?" tanya Mira.

Aren mengangguk.

"Aku hanya akan membantu mencari mereka."

Mira menyerahkan sebuah kantong kecil.

"Bawalah ini. Ramuan penyembuh."

"Terima kasih."

Aren bergabung dengan kelompok petualang.

Liora juga ikut bersama beberapa murid akademi.

Ketika mereka memasuki hutan, suasana terasa berbeda.

Pepohonan sangat rapat.

Udara dipenuhi mana yang tidak stabil.

Salah seorang petualang berhenti.

"Ada sesuatu di sekitar kita."

Tiba-tiba tanah bergetar.

Dari balik pepohonan muncul monster besar dengan tubuh menyerupai serigala dan tanduk hitam.

Para petualang langsung bersiap.

"Monster tingkat B!"

Liora mengangkat tongkatnya.

"Semua orang mundur!"

Ia menciptakan perisai sihir untuk melindungi kelompok.

Namun, monster tersebut memiliki energi yang jauh lebih besar dari perkiraan.

Serangannya membuat beberapa petualang terlempar.

Aren mengamati monster itu.

"Mana di dalam tubuhnya tidak stabil. Sepertinya ia dipengaruhi sesuatu."

Liora menoleh.

"Kau tahu penyebabnya?"

"Belum pasti."

Monster itu kembali menyerang.

Liora mencoba mengeluarkan sihir pengikat, tetapi kekuatannya tidak cukup.

Aren akhirnya melangkah maju.

"Sepertinya aku harus sedikit membantu."

Ia mengangkat tangan.

Lingkaran sihir biru muncul di bawah kaki monster.

Dalam sekejap, monster itu berhenti bergerak.

Seluruh anggota kelompok terdiam.

Liora menatap lingkaran tersebut.

"Itu..."

Aren kemudian mengangkat tangan lainnya.

Sebuah pola sihir kedua muncul.

Monster tersebut langsung tertidur dalam kurungan energi.

Tidak ada ledakan.

Tidak ada suara besar.

Hanya satu gerakan sederhana.

Aren menurunkan tangannya.

"Sudah selesai."

Seorang petualang menatapnya dengan wajah tidak percaya.

"Bagaimana... bagaimana kau bisa menggunakan dua lingkaran sihir sekaligus?"

Aren tersenyum.

"Latihan."

Liora justru semakin curiga.

Ia tahu bahwa sihir seperti itu tidak bisa dilakukan oleh penyihir biasa.

Dan Aren melakukannya dengan sangat mudah.''',
      ),
      NovelChapter(
        title: 'Identitas yang Mulai Terungkap',
        content: '''Setelah kejadian di hutan, nama Aren mulai dikenal di Guild Lunaris.

Beberapa petualang ingin mengetahui siapa dirinya.

Bahkan, ketua guild memanggil Aren untuk melakukan pemeriksaan kemampuan.

Aren tentu saja menolak.

Namun, ia tidak bisa terus menghindar.

Akhirnya ia datang ke ruang pemeriksaan.

Ketua guild, seorang pria tua bernama Orlan, duduk di hadapannya.

"Jadi, kaulah pemuda yang menghentikan monster tingkat B."

Aren mengangguk.

"Kurang lebih."

Orlan tersenyum.

"Bisakah kau memperlihatkan sedikit kemampuanmu?"

Aren menatap kristal pengukur.

"Apakah wajib?"

"Tidak. Tapi aku penasaran."

Aren meletakkan tangan pada kristal.

Ia sengaja mengeluarkan sedikit mana.

Kristal itu menyala terang.

Orlan memperhatikan hasilnya.

"Jumlah manamu cukup besar."

Aren menarik tangannya.

"Terima kasih."

Orlan tertawa.

"Kau tidak perlu merendah."

Sementara itu, Liora sedang berbicara dengan seorang guru akademi.

Ia menunjukkan catatan tentang Aren.

"Guru, saya yakin dia memiliki kemampuan yang jauh lebih tinggi."

Guru tersebut membaca catatan itu.

"Namanya Aren Valther?"

Liora menggeleng.

"Dia hanya memperkenalkan dirinya sebagai Aren."

Guru itu tiba-tiba terdiam.

"Valther..."

Ia mengingat sesuatu.

Beberapa tahun lalu, keluarga Valther mengumumkan bahwa salah satu anak mereka diusir karena dianggap tidak memiliki bakat.

Namun, guru tersebut tidak mengetahui apakah pemuda di Lunaris adalah anak yang sama.

Di tempat lain, Aren sedang berjalan melewati pasar.

Ia melihat sebuah poster pengumuman.

**KELUARGA VALTHER AKAN MENGHADIRI TURNAMEN KERAJAAN TAHUN INI.**

Aren berhenti sebentar.

"Sudah lama juga."

Ia melanjutkan perjalanan tanpa ekspresi.

Namun, takdir ternyata sedang membawanya kembali kepada keluarga yang pernah membuangnya.''',
      ),
      NovelChapter(
        title: 'Nama Valther Kembali Terdengar',
        content: '''Beberapa minggu berlalu.

Aren mulai terbiasa dengan kehidupan barunya.

Ia bekerja di toko Mira, mengambil misi sederhana, dan sesekali bertemu Liora di guild.

Namun, suatu pagi, kota Lunaris kedatangan rombongan bangsawan.

Mereka mengenakan pakaian resmi keluarga Valther.

Kedatangan mereka bertujuan mengunjungi akademi sihir setempat untuk membahas kerja sama kerajaan.

Di antara rombongan itu terdapat Serena Valther.

Kakak Aren.

Serena berjalan melewati jalan utama bersama beberapa pengawal.

Tiba-tiba, ia melihat sebuah toko perlengkapan petualang.

Ia masuk untuk membeli beberapa barang.

"Selamat datang," sapa Mira.

Serena melihat sekeliling.

"Aku membutuhkan beberapa kristal mana."

Mira segera mengambil barang yang diminta.

Aren sedang berada di belakang toko.

Ketika mendengar suara Serena, ia berhenti bergerak.

"Suara itu..."

Ia mengintip dari pintu gudang.

Benar saja.

Serena berdiri di depan meja.

Aren segera menundukkan kepala dan menyembunyikan wajahnya.

Namun, Serena tiba-tiba menoleh.

"Siapa yang berada di sana?"

Aren keluar dengan ekspresi biasa.

"Maaf, ada yang bisa saya bantu?"

Serena memperhatikan wajahnya.

Ada sesuatu yang terasa familiar.

"Siapa namamu?"

"Aren."

Serena terdiam.

"Nama belakang?"

Aren menjawab santai.

"Tidak punya."

Serena memperhatikannya beberapa saat.

Kemudian ia menggeleng.

"Maaf. Aku hanya merasa pernah melihatmu."

Aren tersenyum.

"Mungkin Anda salah orang."

Serena membayar barangnya dan pergi.

Setelah toko sepi, Mira menghampiri Aren.

"Kenapa wajahmu terlihat berbeda?"

Aren menggeleng.

"Tidak apa-apa."

Namun, ia tahu bahwa masa lalunya mulai mendekat.

Malam harinya, Serena kembali ke penginapan rombongan.

Ia duduk di dekat jendela dan mengingat pemuda yang ditemuinya.

"Nama Aren..."

Ia membuka sebuah dokumen lama.

Di sana terdapat catatan tentang adiknya yang diusir dari keluarga.

**Aren Valther — status: dikeluarkan dari keluarga.**

Serena memandangi foto kecil yang terlampir.

Wajahnya berubah.

"Jangan-jangan..."''',
      ),
      NovelChapter(
        title: 'Sang Jenius yang Tidak Dikenali',
        content: '''Hari terakhir turnamen sihir kerajaan akhirnya tiba.

Akademi Lunaris mengadakan demonstrasi kemampuan untuk para bangsawan dan tamu kerajaan.

Aren sebenarnya tidak berniat datang.

Namun, Mira memintanya mengantarkan beberapa perlengkapan ke akademi.

Karena itu, ia terpaksa berada di sana.

Di tengah acara, salah satu penguji mengumumkan demonstrasi pengendalian mana.

Para murid terbaik mulai menunjukkan kemampuan mereka.

Liora maju ke depan.

Ia mengangkat tongkatnya dan menciptakan beberapa lingkaran sihir.

Penonton bertepuk tangan.

"Bagus sekali!"

"Dia memang murid terbaik akademi!"

Aren memperhatikan dari belakang.

"Hebat juga."

Tiba-tiba, sebuah gangguan terjadi.

Kristal besar yang digunakan sebagai pusat demonstrasi mulai retak.

Mana di dalamnya tidak stabil.

Liora menyadarinya.

"Semua orang menjauh!"

Namun, terlambat.

Energi dari kristal mulai menyebar ke seluruh arena.

Para penonton panik.

Beberapa penyihir mencoba menstabilkan kristal, tetapi tidak berhasil.

Aren melihat keadaan itu.

Ia menghela napas.

"Kenapa selalu seperti ini..."

Ia mengangkat tangan tanpa menarik perhatian.

Sebuah lingkaran sihir kecil muncul di bawah kristal.

Kemudian lingkaran kedua terbentuk di bagian atasnya.

Energi yang tidak stabil perlahan kembali tenang.

Kristal berhenti retak.

Semua orang terdiam.

Liora melihat ke arah tempat Aren berdiri.

Ia melihat pemuda itu menurunkan tangannya.

"Jadi benar..."

Aren segera berjalan menjauh.

Namun, seorang pria tua yang duduk di kursi kehormatan memperhatikannya.

Pria itu adalah penyihir kerajaan bernama Archmage Eldric.

Ia berdiri dari kursinya.

"Tunggu."

Aren berhenti.

Eldric mendekat.

"Anak muda, siapa namamu?"

Aren tersenyum.

"Aren."

"Siapa gurumu?"

"Tidak ada."

Eldric terdiam.

"Tidak ada?"

Aren mengangguk.

Eldric memperhatikan pola mana yang masih tersisa di sekitar kristal.

Ia mengenali teknik pengendalian yang sangat langka.

Teknik yang hanya pernah ia lihat pada catatan kuno tentang para penyihir legendaris.

"Mustahil..."

Sementara itu, Serena yang berada di antara penonton juga melihat Aren.

Kali ini ia benar-benar mengenali wajah adiknya.

"Aren..."

Aren menyadari keberadaan Serena.

Tatapan mereka bertemu.

Untuk beberapa detik, keduanya tidak berbicara.

Serena akhirnya melangkah maju.

"Kau benar-benar Aren?"

Aren menghela napas kecil.

"Sudah lama, Kak."

Serena tidak mampu berkata apa-apa.

Ia melihat adiknya yang dulu dianggap tidak berbakat kini berdiri di hadapan seorang Archmage kerajaan.

Eldric menoleh kepada Serena.

"Apakah kau mengenalnya?"

Serena menjawab perlahan.

"Dia... adikku."

Suasana di sekitar mereka berubah.

Aren hanya tersenyum.

"Sepertinya penyamaranku sudah tidak terlalu berhasil."

Eldric menatapnya dengan penuh rasa ingin tahu.

"Anak muda, aku ingin mengajukan satu pertanyaan."

"Silakan."

"Apakah kau bersedia datang ke akademi kerajaan?"

Aren langsung menggeleng.

"Maaf. Saya masih punya pekerjaan di toko."

Eldric terdiam.

Serena juga terkejut.

Seorang penyihir kerajaan baru saja menawarkan kesempatan besar, tetapi Aren menolaknya hanya karena pekerjaan di toko kecil.

Aren kemudian mengambil barang-barang yang harus diantarkan.

"Kalau begitu, saya permisi."

Ia berjalan meninggalkan arena.

Liora memperhatikan punggungnya sambil tersenyum.

"Pemuda itu benar-benar aneh."

Di sisi lain, Serena masih berdiri terpaku.

Ia mulai menyadari bahwa keluarganya mungkin telah membuat kesalahan yang sangat besar.

Malam harinya, Aren kembali ke toko Mira.

Mira sedang menutup pintu.

"Kau terlambat."

"Maaf."

Mira menatapnya.

"Bagaimana acara akademi tadi?"

Aren menjawab santai.

"Sedikit merepotkan."

Mira tertawa.

"Setidaknya tidak ada masalah besar."

Aren membantu menutup toko.

Kemudian ia berjalan menuju kamarnya.

Di kejauhan, sebuah surat kerajaan sedang disiapkan.

Surat itu ditujukan kepada keluarga Valther.

Isinya hanya satu kalimat penting:

**Kami menemukan seorang pemuda dengan bakat sihir yang luar biasa di kota Lunaris. Namanya adalah Aren.**

Di kediaman keluarga Valther, Duke Alaric membaca surat tersebut.

Wajahnya berubah serius.

"Mustahil..."

Ia menatap dokumen itu lama sekali.

"Anak itu?"

Sementara itu, Aren sudah tertidur di kamarnya.

Ia tidak tahu bahwa keluarga yang pernah mengusirnya mulai mencari tahu tentang dirinya.

Dan kehidupan sederhana yang selama ini ia inginkan mungkin tidak akan bertahan lama.

**TAMAT — SEASON **''',
      ),
    ],
  ),
  NovelStory(
    title: 'THE LAST VERDICT: Penghakiman Terakhir',
    assetSlugOverride: 'the_last_verdict_penghakiman_terakhir',
    coverAssetSlugOverride: 'the_last_verdict_penghakiman_terakhir',
    author: 'Penulis KisahKu',
    genre: 'Psychological Thriller • Crime • Mystery • Drama',
    synopsis: 'Adrian Blackwood, analis forensik kepolisian Vermillion, diam-diam adalah pembunuh misterius yang dijuluki The Judge. Ia memburu penjahat yang lolos dari hukum, tetapi sebuah petunjuk baru mengarah kepada rahasianya sendiri.',
    isVip: false,
    chapters: [
      NovelChapter(
        title: 'Analis yang Tidak Pernah Salah',
        content: '''**Vermillion City, pukul 07.30 pagi.**

Hujan turun sejak dini hari.

Kota Vermillion selalu terlihat sibuk, bahkan ketika langit sedang gelap. Kendaraan memenuhi jalan raya, suara kereta terdengar dari kejauhan, dan gedung-gedung pencakar langit berdiri seperti dinding raksasa yang mengelilingi kota.

Namun, di balik kehidupan modern tersebut, terdapat sisi lain yang tidak pernah ditampilkan dalam iklan pariwisata.

Pembunuhan.

Korupsi.

Orang-orang hilang.

Dan kasus-kasus yang tidak pernah mendapatkan jawaban.

Di sebuah gedung kepolisian, seorang pria sedang berjalan menyusuri lorong.

Namanya Adrian Blackwood.

Ia mengenakan kemeja putih dengan lengan yang sedikit digulung. Rambut hitamnya tersisir rapi, sementara wajahnya terlihat tenang seperti biasanya.

"Selamat pagi, Adrian."

Seorang petugas menyapanya.

"Pagi."

"Kau datang lebih awal lagi."

Adrian melihat jam tangannya.

"Masih ada beberapa laporan yang harus kuselesaikan."

Petugas itu tertawa.

"Kau benar-benar tidak pernah berhenti bekerja."

Adrian hanya tersenyum kecil.

Ia kemudian memasuki laboratorium forensik.

Di dalam ruangan, seorang wanita sedang duduk di depan komputer sambil membaca laporan.

"Selamat pagi, Maya."

Maya Sterling mengangkat kepala.

"Oh, akhirnya kau datang."

"Ada apa?"

"Kasus baru. Detektif Cole meminta kita memeriksa hasil pemeriksaan dari tempat kejadian."

Adrian meletakkan tasnya.

"Kasus apa?"

"Seorang pria ditemukan meninggal di apartemennya. Polisi menduga ini bukan kejadian pertama yang melibatkan orang tersebut."

Adrian membuka laporan.

Nama korban: **Victor Harlan**.

Usia: 46 tahun.

Pekerjaan: Pengusaha.

Catatan: Pernah diperiksa dalam kasus hilangnya beberapa orang, tetapi tidak pernah didakwa.

Adrian membaca dokumen itu dengan tenang.

Kemudian ia berhenti pada satu halaman.

"Ada yang aneh," katanya.

Maya menoleh.

"Apa?"

"Orang ini pernah menjadi saksi dalam kasus pembunuhan tiga tahun lalu."

"Benar. Tapi kasusnya dihentikan."

Adrian menatap foto korban.

"Menarik."

Maya memperhatikan ekspresinya.

"Kau mengenalnya?"

"Tidak."

Adrian menutup dokumen.

"Aku hanya pernah membaca beritanya."

**Pukul 10.15 — Ruang Investigasi**

Detektif Ethan Cole berdiri di depan papan besar yang dipenuhi foto dan dokumen.

Ia sedang berbicara dengan dua orang penyidik.

"Korban tidak memiliki banyak musuh yang diketahui. Namun, riwayatnya cukup rumit."

Seorang penyidik bertanya, "Apakah ini pembunuhan biasa?"

Ethan menggeleng.

"Kita belum bisa menyimpulkan apa pun."

Pintu terbuka.

Adrian masuk bersama Maya.

"Selamat pagi, Detektif."

Ethan menoleh.

"Ah, Adrian. Aku membutuhkan pendapatmu."

Adrian menerima berkas yang diberikan kepadanya.

Ia membaca hasil pemeriksaan awal.

"Apakah ada bukti tambahan?"

"Masih menunggu pemeriksaan laboratorium."

Adrian mengangguk.

"Baik. Aku akan memeriksanya."

Ethan memperhatikan Adrian beberapa detik.

"Kau terlihat santai."

Adrian tersenyum.

"Apakah aku harus terlihat tegang?"

Ethan tertawa kecil.

"Kurasa tidak."

Maya menyela.

"Kalau kalian sudah selesai bercanda, kita punya pekerjaan."

Mereka mulai membahas hasil pemeriksaan.

Bagi Adrian, kasus ini terasa berbeda.

Nama Victor Harlan bukan nama asing baginya.

Tiga tahun lalu, Victor pernah menjadi salah satu orang yang diperiksa dalam kasus kematian seorang saksi penting.

Namun, perkara itu mendadak dihentikan.

Bukti menghilang.

Kesaksian berubah.

Dan seseorang yang seharusnya bertanggung jawab kembali menjalani hidup seperti biasa.

Adrian menatap foto tersebut.

Wajahnya tetap tenang.

Namun, pikirannya kembali pada sebuah kalimat yang pernah ia tulis di buku kecil miliknya.

**"Tidak semua orang yang terlihat bersih benar-benar tidak bersalah."**

**Pukul 19.40 — Apartemen Adrian**

Adrian tinggal sendirian di sebuah apartemen sederhana.

Tidak ada barang mewah. Tidak ada dekorasi berlebihan. Hanya beberapa buku, meja kerja, komputer, dan sebuah rak kecil berisi dokumen.

Ia meletakkan kunci di atas meja.

Kemudian membuka lemari.

Di bagian paling bawah terdapat sebuah kotak hitam.

Adrian duduk di depan kotak itu selama beberapa saat.

Ia membukanya.

Di dalamnya terdapat beberapa lembar koran lama.

Salah satunya memiliki judul besar:

**TERSANGKA PEMBUNUHAN DIBEBASKAN KARENA KURANGNYA BUKTI.**

Adrian membaca artikel tersebut.

Nama yang tercantum di dalamnya adalah Victor Harlan.

Ia menatap foto pria itu cukup lama.

"Sudah lama sekali."

Adrian mengambil sebuah buku kecil.

Pada halaman pertama tertulis:

**THE CODE.**

Ia membuka halaman berikutnya.

Di sana terdapat beberapa nama.

Nama-nama orang yang pernah lolos dari proses hukum meskipun diduga terlibat dalam kejahatan berat.

Victor Harlan adalah salah satunya.

Adrian menutup buku tersebut.

Ia kemudian memandang pantulan wajahnya di jendela.

"Besok akan menjadi hari yang menarik."

**Pukul 23.15 — Kantor Kepolisian Vermillion**

Ethan masih berada di ruang investigasi.

Ia memeriksa kembali dokumen kasus Victor.

Ada sesuatu yang mengganggunya.

Bukan mengenai kondisi korban.

Bukan pula mengenai bukti yang ditemukan.

Melainkan sebuah laporan lama yang baru saja ia terima.

Laporan tersebut menunjukkan bahwa Victor pernah berhubungan dengan beberapa orang yang juga terlibat dalam kasus kematian misterius.

Ethan menyandarkan tubuhnya.

"Kenapa semua orang ini saling berhubungan?"

Ia membuka komputer dan mencari nama-nama lain.

Salah satunya adalah nama yang pernah muncul dalam sebuah laporan investigasi lama.

**THE JUDGE.**

Nama itu pertama kali muncul beberapa bulan lalu.

Seorang pelaku kejahatan berat ditemukan meninggal dalam keadaan yang membuat polisi kesulitan memahami hubungan antara kasus tersebut dan korban-korban sebelumnya.

Tidak ada motif yang jelas.

Namun, semua korban memiliki satu kesamaan.

Mereka pernah lolos dari kasus kejahatan serius.

Ethan menatap layar.

"Apakah ini orang yang sama?"

Ia mengambil ponsel dan menghubungi seseorang.

"Besok pagi, kumpulkan semua laporan mengenai The Judge. Aku ingin melihat seluruh kasusnya."

Setelah panggilan berakhir, Ethan mematikan komputer.

Ia tidak menyadari bahwa di gedung yang sama, seorang analis forensik sedang membaca laporan yang sama.

**Pukul 00.02 — Apartemen Adrian**

Adrian berdiri di dekat jendela.

Ponselnya menyala.

Sebuah pemberitahuan berita muncul.

**POLISI MENYELIDIKI KEMATIAN PENGUSAHA VICTOR HARLAN.**

Adrian membaca berita itu.

Kemudian ia meletakkan ponselnya.

Ia tidak terlihat bahagia.

Tidak pula terlihat menyesal.

Hanya ada ekspresi kosong di wajahnya.

"Pada akhirnya..."

Ia menatap kota yang dipenuhi cahaya gedung.

"...semua orang akan mendapatkan giliran untuk diadili."

Di meja belakangnya, buku kecil bertuliskan THE CODE masih terbuka.

Pada halaman terakhir terdapat sebuah kalimat yang ditulis dengan tinta hitam:

**"Jika aku mulai menikmati apa yang kulakukan, berarti aku sudah menjadi orang yang sama dengan mereka."**

Adrian mematikan lampu.

Dan malam kembali sunyi.

**Bersambung...**

## **Arah cerita selanjutnya**
Agar ceritanya tidak sekadar tentang pembunuh yang membunuh pembunuh, konflik akan berkembang dalam tiga sisi:

- **Adrian vs Ethan:** seorang analis forensik yang menyembunyikan identitasnya berhadapan dengan detektif yang semakin dekat dengan kebenaran.
- **Adrian vs dirinya sendiri:** ia mulai mempertanyakan apakah kode etik yang dibuatnya masih bisa membedakan keadilan dan balas dendam.
- **The Judge vs masyarakat:** publik mulai terpecah. Sebagian menganggap The Judge sebagai monster, sebagian lain diam-diam mendukungnya.
**Twist utama Season 1:** tidak semua target The Judge benar-benar bersalah. Seseorang mulai memanfaatkan reputasi The Judge untuk menghilangkan orang-orang yang tidak mereka sukai. Ini akan menjadi ujian terbesar bagi prinsip Adrian.

bikin sampai 10 chapter

# **THE LAST VERDICT: PENGHAKIMAN TERAKHIR**
*Genre: Psychological Thriller, Crime, Mystery, Drama*

Berikut lanjutan cerita dari **Chapter 2 sampai Chapter 10**, melanjutkan kisah Adrian Blackwood, seorang analis forensik yang diam-diam dikenal sebagai The Judge.''',
      ),
      NovelChapter(
        title: 'PEMBUNUH DI BALIK LENCANA',
        content: '''Pagi itu, suasana kantor kepolisian Vermillion City terasa lebih sibuk daripada biasanya.

Di ruang rapat, Detective Ethan Cole berdiri di depan layar besar. Foto Victor Harlan terpampang bersama beberapa dokumen kasus lama.

"Ini bukan pembunuhan biasa," ujar Ethan.

Beberapa petugas memperhatikan layar.

"Victor Harlan pernah diperiksa dalam kasus hilangnya tiga orang. Namun, kasus itu dihentikan karena kurangnya bukti."

"Jadi menurutmu pembunuhnya sedang membalas dendam?" tanya seorang petugas.

Ethan menggeleng.

"Aku belum tahu. Tapi ada sesuatu yang menghubungkan Victor dengan kasus-kasus sebelumnya."

Di sudut ruangan, Adrian duduk sambil membaca laporan.

Wajahnya tetap tenang.

"Adrian, bagaimana pendapatmu?" tanya Ethan.

Adrian mengangkat kepala.

"Belum cukup informasi untuk menyimpulkan apa pun."

"Menurutmu, pembunuhnya mengenal korban?"

"Mungkin. Atau dia mengenal masa lalu korban."

Ethan memperhatikan Adrian beberapa detik.

"Kau selalu punya jawaban yang menarik."

Adrian tersenyum tipis.

"Hanya mencoba membaca laporan dengan benar."

Setelah rapat selesai, Maya menghampirinya.

"Kau terlihat kurang tidur."

"Sedikit pekerjaan yang harus diselesaikan."

"Jangan terlalu memaksakan diri."

Adrian mengangguk.

Namun, ketika Maya pergi, senyumnya menghilang.

Di dalam pikirannya, nama Victor Harlan kembali muncul.

Satu nama yang sudah lama ia anggap selesai.

Malamnya, Adrian membuka sebuah kotak hitam di rumahnya. Di dalamnya terdapat potongan berita dan catatan tentang orang-orang yang pernah lolos dari proses hukum.

Ia membuka halaman baru dalam buku catatannya.

**THE CODE.**

Di bawahnya, terdapat satu kalimat:

*Tidak semua orang yang bersalah mendapatkan hukuman. Namun, bukan berarti aku berhak menentukan semuanya.*

Adrian menutup buku itu.

Untuk pertama kalinya, ia mulai bertanya-tanya apakah dirinya masih mampu membedakan keadilan dan dendam.''',
      ),
      NovelChapter(
        title: 'THE JUDGE',
        content: '''Berita tentang Victor Harlan menyebar ke seluruh kota.

Media mulai memberikan julukan kepada sosok misterius yang diduga berada di balik kematiannya.

**THE JUDGE.**

Julukan itu muncul setelah sebuah pesan singkat ditemukan dalam dokumen yang berkaitan dengan kasus tersebut.

"Siapa pun yang melakukan ini ingin masyarakat tahu bahwa dia sedang memberikan penghakiman," ujar Clara Voss dalam siaran berita.

Clara adalah jurnalis investigasi yang sudah bertahun-tahun mengikuti kasus-kasus besar di Vermillion City.

Menurutnya, kematian Victor bukan kejadian yang berdiri sendiri.

Ada pola yang belum dipahami siapa pun.

Di kantor kepolisian, Ethan menonton rekaman wawancara Clara.

"Dia tahu sesuatu," gumamnya.

Adrian yang sedang memeriksa dokumen menoleh.

"Jurnalis itu?"

"Clara Voss. Dia sudah menyelidiki kasus ini bahkan sebelum kita."

"Mungkin dia hanya mencari berita besar."

Ethan mematikan layar.

"Atau mungkin dia menemukan sesuatu yang kita lewatkan."

Sementara itu, Clara sedang berada di sebuah kafe kecil. Di hadapannya terdapat tumpukan dokumen dari beberapa kasus lama.

Ia menemukan satu kesamaan.

Semua orang yang menjadi korban The Judge pernah terlibat dalam kasus serius yang tidak pernah mendapatkan penyelesaian memuaskan.

Clara menulis satu kalimat di buku catatannya:

*The Judge tidak memilih korbannya secara acak.*

Di tempat lain, Adrian berdiri di depan jendela apartemennya.

Ia melihat berita yang menampilkan julukan tersebut.

THE JUDGE.

Nama yang diberikan orang lain kepadanya.

Adrian tidak merasa bangga.

Ia justru merasa takut.

Sebab semakin banyak orang membicarakan The Judge, semakin besar kemungkinan seseorang akan mencari tahu siapa dirinya.''',
      ),
      NovelChapter(
        title: 'ORANG-ORANG YANG LOLOS DARI HUKUM',
        content: '''Ethan mulai memeriksa kembali kasus-kasus lama yang berkaitan dengan Victor Harlan.

Ia menemukan nama lain: **Richard Moore**, mantan pemilik perusahaan keamanan yang pernah terlibat dalam skandal penyalahgunaan kekuasaan.

Richard tidak pernah mendapatkan hukuman yang setimpal.

Namun, ia juga menemukan sesuatu yang lebih menarik.

Ada beberapa orang yang pernah diperiksa dalam kasus-kasus tersebut, tetapi kemudian dinyatakan tidak bersalah.

"Kenapa nama-nama ini dimasukkan ke dalam daftar yang sama?" gumam Ethan.

Ia mulai menyadari bahwa daftar yang beredar di internet mungkin tidak sepenuhnya akurat.

Sementara itu, Adrian sedang berbicara dengan Maya di laboratorium.

"Kau tahu tentang Richard Moore?" tanya Maya.

Adrian menoleh.

"Orang yang pernah menjadi berita beberapa tahun lalu?"

"Iya. Aku membaca artikelnya semalam. Ada beberapa orang yang menganggap dia bersalah, padahal kasusnya tidak pernah benar-benar terbukti."

Adrian terdiam.

"Orang sering membuat kesimpulan berdasarkan apa yang ingin mereka percayai."

Maya mengangguk.

"Itulah yang menakutkan. Kalau seseorang bisa menentukan siapa yang bersalah hanya berdasarkan pendapatnya sendiri, apa bedanya dia dengan penjahat?"

Pertanyaan itu membuat Adrian tidak langsung menjawab.

Malamnya, ia membuka kembali buku The Code.

Di halaman pertama tertulis:

1. Jangan menyakiti orang yang tidak bersalah.
2. Jangan menganggap dirimu pahlawan.
3. Jangan menjadikan dendam sebagai alasan.
4. Jika mulai menikmati penghakiman, berhentilah.
Adrian membaca setiap kalimat dengan perlahan.

Ia mulai menyadari bahwa aturan tersebut semakin sulit dipertahankan.''',
      ),
      NovelChapter(
        title: 'DETEKTIF YANG TERLALU CERDAS',
        content: '''Ethan bukanlah seorang detektif yang mudah menyerah.

Selama bertahun-tahun bekerja di kepolisian, ia sudah melihat banyak kasus yang terlihat sederhana tetapi ternyata menyimpan rahasia besar.

Kasus The Judge membuatnya semakin penasaran.

Ia mengumpulkan seluruh informasi yang tersedia dan menyadari bahwa pelaku kemungkinan memiliki pengetahuan tentang sistem kepolisian.

Hal tersebut membuatnya memeriksa orang-orang yang bekerja di lingkungan kepolisian.

Termasuk departemen forensik.

"Menurutmu pelakunya orang dalam?" tanya Maya.

Ethan berdiri di dekat meja kerjanya.

"Aku tidak ingin menuduh siapa pun. Tapi kemungkinan itu tidak bisa diabaikan."

Adrian yang sedang membaca laporan tetap diam.

Ethan kemudian mendekatinya.

"Adrian, boleh aku bertanya?"

"Tentu."

"Menurutmu, apakah seseorang yang bekerja di kepolisian bisa menjadi penjahat?"

Adrian meletakkan dokumennya.

"Tentu saja. Pekerjaan tidak menentukan karakter seseorang."

"Jawaban yang bagus."

Ethan menatapnya.

"Tapi bagaimana kalau orang itu sangat memahami cara kerja kepolisian?"

Adrian membalas tatapannya.

"Kalau begitu, dia justru seharusnya tahu betapa buruknya akibat dari tindakannya."

Ethan tersenyum tipis.

"Aku setuju."

Percakapan berakhir tanpa kecurigaan yang terlihat.

Namun, setelah meninggalkan ruangan, Ethan mencatat nama Adrian dalam daftar orang yang ingin ia ajak bicara lebih lanjut.

Bukan karena ia sudah memiliki bukti.

Melainkan karena ada sesuatu dari Adrian yang terasa sulit dijelaskan.''',
      ),
      NovelChapter(
        title: 'KORBAN YANG SALAH',
        content: '''Berita mengejutkan muncul pada suatu pagi.

Seorang pengusaha bernama Daniel Reeves ditemukan meninggal dunia.

Namanya langsung menjadi pembicaraan karena beberapa akun anonim mengklaim bahwa Daniel adalah target The Judge berikutnya.

Masalahnya, Daniel bukanlah orang yang memiliki catatan kriminal.

Ia pernah dituduh melakukan penipuan, tetapi penyelidikan sebelumnya tidak menemukan bukti yang cukup untuk menyatakan dirinya bersalah.

Clara segera menghubungi Ethan.

"Detective, aku rasa ada seseorang yang menggunakan nama The Judge."

"Apa maksudmu?"

"Aku menemukan unggahan anonim yang menyebut Daniel sebagai target berikutnya. Unggahan itu muncul sebelum kematiannya."

Ethan terdiam.

"Menurutmu seseorang sedang meniru pelaku?"

"Lebih buruk dari itu. Seseorang mungkin sengaja mengarahkan perhatian publik kepada orang yang tidak bersalah."

Di laboratorium, Adrian membaca berita yang sama.

Ia merasa ada sesuatu yang berbeda.

Daniel bukan bagian dari daftar yang pernah ia pelajari.

Adrian membuka buku The Code.

Kalimat pertama terlihat jelas.

*Jangan menyakiti orang yang tidak bersalah.*

Tangannya mengepal.

Untuk pertama kalinya, ia merasa nama The Judge sudah tidak sepenuhnya berada dalam kendalinya.

Seseorang sedang menggunakan reputasinya untuk tujuan lain.

Malam itu, Adrian duduk sendirian di ruang tamu.

Ia memandang foto Daniel yang terpampang di layar televisi.

"Aku tidak melakukan ini," gumamnya.

Namun, masyarakat tidak tahu siapa yang sebenarnya bertanggung jawab.

Bagi mereka, The Judge adalah satu-satunya nama yang mereka kenal.''',
      ),
      NovelChapter(
        title: 'RAHASIA DI RUANG FORENSIK',
        content: '''Setelah kematian Daniel Reeves, Ethan semakin serius menyelidiki kemungkinan adanya peniru.

Ia meminta akses terhadap sejumlah laporan lama.

Salah satunya adalah laporan yang berkaitan dengan Victor Harlan.

Ketika memeriksa dokumen tersebut, Ethan menemukan beberapa catatan yang tidak sesuai dengan kesimpulan awal penyelidikan.

Ia kemudian menemui Adrian.

"Aku ingin meminta bantuanmu."

"Tentang kasus Daniel?"

"Bukan hanya Daniel. Aku sedang membandingkan beberapa kasus yang berkaitan dengan The Judge."

Adrian menerima dokumen tersebut.

"Apa yang kau cari?"

"Sesuatu yang bisa menghubungkan semua kejadian ini."

Adrian membaca dokumen itu dengan saksama.

Ia tahu Ethan semakin dekat dengan rahasia yang selama ini ia sembunyikan.

Sementara itu, Maya menemukan sesuatu yang tidak sengaja menarik perhatiannya.

Ia melihat bahwa Adrian belakangan sering menerima pertanyaan dari Ethan mengenai kasus-kasus lama.

"Kalian sedang menyelidiki sesuatu?" tanyanya.

"Kasus The Judge."

Maya menghela napas.

"Kasus itu membuat semua orang di kantor jadi tegang."

Adrian tersenyum kecil.

"Memang seharusnya begitu."

Namun, Maya tidak ikut tersenyum.

"Adrian, aku ingin bertanya sesuatu."

"Apa?"

"Kalau suatu hari kita mengetahui bahwa seseorang yang kita percaya ternyata melakukan hal buruk, apa yang harus kita lakukan?"

Adrian menatap Maya cukup lama.

"Kita harus menerima kenyataan, meskipun itu menyakitkan."

Maya mengangguk.

"Aku harap kau benar."

Setelah Maya pergi, Adrian kembali menatap layar komputernya.

Ia mulai merasa bahwa rahasianya tidak hanya membahayakan dirinya sendiri.

Orang-orang yang berada di sekitarnya juga bisa ikut terseret.''',
      ),
      NovelChapter(
        title: 'SESEORANG MENGENAL WAJAHNYA',
        content: '''Clara Voss akhirnya mendapatkan informasi dari seorang sumber anonim.

Informasi tersebut berisi daftar nama orang-orang yang diduga pernah mengetahui identitas The Judge.

Clara tidak langsung mempercayainya.

Namun, salah satu nama membuatnya terkejut.

**Adrian Blackwood.**

Seorang analis forensik yang bekerja di kepolisian.

Clara mulai mencari informasi tentang Adrian.

Ia menemukan beberapa wawancara lama, riwayat pekerjaannya, dan sejumlah catatan publik.

Tidak ada sesuatu yang mencurigakan.

Justru itulah yang membuat Clara semakin penasaran.

Seseorang yang terlalu biasa terkadang menjadi sosok yang paling sulit dipahami.

Di kantor, Ethan menerima pesan dari Clara.

Mereka bertemu di sebuah restoran.

"Aku mendapatkan nama," ujar Clara.

Ethan membaca catatan yang diberikan.

"Adrian Blackwood?"

"Aku belum punya bukti. Tapi namanya muncul dalam informasi yang kudapatkan."

Ethan terlihat tidak nyaman.

"Dia bekerja bersama kami."

"Aku tahu."

"Dia bukan orang sembarangan."

Clara menatap Ethan.

"Kau mempercayainya?"

Ethan tidak langsung menjawab.

"Aku percaya pada bukti."

Sementara itu, Adrian mulai menyadari bahwa ada seseorang yang mengamatinya.

Ia tidak tahu siapa sumber informasi tersebut.

Namun, ia memahami satu hal.

Rahasia yang selama ini ia simpan mulai mendekati permukaan.

Di rumah, ia membuka kotak hitamnya untuk terakhir kali.

Ia mengambil buku The Code dan membaca halaman demi halaman.

Kemudian, ia berhenti pada satu kalimat:

*Jika aku mulai menikmati penghakiman, berarti aku telah menjadi sama seperti mereka.*

Adrian menutup buku itu.

"Apakah aku sudah terlambat untuk berhenti?"

Tidak ada yang menjawab.''',
      ),
      NovelChapter(
        title: 'KODE YANG MULAI RETAK',
        content: '''Kasus Daniel Reeves semakin rumit.

Ethan dan Clara menemukan bahwa ada seseorang yang sengaja menyebarkan tuduhan terhadap orang-orang tertentu menggunakan nama The Judge.

Orang tersebut memanfaatkan ketakutan masyarakat.

Ia ingin membuat publik percaya bahwa setiap orang yang dituduh pantas menerima hukuman.

Nama yang muncul dalam penyelidikan mereka adalah **Silas Crowe**.

Silas merupakan mantan konsultan hukum yang pernah bekerja untuk beberapa tokoh berpengaruh di Vermillion City.

Ia memiliki hubungan dengan sejumlah kasus lama dan mengetahui bagaimana opini publik dapat dipengaruhi.

Namun, belum ada bukti yang cukup untuk menghubungkannya secara langsung dengan kematian Daniel.

Di sisi lain, Adrian mulai mengalami konflik batin.

Ia membuka daftar nama yang pernah dikumpulkannya.

Dahulu, daftar itu terlihat seperti kumpulan orang yang tidak pernah mendapatkan hukuman.

Sekarang, ia melihatnya sebagai sesuatu yang jauh lebih berbahaya.

Nama-nama itu bukan sekadar catatan.

Di balik setiap nama terdapat kehidupan manusia, keluarga, dan kemungkinan bahwa dirinya pernah salah menilai seseorang.

Adrian merobek beberapa halaman dari catatannya.

Ia kemudian berhenti.

"Apa yang sebenarnya sedang kulakukan?"

Keesokan harinya, Adrian menemui Ethan.

"Aku ingin mengatakan sesuatu."

Ethan memperhatikannya.

"Apa?"

"Menurutku, kasus The Judge harus diselesaikan melalui penyelidikan yang benar. Jangan biarkan masyarakat menentukan siapa yang bersalah."

Ethan mengangguk.

"Aku tidak menyangka mendengar itu darimu."

Adrian menatapnya.

"Kenapa?"

"Karena kau terdengar seperti seseorang yang sedang mencoba meyakinkan dirinya sendiri."

Adrian tidak menjawab.

Untuk pertama kalinya, ia merasa Ethan mungkin sudah mengetahui lebih banyak daripada yang ia tunjukkan.''',
      ),
      NovelChapter(
        title: 'PENGHAKIMAN TERAKHIR',
        content: '''Vermillion City berada dalam keadaan kacau.

Berita mengenai The Judge memenuhi berbagai media.

Sebagian masyarakat menganggapnya sebagai sosok yang memberikan hukuman kepada orang-orang yang gagal disentuh hukum.

Namun, sebagian lainnya menganggapnya sebagai ancaman yang harus dihentikan.

Sementara itu, Silas Crowe terus memanfaatkan situasi.

Ia ingin membuat masyarakat kehilangan kepercayaan terhadap kepolisian dan sistem hukum.

Clara berhasil menemukan hubungan antara Silas dan sejumlah informasi palsu yang digunakan untuk menuduh Daniel Reeves.

Ia segera memberikan temuannya kepada Ethan.

"Kita akhirnya menemukan orang yang berada di balik semua ini," kata Clara.

Ethan membaca dokumen tersebut.

"Tapi kita masih membutuhkan bukti yang cukup."

"Kalau kita terlambat, akan ada orang lain yang menjadi korban."

Ethan berdiri.

"Kita hentikan ini."

Di tempat lain, Adrian duduk di apartemennya.

Televisi menampilkan berita mengenai Silas Crowe.

Ia mengetahui bahwa Silas telah memanfaatkan nama The Judge untuk menghancurkan orang-orang yang tidak disukainya.

Adrian menatap buku hitam di atas meja.

Ia membuka halaman terakhir.

Di sana tertulis:

*Tidak ada manusia yang pantas menjadi Tuhan bagi manusia lainnya.*

Adrian mengambil pena dan menambahkan kalimat baru.

*Termasuk aku.*

Beberapa jam kemudian, Ethan datang ke apartemennya.

Adrian membuka pintu.

"Kau datang malam-malam?"

Ethan tidak menjawab pertanyaan itu.

"Aku ingin bicara tentang The Judge."

Adrian mempersilakannya masuk.

Mereka duduk berhadapan.

Ethan mengeluarkan sebuah foto dan meletakkannya di atas meja.

Foto tersebut memperlihatkan Adrian.

"Aku sudah lama memikirkan ini," ujar Ethan.

Adrian menatap foto tersebut tanpa perubahan ekspresi.

"Kenapa kau menunjukkan foto itu kepadaku?"

"Karena aku ingin mendengar jawabanmu sebelum semuanya terlambat."

Suasana menjadi hening.

Ethan melanjutkan.

"Apakah kau The Judge?"

Adrian menunduk.

Untuk beberapa saat, ia tidak mengatakan apa pun.

Kemudian, ia mengangkat kepala.

"Kalau aku menjawab iya, apa yang akan kau lakukan?"

"Aku akan menjalankan tugasku."

"Meski kita sudah bekerja bersama selama bertahun-tahun?"

"Justru karena itu aku harus melakukannya."

Adrian tersenyum tipis.

"Kau selalu percaya pada hukum, Ethan."

"Dan kau selalu berpikir bisa menggantikannya."

Adrian terdiam.

Kata-kata itu terasa lebih menyakitkan daripada yang ia bayangkan.

"Aku pernah berpikir bahwa aku bisa memperbaiki sesuatu yang rusak," ujar Adrian.

Ethan menatapnya.

"Tapi kau tidak punya hak untuk menentukan siapa yang harus dihukum."

"Aku tahu."

"Apakah kau menyesal?"

Adrian melihat buku hitam di atas meja.

"Aku tidak tahu apakah penyesalan bisa memperbaiki semua yang sudah terjadi."

Ethan berdiri.

"Kalau begitu, biarkan proses hukum yang menentukan selanjutnya."

Adrian tidak melawan.

Ia hanya memandang jendela apartemennya.

Untuk pertama kalinya, ia tidak mencoba mencari pembenaran atas tindakannya.

### **Epilog — Tidak Ada yang Berhak Menjadi Hakim**
Beberapa minggu kemudian, Silas Crowe berhasil ditangkap setelah penyelidikan menemukan bukti keterlibatannya dalam penyebaran informasi palsu dan berbagai tindakan kriminal.

Clara menerbitkan laporan panjang mengenai manipulasi yang terjadi di Vermillion City.

Masyarakat mulai menyadari bahwa nama The Judge telah digunakan oleh banyak pihak untuk kepentingan masing-masing.

Sementara itu, Adrian harus menghadapi konsekuensi atas tindakannya sendiri.

Maya membaca berita tersebut dengan perasaan tidak percaya.

Ia tidak pernah menyangka orang yang selama ini bekerja bersamanya menyimpan rahasia sebesar itu.

Ethan berdiri di luar ruang pemeriksaan.

Ia memandang Adrian dari balik kaca.

"Apakah kau pernah menganggap dirimu sebagai pahlawan?" tanyanya.

Adrian menggeleng.

"Tidak."

"Lalu apa tujuanmu selama ini?"

Adrian terdiam sejenak.

"Aku ingin dunia menjadi tempat yang lebih adil. Tapi aku terlalu yakin bahwa hanya aku yang bisa menentukan caranya."

Ethan tidak menjawab.

Adrian kemudian menunduk.

"Pada akhirnya, aku hanya seseorang yang merasa berhak menghakimi orang lain."

Hari itu, nama The Judge akhirnya memiliki wajah.

Namun, pertanyaan yang ditinggalkannya tidak mudah dijawab.

Apakah sistem hukum selalu mampu memberikan keadilan?

Apakah seseorang boleh mengambil alih tugas hukum ketika sistem gagal?

Dan yang paling penting, siapa yang akan menghakimi orang yang selama ini merasa dirinya berhak menjadi hakim?

Di halaman terakhir buku hitam Adrian, terdapat satu kalimat yang belum pernah ia tulis sebelumnya:

**"Keadilan tidak membutuhkan seorang dewa. Keadilan membutuhkan manusia yang berani bertanggung jawab."**

**TAMAT — SEASON 1**''',
      ),
    ],
  ),
];
