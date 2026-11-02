import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../theme/app_theme.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final User? user = FirebaseAuth.instance.currentUser;
  final TextEditingController _searchController = TextEditingController();

  // Data Dummy untuk Novel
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
      'isFree': false,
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
      'isFree': true,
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
      'isFree': false,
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
      'isFree': false,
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
      'isFree': true,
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
      'isFree': false,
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

  // 1. APP BAR (Logo, Judul, Koin, Avatar)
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
            child: const Icon(Icons.menu_book_rounded, color: AppTheme.primary, size: 20),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'KisahKu',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              Text(
                'Jelajahi',
                style: TextStyle(fontSize: 10, color: AppTheme.textSecondary.withValues(alpha: 0.7)),
              ),
            ],
          ),
          const Spacer(),
          // Koin
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.accentGold.withValues(alpha: 0.5)),
            ),
            child: const Row(
              children: [
                Icon(Icons.monetization_on, size: 16, color: AppTheme.accentGold),
                SizedBox(width: 4),
                Text('340 Koin', style: TextStyle(fontSize: 11, color: AppTheme.accentGold, fontWeight: FontWeight.bold)),
                SizedBox(width: 4),
                Icon(Icons.add_circle, size: 14, color: AppTheme.accentGold),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Avatar
          CircleAvatar(
            radius: 18,
            backgroundColor: AppTheme.primary.withValues(alpha: 0.2),
            backgroundImage: user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
            child: user?.photoURL == null ? const Icon(Icons.person, size: 18, color: AppTheme.primary) : null,
          ),
        ],
      ),
    );
  }

  // 2. SEARCH BAR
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
                  hintStyle: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                  prefixIcon: Icon(Icons.search, color: AppTheme.textSecondary, size: 20),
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

  // 3. TRENDING TAGS
  Widget _buildTrendingTags() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const Icon(Icons.local_fire_department, size: 16, color: AppTheme.accentGold),
            const SizedBox(width: 4),
            const Text('Tren:', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary, fontWeight: FontWeight.bold)),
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
      child: Text(text, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
    );
  }

  // 4. CATEGORY TABS (Semua, Fantasi, Romantis, Isekai, Wuxia)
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

  // 5. FILTER ROW (Status, Akses, Total Buku)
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
              Text('248 Judul', style: TextStyle(fontSize: 11, color: AppTheme.textSecondary.withValues(alpha: 0.8))),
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
          Text(text, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down, size: 14, color: AppTheme.textSecondary),
        ],
      ),
    );
  }

  // 6. NOVEL GRID (Daftar Buku 2 Kolom)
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
          childAspectRatio: 0.58, // Mengatur tinggi card buku
        ),
        itemCount: _novels.length,
        itemBuilder: (context, index) {
          final novel = _novels[index];
          return _buildNovelCard(novel);
        },
      ),
    );
  }

  Widget _buildNovelCard(Map<String, dynamic> novel) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.textSecondary.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar & Label VIP/Gratis
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                child: Image.network(
                  novel['image'],
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 180,
                    color: AppTheme.inputColor,
                    child: const Center(child: Icon(Icons.broken_image, color: AppTheme.textSecondary)),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: novel['isVip'] ? AppTheme.accentGold : AppTheme.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      if (novel['isVip']) const Icon(Icons.monetization_on, size: 10, color: Colors.black),
                      if (novel['isVip']) const SizedBox(width: 2),
                      Text(
                        novel['isVip'] ? 'VIP' : 'Gratis',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: novel['isVip'] ? Colors.black : AppTheme.background,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Icon(Icons.bookmark_border, size: 20, color: Colors.white.withValues(alpha: 0.8)),
              ),
            ],
          ),
          // Detail Buku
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
                    color: novel['isVip'] ? AppTheme.accentGold : AppTheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  novel['title'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white, height: 1.2),
                ),
                const SizedBox(height: 4),
                Text(
                  novel['author'],
                  style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, size: 12, color: AppTheme.accentGold),
                    const SizedBox(width: 4),
                    Text('${novel['rating']} (${novel['votes']})', style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary)),
                    const Spacer(),
                    Text(novel['chapters'], style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 7. BOTTOM BANNER (Belum Menemukan Kisahmu?)
  Widget _buildBottomBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.textSecondary.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.accentGold.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.auto_stories, color: AppTheme.accentGold, size: 24),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Belum Menemukan Kisahmu?',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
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