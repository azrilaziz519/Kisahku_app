import 'package:flutter/material.dart';

class TopUpScreen extends StatefulWidget {
  const TopUpScreen({super.key});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  String _selectedPackage = '';
  String _selectedPayment = 'E-Wallet (OVO, GoPay, Dana)';

  @override
  Widget build(BuildContext context) {
    const Color bgColor = Color(0xFF121212);
    const Color cardColor = Color(0xFF1E1E1E);
    const Color goldColor = Color(0xFFFFB300);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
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
                gradient: const LinearGradient(
                  colors: [Color(0xFFB39DDB), Color(0xFF7E57C2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Text(
                    'Saldo Koin Kamu',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.monetization_on,
                        color: Colors.white,
                        size: 32,
                      ),
                      SizedBox(width: 8),
                      Text(
                        '340',
                        style: TextStyle(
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

            // List Paket
            _buildTopUpPackage('100 Koin', 'Rp 15.000', goldColor, cardColor),
            _buildTopUpPackage(
              '300 Koin',
              'Rp 40.000',
              goldColor,
              cardColor,
              bonus: 'Bonus 30 Koin',
            ),
            _buildTopUpPackage(
              '500 Koin',
              'Rp 65.000',
              goldColor,
              cardColor,
              bonus: 'Bonus 75 Koin',
            ),
            _buildTopUpPackage(
              '1000 Koin',
              'Rp 120.000',
              goldColor,
              cardColor,
              bonus: 'Bonus 200 Koin',
            ),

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

            InkWell(
              onTap: () => setState(
                () => _selectedPayment = 'E-Wallet (OVO, GoPay, Dana)',
              ),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade800),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blueAccent,
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        'E-Wallet (OVO, GoPay, Dana)',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    if (_selectedPayment == 'E-Wallet (OVO, GoPay, Dana)')
                      const Icon(Icons.check_circle, color: goldColor),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _selectedPackage.isEmpty ? null : _confirmTopUp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: goldColor,
                  foregroundColor: bgColor,
                ),
                child: const Text('Lanjutkan Pembayaran'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopUpPackage(
    String koin,
    String harga,
    Color goldColor,
    Color cardColor, {
    String? bonus,
  }) {
    return InkWell(
      onTap: () => setState(() => _selectedPackage = koin),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: bonus != null ? goldColor : Colors.grey.shade800,
            width: bonus != null ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.monetization_on, color: goldColor, size: 28),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      koin,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (bonus != null)
                      Text(
                        bonus,
                        style: TextStyle(
                          color: goldColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ],
            ),
            Text(
              harga,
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
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text(
          'Konfirmasi Top Up',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          '$_selectedPackage melalui $_selectedPayment?',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(this.context).showSnackBar(
                const SnackBar(
                  content: Text('Pembayaran demo berhasil diproses'),
                ),
              );
            },
            child: const Text('Bayar'),
          ),
        ],
      ),
    );
  }
}
