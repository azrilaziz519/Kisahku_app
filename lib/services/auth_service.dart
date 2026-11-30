import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../firebase_options.dart';

class AuthService {
  static Future<bool>? _firebaseInitFuture;
  static Future<void>? _googleSignInInitFuture;
  static bool _googleSignInInitialized = false;

  FirebaseAuth get _auth => FirebaseAuth.instance;
  bool get isFirebaseInitialized => Firebase.apps.isNotEmpty;
  User? get currentUser => isFirebaseInitialized ? _auth.currentUser : null;

  Stream<User?> get authStateChanges async* {
    if (!isFirebaseInitialized) {
      final ready = await initializeFirebase();
      if (!ready) {
        yield null;
        return;
      }
    }
    yield* _auth.authStateChanges();
  }

  /// Initializes Firebase safely without throwing or blocking startup forever.
  static Future<bool> initializeFirebase({
    Duration timeout = const Duration(seconds: 20),
  }) {
    if (Firebase.apps.isNotEmpty) {
      return Future<bool>.value(true);
    }

    return _firebaseInitFuture ??= () async {
      try {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        ).timeout(timeout);
        debugPrint('Firebase initialized successfully.');
        return true;
      } catch (error, stackTrace) {
        if (Firebase.apps.isNotEmpty) {
          return true;
        }
        debugPrint('Firebase initialization failed: $error');
        debugPrintStack(stackTrace: stackTrace);
        _firebaseInitFuture = null;
        return false;
      }
    }();
  }

  Future<void> _ensureFirebaseInitialized() async {
    if (isFirebaseInitialized) return;
    final initialized = await initializeFirebase();
    if (!initialized) {
      throw AuthException(
        'Firebase belum siap. Periksa koneksi internet lalu coba lagi.',
      );
    }
  }

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  // 🔑 PASTIKAN WEB CLIENT ID ANDA SUDAH BENAR DI SINI
  static const String _webClientId =
      '123584651498-p9og01p19pslmlgjq84ffplcqec7l6sn.apps.googleusercontent.com';

  // ==========================================
  // FUNGSI SESI (SHARED PREFERENCES)
  // ==========================================
  Future<void> saveSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
  }

  Future<bool> checkSession() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
  }

  /// Checks whether the user should be routed straight to the main app.
  Future<bool> shouldAutoLogin() async {
    final initialized = await initializeFirebase();
    if (!initialized) return false;

    final hasSession = await checkSession();
    final user = currentUser;
    if (hasSession && user != null) {
      return true;
    }

    if (!hasSession && user != null) {
      await signOut();
    }
    return false;
  }

  // ==========================================
  // 1. FUNGSI LOGIN DENGAN EMAIL
  // ==========================================
  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      await _ensureFirebaseInitialized();
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthError(e);
    }
  }

  // ==========================================
  // 2. FUNGSI DAFTAR AKUN BARU (Registrasi)
  // ==========================================
  Future<UserCredential> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      await _ensureFirebaseInitialized();
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Simpan nama ke profil Firebase
      if (credential.user != null) {
        await credential.user!.updateDisplayName(name);
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthError(e);
    }
  }

  // ==========================================
  // 3. FUNGSI RESET KATA SANDI (LUPA SANDI)
  // ==========================================
  Future<void> resetPassword(String email) async {
    try {
      await _ensureFirebaseInitialized();
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthError(e);
    }
  }

  // ==========================================
  // 4. FUNGSI LOGIN DENGAN GOOGLE
  // ==========================================
  Future<void> _ensureGoogleSignInInitialized() async {
    if (_googleSignInInitialized) return;

    try {
      await (_googleSignInInitFuture ??= _googleSignIn.initialize(
        serverClientId: _webClientId,
      ));
      _googleSignInInitialized = true;
    } catch (e) {
      _googleSignInInitFuture = null;
      debugPrint('GoogleSignIn initialization failed: $e');
      throw AuthException(
        'Gagal menginisialisasi Google Sign-In. '
        'Pastikan Web Client ID di auth_service.dart sudah benar.',
      );
    }
  }

  Future<UserCredential> signInWithGoogle() async {
    try {
      await _ensureFirebaseInitialized();
      await _ensureGoogleSignInInitialized();

      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      return await _auth.signInWithCredential(credential);
    } on GoogleSignInException catch (e) {
      debugPrint('GoogleSignInException: ${e.code} - ${e.description}');
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw AuthException('Login Google dibatalkan.');
      }
      final desc = (e.description ?? '').toLowerCase();
      if (desc.contains('no credential')) {
        throw AuthException(
          'Akun Google tidak tersedia di perangkat/emulator ini. '
          'Pastikan Anda sudah login akun Google di Pengaturan Android lalu coba lagi.',
        );
      }
      throw AuthException(
        'Gagal login Google (${e.code}). '
        'Periksa: (1) Web Client ID di auth_service.dart, '
        '(2) SHA-1 & SHA-256 di Firebase Console, '
        '(3) google-services.json terbaru.',
      );
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthError(e);
    }
  }

  // ==========================================
  // 5. FUNGSI LOGOUT
  // ==========================================
  Future<void> signOut() async {
    if (!isFirebaseInitialized) {
      await clearSession();
      return;
    }
    await _auth.signOut();
    if (_googleSignInInitialized) {
      await _googleSignIn.signOut();
    }
    await clearSession();
  }

  // ==========================================
  // 6. PENERJEMAH ERROR FIREBASE
  // ==========================================
  AuthException _mapFirebaseAuthError(FirebaseAuthException e) {
    String message;
    switch (e.code) {
      case 'user-not-found':
        message = 'Email/username tidak terdaftar.';
        break;
      case 'wrong-password':
        message = 'Kata sandi salah. Silakan coba lagi.';
        break;
      case 'invalid-email':
        message = 'Format email tidak valid.';
        break;
      case 'user-disabled':
        message = 'Akun ini telah dinonaktifkan.';
        break;
      case 'too-many-requests':
        message = 'Terlalu banyak percobaan. Coba lagi nanti.';
        break;
      case 'operation-not-allowed':
        message = 'Metode login ini belum diaktifkan di Firebase Console.';
        break;
      case 'account-exists-with-different-credential':
        message = 'Email sudah terdaftar dengan metode login lain.';
        break;
      case 'email-already-in-use':
        message =
            'Email ini sudah terdaftar. Silakan gunakan email lain atau login.';
        break;
      case 'weak-password':
        message = 'Kata sandi terlalu lemah. Gunakan minimal 6 karakter.';
        break;
      default:
        message = 'Gagal: ${e.message ?? e.code}';
    }
    return AuthException(message);
  }
}

class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => message;
}
