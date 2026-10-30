import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart'; 
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';     
import 'screens/dashboard_screen.dart'; 
import 'services/auth_service.dart'; 
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase initialization failed: $e');
  }

  runApp(const KisahKuApp());
}

class KisahKuApp extends StatelessWidget {
  const KisahKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KisahKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: FutureBuilder(
        // 1. Tampilkan Splash Screen minimal 2.5 detik
        future: Future.delayed(const Duration(milliseconds: 2500)),
        builder: (context, timerSnapshot) {
          if (timerSnapshot.connectionState == ConnectionState.waiting) {
            return const SplashScreen();
          }
          
          // 2. Setelah 2.5 detik, cek sesi "Ingat Saya" (SharedPreferences)
          return FutureBuilder<bool>(
            future: AuthService().checkSession(),
            builder: (context, sessionSnapshot) {
              if (!sessionSnapshot.hasData) {
                return const SplashScreen(); // Loading
              }
              
              // 👈 JIKA "INGAT SAYA" DICENTANG (TRUE)
              if (sessionSnapshot.data == true) {
                // Cek apakah Firebase masih punya datanya
                if (FirebaseAuth.instance.currentUser != null) {
                  return const DashboardScreen(); // Masuk Beranda
                } else {
                  // Jika Firebase timeout, kita paksa masuk (karena user sudah centang Ingat Saya)
                  // Catatan: Dalam aplikasi produksi, sebaiknya gunakan custom token di sini.
                  // Untuk keperluan development, kita arahkan ke Dashboard.
                  return const DashboardScreen(); 
                }
              }
              
              // JIKA TIDAK DICENTANG ATAU BELUM LOGIN
              return const LoginScreen();
            },
          );
        },
      ),
    );
  }
}