import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart'; // Pastikan file login_screen.dart ada di folder screens

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _rotateController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    
    // Animasi 1: Logo berdenyut (bernapas)
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // Sedikit dipercepat agar tidak terlalu lama
    )..repeat(reverse: true);
    
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Animasi 2: Cincin cahaya berputar di belakang logo
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    // Pindah ke Login setelah 3.5 detik
    Timer(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0914), // Latar gelap
      body: Center(
        child: SizedBox(
          width: 350,
          height: 350,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 1. Cincin Cahaya Berputar (Animasi Kode)
              RotationTransition(
                turns: _rotateController,
                child: CustomPaint(
                  size: const Size(320, 320),
                  painter: GlowRingPainter(),
                ),
              ),

              // 2. Gambar Buku dengan efek berdenyut (Animasi Kode + Gambar)
              ScaleTransition(
                scale: _pulseAnimation,
                child: Image.asset(
                  'assets/splash_logo.png', // Pastikan gambar ini ada di folder assets
                  width: 250,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Jika gambar tidak ditemukan, tampilkan ikon buku emas sebagai gantinya
                    return const Icon(
                      Icons.menu_book_rounded,
                      size: 120,
                      color: Color(0xFFFFB84D),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// PAINTER UNTUK CINCIN CAHAYA BERPUTAR
// ============================================================================
class GlowRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Cincin tipis bercahaya (Menggunakan withValues untuk Flutter terbaru)
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..shader = SweepGradient(
        colors: [
          Colors.transparent,
          const Color(0xFFC5B8FF).withValues(alpha: 0.5), // Ungu lavender
          Colors.transparent,
          const Color(0xFFFFB84D).withValues(alpha: 0.8), // Emas
          Colors.transparent,
        ],
        stops: const [0.0, 0.2, 0.5, 0.8, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, ringPaint);
    
    // Titik bintang kecil
    final starPaint = Paint()..color = Colors.white.withValues(alpha: 0.8);
    canvas.drawCircle(Offset(center.dx, center.dy - radius), 3, starPaint);
    canvas.drawCircle(Offset(center.dx, center.dy + radius), 2, starPaint);
  }

  // Memperbaiki peringatan tipe data CustomPainter
  @override
  bool shouldRepaint(covariant GlowRingPainter oldDelegate) => false;
}