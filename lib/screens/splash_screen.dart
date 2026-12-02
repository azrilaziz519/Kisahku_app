import 'dart:async';

import 'package:flutter/material.dart';

import '../main.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.checkAutoLogin,
    this.splashDuration = const Duration(milliseconds: 2200),
    this.authService,
  });

  final Future<bool> Function()? checkAutoLogin;
  final Duration splashDuration;
  final AuthService? authService;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _rotateController;
  late final Animation<double> _pulseAnimation;
  AuthService get _authService => widget.authService ?? AuthService();

  @override
  void initState() {
    super.initState();

    // Animasi 1: Logo berdenyut (bernapas)
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Animasi 2: Cincin cahaya berputar di belakang logo
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    unawaited(_resolveInitialRoute());
  }

  Future<void> _resolveInitialRoute() async {
    final minimumDelay = Future<void>.delayed(widget.splashDuration);
    final authCheck = (widget.checkAutoLogin ?? _authService.shouldAutoLogin)();

    var shouldEnterHome = false;
    try {
      final results = await Future.wait<Object?>([minimumDelay, authCheck]);
      shouldEnterHome = results[1] == true;
    } catch (error, stackTrace) {
      debugPrint('Splash route resolution failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      await minimumDelay;
      shouldEnterHome = false;
    }

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (_) =>
            shouldEnterHome
            ? MainNavigation(authService: widget.authService)
            : const LoginScreen(),
      ),
    );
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
      backgroundColor: const Color(0xFF0B0914),
      body: Center(
        child: SizedBox(
          width: 320,
          height: 320,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 1. Cincin Cahaya Berputar (Animasi Kode)
              RotationTransition(
                turns: _rotateController,
                child: CustomPaint(
                  size: const Size(300, 300),
                  painter: GlowRingPainter(),
                ),
              ),

              // 2. Gambar Buku dengan efek berdenyut (Animasi Kode + Gambar)
              ScaleTransition(
                scale: _pulseAnimation,
                child: Image.asset(
                  'assets/splash_logo.png',
                  width: 240,
                  cacheWidth: 480,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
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