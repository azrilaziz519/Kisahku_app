import 'package:flutter/material.dart';

import '../services/reading_library_store.dart';
import '../theme/app_theme.dart';

class _CoinPackage {
  const _CoinPackage({
    required this.label,
    required this.price,
    required this.totalCoins,
    this.bonusLabel,
  });

  final String label;
  final String price;
  final int totalCoins;
  final String? bonusLabel;
}

class TopUpScreen extends StatefulWidget {
  const TopUpScreen({super.key});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  static const List<_CoinPackage> _packages = [
    _CoinPackage(label: '100 Koin', price: 'Rp 15.000', totalCoins: 100),
    _CoinPackage(
      label: '300 Koin',
      price: 'Rp 40.000',
      totalCoins: 330,
      bonusLabel: 'Bonus 30 Koin',
    ),
    _CoinPackage(
      label: '500 Koin',
      price: 'Rp 65.000',
      totalCoins: 575,
      bonusLabel: 'Bonus 75 Koin',
    ),
    _CoinPackage(
      label: '1000 Koin',
      price: 'Rp 120.000',
      totalCoins: 1200,
      bonusLabel: 'Bonus 200 Koin',
    ),
  ];

  final ReadingLibraryStore _libraryStore = ReadingLibraryStore.instance;
  _CoinPackage? _selectedPackage;
  String _selectedPayment = 'E-Wallet (OVO, GoPay, Dana)';

  @override
  void initState() {
    super.initState();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        title: const Text(
          'Top Up Koin',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Saldo Koin
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primary.withValues(alpha: 0.9),
                    const Color(0xFF6B53B8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    'Saldo Koin Kamu',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.monetization_on,
                        color: Colors.white,
                        size: 32,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${_libraryStore.coinBalance}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              'Pilih Paket Koin',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            for (final pkg in _packages) _buildTopUpPackage(pkg),

            const SizedBox(height: 32),
            const Text(
              'Metode Pembayaran',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            _buildPaymentOption(
              'E-Wallet (OVO, GoPay, Dana)',
              Icons.account_balance_wallet,
              Colors.blueAccent,
            ),
            const SizedBox(height: 10),
            _buildPaymentOption(
              'Transfer Virtual Account',
              Icons.account_balance,
              AppTheme.primary,
            ),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _selectedPackage == null ? null : _confirmTopUp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentGold,
                  foregroundColor: AppTheme.background,
                ),
                child: const Text('Lanjutkan Pembayaran'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String label, IconData icon, Color iconColor) {
    final isSelected = _selectedPayment == label;
    return InkWell(
      onTap: () => setState(() => _selectedPayment = label),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppTheme.accentGold
                : AppTheme.textSecondary.withValues(alpha: 0.2),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(width: 16),
            Expanded(
              child: Text(label, style: const TextStyle(color: Colors.white)),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppTheme.accentGold),
          ],
        ),
      ),
    );
  }

  Widget _buildTopUpPackage(_CoinPackage pkg) {
    final isSelected = _selectedPackage?.label == pkg.label;
    return InkWell(
      onTap: () => setState(() => _selectedPackage = pkg),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? AppTheme.accentGold
                : AppTheme.textSecondary.withValues(alpha: 0.2),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  isSelected ? Icons.check_circle : Icons.monetization_on,
                  color: AppTheme.accentGold,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pkg.label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (pkg.bonusLabel != null)
                      Text(
                        pkg.bonusLabel!,
                        style: const TextStyle(
                          color: AppTheme.accentGold,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ],
            ),
            Text(
              pkg.price,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmTopUp() {
    final pkg = _selectedPackage;
    if (pkg == null) return;

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        title: const Text(
          'Konfirmasi Top Up (Demo)',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Tambahkan ${pkg.totalCoins} koin (${pkg.label}) melalui $_selectedPayment?',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await _libraryStore.addCoins(pkg.totalCoins);
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Demo top up berhasil: +${pkg.totalCoins} koin ditambahkan.',
                  ),
                ),
              );
            },
            child: const Text(
              'Bayar',
              style: TextStyle(color: AppTheme.accentGold),
            ),
          ),
        ],
      ),
    );
  }
}
