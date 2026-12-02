import 'dart:async';

import 'package:flutter/material.dart';

// --- IMPORT HALAMAN-HALAMAN KITA ---
import 'screens/dashboard_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/library_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/topup_screen.dart';
import 'services/auth_service.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KisahKuApp());
  unawaited(AuthService.initializeFirebase());
}

class KisahKuApp extends StatelessWidget {
  const KisahKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KisahKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}

// ==========================================
// WIDGET NAVIGASI UTAMA (BOTTOM NAV)
// ==========================================
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key, this.authService});

  final AuthService? authService;

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final Set<int> _visitedTabs = {0};
  final GlobalKey<ExploreScreenState> _exploreKey =
      GlobalKey<ExploreScreenState>();

  void _selectTab(int index) {
    if (index == 1 && _visitedTabs.contains(1)) {
      _exploreKey.currentState?.resetToInitial();
    }
    setState(() {
      _visitedTabs.add(index);
      _currentIndex = index;
    });
  }

  Widget _buildTab(int index) {
    if (!_visitedTabs.contains(index)) {
      return const SizedBox.shrink();
    }
    return switch (index) {
      0 => DashboardScreen(
        onProfileTap: () => _selectTab(4),
        onExploreTap: () => _selectTab(1),
        onTopUpTap: () => _selectTab(3),
        authService: widget.authService,
      ),
      1 => ExploreScreen(
        key: _exploreKey,
        onTopUpTap: () => _selectTab(3),
        onProfileTap: () => _selectTab(4),
        authService: widget.authService,
      ),
      2 => LibraryScreen(
        onTopUpTap: () => _selectTab(3),
        onProfileTap: () => _selectTab(4),
        authService: widget.authService,
      ),
      3 => const TopUpScreen(),
      4 => ProfileScreen(
        onLibraryTap: () => _selectTab(2),
        authService: widget.authService,
      ),
      _ => const SizedBox.shrink(),
    };
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: _currentIndex != 1,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _currentIndex == 1) {
          _exploreKey.currentState?.resetToInitial();
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.background,
        body: IndexedStack(
          index: _currentIndex,
          children: List<Widget>.generate(5, _buildTab),
        ),
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            splashFactory: InkRipple.splashFactory,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
            backgroundColor: AppTheme.cardColor,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppTheme.accentGold,
            unselectedItemColor: Colors.grey,
            currentIndex: _currentIndex,
            onTap: _selectTab,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
              BottomNavigationBarItem(
                icon: Icon(Icons.explore),
                label: 'Jelajahi',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.book),
                label: 'Rak Buku',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.monetization_on),
                label: 'Top Up',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
