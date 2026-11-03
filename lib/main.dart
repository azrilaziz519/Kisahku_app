import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

// --- IMPORT HALAMAN-HALAMAN KITA ---
import 'screens/explore_screen.dart';
import 'screens/library_screen.dart';
import 'screens/topup_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/dashboard_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KisahKuApp());
  _initializeFirebase();
}

Future<void> _initializeFirebase() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    ).timeout(const Duration(seconds: 12));
  } on Exception {
    // The app can start and be used without Firebase while configuration,
    // network, or Google Play Services is unavailable.
    return;
  }
}

class KisahKuApp extends StatelessWidget {
  const KisahKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KisahKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme, // Menggunakan tema dari folder theme temanmu
      home: const MainNavigation(),
    );
  }
}

// ==========================================
// WIDGET NAVIGASI UTAMA (BOTTOM NAV)
// ==========================================
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // Daftar halaman yang akan ditampilkan
  final List<Widget> _screens = [
    const ExploreScreen(), // 1: Jelajahi
    const LibraryScreen(), // 2: Rak Buku
    const TopUpScreen(), // 3: Top Up
    const ProfileScreen(), // 4: Profil
  ];

  Widget _buildDashboard() {
    return DashboardScreen(
      onProfileTap: () => setState(() => _currentIndex = 4),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Background gelap
      body: IndexedStack(
        index: _currentIndex == 0 ? 0 : _currentIndex,
        children: [_buildDashboard(), ..._screens],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E1E1E),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFFFB300), // Warna Emas
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Ganti halaman saat tab diklik
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Jelajahi'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Rak Buku'),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Top Up',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
