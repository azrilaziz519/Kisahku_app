import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_service.dart';
import '../services/reading_library_store.dart';
import '../theme/app_theme.dart';
import '../widgets/user_avatar.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.onLibraryTap, this.authService});

  final VoidCallback? onLibraryTap;
  final AuthService? authService;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final AuthService _authService;
  final _libraryStore = ReadingLibraryStore.instance;

  @override
  void initState() {
    super.initState();
    _authService = widget.authService ?? AuthService();
    _libraryStore.addListener(_onStoreChanged);
    _libraryStore.load().catchError((_) {});
  }

  void _onStoreChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _libraryStore.removeListener(_onStoreChanged);
    super.dispose();
  }

  Future<void> _handleLogout() async {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Keluar Akun', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Apakah Anda yakin ingin keluar dari KisahKu?',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Batal',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await _authService.signOut();
              if (!mounted) return;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            child: const Text(
              'Keluar',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showEditNameDialog() async {
    final currentUser = _authService.currentUser;
    if (currentUser == null) {
      _showInfo(
        'Pengaturan Akun',
        'Masuk ke akun Anda untuk mengubah nama profil.',
      );
      return;
    }

    final controller = TextEditingController(
      text: currentUser.displayName ?? '',
    );
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        title: const Text(
          'Ubah Nama Profil',
          style: TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(hintText: 'Masukkan nama baru'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () async {
              final nextName = controller.text.trim();
              if (nextName.isEmpty) return;
              Navigator.pop(dialogContext);
              await currentUser.updateDisplayName(nextName);
              await currentUser.reload();
              if (!mounted) return;
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Nama profil berhasil diperbarui.')),
              );
            },
            child: const Text(
              'Simpan',
              style: TextStyle(color: AppTheme.accentGold),
            ),
          ),
        ],
      ),
    );
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Profil Saya',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              _buildProfileHeader(),
              const SizedBox(height: 32),
              _buildMenuSection(),
              const SizedBox(height: 32),
              _buildLogoutButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return StreamBuilder<User?>(
      stream: _authService.authStateChanges,
      initialData: _authService.currentUser,
      builder: (context, snapshot) {
        final currentUser = snapshot.data;
        return Column(
          children: [
            UserAvatar(radius: 50, authService: _authService),
            const SizedBox(height: 16),
            Text(
              currentUser?.displayName ?? 'Pembaca KisahKu',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              currentUser?.email ?? 'email@domain.com',
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.accentGold.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.accentGold.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.monetization_on,
                    size: 18,
                    color: AppTheme.accentGold,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${_libraryStore.coinBalance} Koin Pembaca',
                    style: const TextStyle(
                      color: AppTheme.accentGold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMenuSection() {
    final savedCount = _libraryStore.bookmarkedNovels.length;
    final readCount = _libraryStore.readingProgress.length;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildMenuItem(
            Icons.book_rounded,
            'Rak Buku Saya',
            '$savedCount tersimpan • $readCount dibaca',
            () {
              if (widget.onLibraryTap != null) {
                widget.onLibraryTap!();
              } else {
                _showInfo(
                  'Rak Buku',
                  'Buka tab Rak Buku untuk melihat koleksi dan riwayat bacamu.',
                );
              }
            },
          ),
          _buildDivider(),
          _buildMenuItem(
            Icons.history_rounded,
            'Riwayat Pembelian',
            'Cek saldo & info koin kamu',
            () => _showInfo(
              'Saldo Koin',
              'Saldo aktif saat ini: ${_libraryStore.coinBalance} koin. Top up demo tersedia di tab Top Up.',
            ),
          ),
          _buildDivider(),
          _buildMenuItem(
            Icons.settings_rounded,
            'Pengaturan Akun',
            'Ubah nama tampilan profil',
            _showEditNameDialog,
          ),
          _buildDivider(),
          _buildMenuItem(
            Icons.help_outline_rounded,
            'Pusat Bantuan',
            'FAQ dan kontak admin',
            () => _showInfo(
              'Pusat Bantuan',
              'FAQ: Progres baca dan rak buku tersimpan lokal di perangkat. Hubungi dukungan KisahKu untuk bantuan akun.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppTheme.primary, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: AppTheme.textSecondary,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: AppTheme.textSecondary.withValues(alpha: 0.1),
      height: 1,
      indent: 60,
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: _handleLogout,
        icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
        label: const Text(
          'Keluar dari Akun',
          style: TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.redAccent, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  void _showInfo(String title, String message) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(
          message,
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}
