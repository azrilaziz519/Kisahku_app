import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';

/// Displays the current user's avatar reactively once Firebase Auth is ready.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    this.radius = 16,
    this.onTap,
    this.authService,
  });

  final double radius;
  final VoidCallback? onTap;
  final AuthService? authService;

  @override
  Widget build(BuildContext context) {
    final service = authService ?? AuthService();

    return StreamBuilder<User?>(
      stream: service.authStateChanges,
      initialData: service.currentUser,
      builder: (context, snapshot) {
        final photoUrl = snapshot.data?.photoURL;
        final size = radius * 2;
        final avatar = CircleAvatar(
          radius: radius,
          backgroundColor: AppTheme.primary.withValues(alpha: 0.2),
          child: photoUrl == null
              ? Icon(Icons.person, size: radius, color: AppTheme.primary)
              : ClipOval(
                  child: Image.network(
                    photoUrl,
                    width: size,
                    height: size,
                    cacheWidth: (size * 2).round(),
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.person,
                      size: radius,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
        );

        if (onTap == null) return avatar;
        return GestureDetector(onTap: onTap, child: avatar);
      },
    );
  }
}
