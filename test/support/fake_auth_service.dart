import 'package:firebase_auth/firebase_auth.dart';
import 'package:kisahku_app/services/auth_service.dart';

class FakeAuthService extends AuthService {
  @override
  Stream<User?> get authStateChanges => Stream<User?>.value(null);

  @override
  User? get currentUser => null;
}
