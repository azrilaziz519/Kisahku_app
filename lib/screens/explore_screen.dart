import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import 'detail_novel_screen.dart';
import '../theme/app_theme.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  User? get user =>
      Firebase.apps.isEmpty ? null : FirebaseAuth.instance.currentUser;
  final TextEditingController _searchController = TextEditingController();
  final String _selectedCategory = 'Semua';
  final String _selectedAccess = 'Semua';
  final String _selectedStatus = 'Semua';
  final Set<String> _bookmarks = {};

  // DATA LENGKAP: Ditambahkan synopsis dan content
  final List<Map<String, dynamic>> _novels = [
    {
      'title': 'Alkimia Jiwa Abadi',
      'author': 'Chen Wei Lin',
      'image': 'https://picsum.photos/seed/alkimia/300/400',
      'genre': 'Kultivasi • Fantasi',
      'rating': '4.9',
      'votes': '3.1k',
      'chapters': '320 Bab',
      'isVip': true,
      'synopsis': 'Seorang alkemis muda menemukan rahasia keabadian di dunia yang penuh intrik kekaisaran. Perjalanannya mencari kebenaran membawanya ke pusaran konflik antara faksi-faksi kuno yang menguasai dunia.',
      'content': 'Di dalam laboratorium bawah tanah yang sunyi, hanya ada suara tetesan air dan aroma belerang yang menyengat. Chen Wei, pemuda berbakat itu, menatap cairan biru di dalam tabung reaksi.\n\n"Jika ramuan ini berhasil, aku akan mengubah takdir dunia," bisiknya.\n\nTiba-tiba, tabung itu bergetar hebat. Cahaya terang menyilaukan matanya, dan sebuah suara kuno bergema di kepalanya: "Kau telah membangunkan yang seharusnya tertidur."\n\nSejak malam itu, hidup Chen Wei tidak pernah sama lagi. Ia harus bersembunyi dari para pemburu alkemis yang ingin merebut rahasianya, sambil mencari tahu siapa sebenarnya dirinya.',
    },
    {
      'title': 'Gadis dari Masa Lalu',
      'author': 'Saras Dewi',
      'image': 'https://picsum.photos/seed/gadis/300/400',
      'genre': 'Romansa Masa Lalu',
      'rating': '4.8',
      'votes': '1.8k',
      'chapters': '95 Bab',
      'isVip': false,
      'synopsis': 'Sebuah kecelakaan membuat Rania kehilangan ingatannya. Saat ia berusaha mengingat masa lalunya, ia bertemu dengan seorang pria misterius yang mengaku sebagai tunangannya. Namun, ada rahasia gelap di balik hubungan mereka.',
      'content': 'Hujan turun deras di luar jendela kafe. Rania menatap cangkir kopinya yang sudah dingin. Di seberang meja, seorang pria dengan jas hitam tersenyum tipis.\n\n"Kau tidak ingat padaku, Ran?" tanyanya lembut.\n\nRania menggeleng. "Aku bahkan tidak ingat siapa diriku sendiri."\n\nPria itu mengulurkan tangan, menyentuh punggung tangan Rania. "Tidak apa-apa. Aku akan menunggumu mengingat semuanya. Atau... kita bisa memulai dari awal."\n\nNamun, di dalam tas Rania, ada sebuah surat lusuh yang bertuliskan: *Jangan pernah percaya pada pria itu.*',
    },
    {
      'title': 'Penguasa Bayangan',
      'author': 'Arya Ksatria',
      'image': 'https://picsum.photos/seed/bayangan/300/400',
      'genre': 'Isekai • Aksi',
      'rating': '4.9',
      'votes': '5.4k',
      'chapters': '210 Bab',
      'isVip': true,
      'synopsis': 'Terlahir kembali di dunia pedang dan sihir, Arka menyadari bahwa ia memiliki kekuatan unik: mengendalikan bayangan. Kekuatan ini membuatnya diburu oleh Kekaisaran. Kini ia harus memilih: bersembunyi atau melawan.',
      'content': 'Darah mengalir di jalanan berbatu. Arka berdiri di tengah kekacauan, dikelilingi oleh mayat para prajurit kekaisaran. Bayangannya bergerak sendiri, menari seperti ular hitam di bawah cahaya bulan.\n\n"Kau monster!" teriak seorang prajurit yang tersisa.\n\nArka tersenyum dingin. "Bukan monster. Aku hanya bayangan yang kalian ciptakan sendiri."\n\nDengan satu kibasan tangan, bayangan itu melesat dan menelan prajurit terakhir. Arka melangkah pergi, meninggalkan kota yang terbakar di belakangnya. Ia tahu, perjalanannya baru dimulai.',
    },
    {
      'title': 'Sang Permaisuri Tirani',
      'author': 'Clara V. Estelle',
      'image': 'https://picsum.photos/seed/permaisuri/300/400',
      'genre': 'Kerajaan • Intrik',
      'rating': '4.7',
      'votes': '2.2k',
      'chapters': '180 Bab',
      'isVip': true,
      'synopsis': 'Dijodohkan dengan kaisar kejam, Putri Elena harus bertahan hidup di istana yang penuh intrik. Dengan kecerdasannya, ia perlahan mengubah dirinya dari boneka politik menjadi penguasa sejati yang ditakuti.',
      'content': 'Aula istana sunyi. Elena berdiri di depan singgasana, menatap kaisar yang baru saja mengumumkan hukuman mati bagi menterinya sendiri.\n\n"Kau tidak setuju, Permaisuri?" tanya kaisar, matanya tajam.\n\nElena tersenyum anggun. "Aku hanya berpikir, Yang Mulia... bukankah lebih baik memanfaatkan pengkhianat itu daripada membunuhnya? Ia masih punya informasi berharga."\n\nKaisar terdiam. Seluruh aula menahan napas. Elena tahu, ia baru saja memenangkan satu pertempuran kecil. Tapi perang untuk takhta baru saja dimulai.',
    },
    {
      'title': 'Hujan di Salemba',
      'author': 'Rendi Pratama',
      'image': 'https://picsum.photos/seed/hujan/300/400',
      'genre': 'Kampus • Slice of Life',
      'rating': '4.6',
      'votes': '890',
      'chapters': '64 Bab',
      'isVip': false,
      'synopsis': 'Kisah cinta dan persahabatan mahasiswa di kampus Salemba. Di tengah tekanan akademik dan dinamika organisasi, mereka belajar arti kedewasaan, kehilangan, dan mimpi yang harus diperjuangkan.',
      'content': 'Hujan mengguyur gedung fakultas. Rian duduk di koridor, memandangi tugas akhirnya yang berantakan. Di sebelahnya, Sinta menyerahkan secangkir kopi hangat.\n\n"Masih stuck?" tanyanya.\n\nRian mengangguk lesu. "Aku rasa aku salah jurusan."\n\nSinta tertawa. "Setiap orang pernah merasa begitu. Tapi ingat, Rian... badai pasti berlalu. Yang penting kau terus berjalan, meski pelan."\n\nRian menatap Sinta. Ada kehangatan yang aneh di dadanya. Mungkin, hujan di Salemba tidak seburuk yang ia bayangkan.',
    },
    {
      'title': 'Kutukan Malam Jumat',
      'author': 'Bagus Santoso',
      'image': 'https://picsum.photos/seed/kutukan/300/400',
      'genre': 'Horor • Misteri Klenik',
      'rating': '4.8',
      'votes': '1.4k',
      'chapters': '112 Bab',
      'isVip': true,
      'synopsis': 'Lima mahasiswa yang iseng mengadakan ritual di sebuah rumah terbengkalai. Sejak malam itu, mereka diteror oleh sosok misterius. Satu per satu dari mereka mulai hilang secara misterius.',
      'content': 'Malam Jumat, pukul 12 malam. Kelima mahasiswa itu berdiri di depan rumah tua yang sudah lama kosong. Lilin-lilin menerangi wajah mereka yang gugup.\n\n"Kita yakin mau lakuin ini?" tanya Dimas.\n\n"Ah, santai aja. Ini cuma mitos," jawab Bagas sambil menyalakan lilin terakhir.\n\nNamun, saat doa terakhir diucapkan, pintu rumah tua itu terbuka sendiri. Angin dingin bertiup, dan terdengar suara tawa anak kecil dari dalam.\n\n"Kita... masuk?" bisik Sarah.\n\nTiba-tiba, seekor tangan putih pucat meraih kaki Sarah dari balik pintu. Sarah menjerit. Malam itu, teror dimulai.',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAppBar(),
              _buildSearchBar(),
              _buildTrendingTags(),
              _buildCategoryTabs(),
              _buildFilterRow(),
              _buildNovelGrid(),
              _buildBottomBanner(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: AppTheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'KisahKu',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Jelajahi',
                style: TextStyle(
                  fontSize: 10,
                  color: AppTheme.textSecondary.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.accentGold.withValues(alpha: 0.5),
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.monetization_on,
                  size: 16,
                  color: AppTheme.accentGold,
                ),
                SizedBox(width: 4),
                Text(
                  '340 Koin',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.accentGold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.add_circle, size: 14, color: AppTheme.accentGold),
              ],
            ),
          ),
          const SizedBox(width: 12),
          CircleAvatar(
            radius: 18,
            backgroundColor: AppTheme.primary.withValues(alpha: 0.2),
            backgroundImage: user?.photoURL != null
                ? NetworkImage(user!.photoURL!)
                : null,
            child: user?.photoURL == null
                ? const Icon(Icons.person, size: 18, color: AppTheme.primary)
                : null,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppTheme.inputColor.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(color: Colors.white, fontSize: 13),
                decoration: const InputDecoration(
                  hintText: 'Cari judul novel, penulis, kata kunci.',
                  hintStyle: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 13,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.inputColor.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.tune, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingTags() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const Icon(
              Icons.local_fire_department,
              size: 16,
              color: AppTheme.accentGold,
            ),
            const SizedBox(width: 4),
            const Text(
              'Tren:',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            _buildTagChip('#Reinkarnasi'),
            _buildTagChip('#CEO_Dingin'),
            _buildTagChip('#KeluargaKu'),
          ],
        ),
      ),
    );
  }

  Widget _buildTagChip(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.inputColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildCategoryTab('Semua', isSelected: true),
          _buildCategoryTab('Fantasi'),
          _buildCategoryTab('Romantis'),
          _buildCategoryTab('Isekai'),
          _buildCategoryTab('Wuxia'),
        ],
      ),
    );
  }

  Widget _buildCategoryTab(String text, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primary : AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: isSelected ? AppTheme.background : AppTheme.textSecondary,
        ),
      ),
    );
  }

  Widget _buildFilterRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _buildFilterChip('Status: Semua'),
          const SizedBox(width: 8),
          _buildFilterChip('Akses: Semua'),
          const Spacer(),
          Row(
            children: [
              const Icon(Icons.sort, size: 14, color: AppTheme.textSecondary),
              const SizedBox(width: 4),
              Text(
                '248 Judul',
                style: TextStyle(
                  fontSize: 11,
                  color: AppTheme.textSecondary.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(
            text,
            style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 14,
            color: AppTheme.textSecondary,
          ),
        ],
      ),
    );
  }

  Widget _buildNovelGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 16,
          childAspectRatio: 0.58,
        ),
        itemCount: _novels.length,
        itemBuilder: (context, index) => _buildNovelCard(_novels[index]),
      ),
    );
  }

  // --- BAGIAN INI SUDAH DIPERBAIKI DAN BERFUNGSI ---
  Widget _buildNovelCard(Map<String, dynamic> novel) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailNovelScreen(
              title: novel['title'],
              author: novel['author'],
              imageUrl: novel['image'],
              genre: novel['genre'],
              synopsis: novel['synopsis'] ?? 'Sinopsis belum tersedia.',
              content: novel['content'] ?? 'Cerita belum tersedia.',
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppTheme.textSecondary.withValues(alpha: 0.1),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: Image.network(
                    novel['image'],
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: novel['isVip']
                          ? AppTheme.accentGold
                          : AppTheme.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        if (novel['isVip'])
                          const Icon(
                            Icons.monetization_on,
                            size: 10,
                            color: Colors.black,
                          ),
                        if (novel['isVip']) const SizedBox(width: 2),
                        Text(
                          novel['isVip'] ? 'VIP' : 'Gratis',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: novel['isVip']
                                ? Colors.black
                                : AppTheme.background,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Icon(
                    Icons.bookmark_border,
                    size: 20,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    novel['genre'],
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: novel['isVip']
                          ? AppTheme.accentGold
                          : AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    novel['title'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    novel['author'],
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        size: 12,
                        color: AppTheme.accentGold,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${novel['rating']} (${novel['votes']})',
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        novel['chapters'],
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.textSecondary.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.accentGold.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.auto_stories,
              color: AppTheme.accentGold,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Belum Menemukan Kisahmu?',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Gunakan filter pencarian khusus atau minta rekomendasi dari Kurator KisahKu.',
                  style: TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
