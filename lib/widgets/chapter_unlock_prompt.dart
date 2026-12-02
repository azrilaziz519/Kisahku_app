import 'package:flutter/material.dart';

import '../screens/topup_screen.dart';
import '../services/reading_library_store.dart';
import '../theme/app_theme.dart';

Future<bool> requestChapterAccess({
  required BuildContext context,
  required ReadingLibraryStore store,
  required String novelTitle,
  required int chapter,
}) async {
  try {
    await store.load();
    if (!context.mounted) return false;
    if (store.isChapterUnlocked(novelTitle, chapter)) return true;

    final cost = ReadingLibraryStore.chapterUnlockCost;
    if (store.coinBalance < cost) {
      final openTopUp = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: AppTheme.cardColor,
          title: const Text(
            'Koin tidak cukup',
            style: TextStyle(color: Colors.white),
          ),
          content: Text(
            'Bab $chapter membutuhkan $cost koin. '
            'Saldo kamu ${store.coinBalance} koin.',
            style: const TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Nanti'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'Top Up',
                style: TextStyle(color: AppTheme.accentGold),
              ),
            ),
          ],
        ),
      );
      if (openTopUp == true && context.mounted) {
        await Navigator.push<void>(
          context,
          MaterialPageRoute<void>(builder: (_) => const TopUpScreen()),
        );
      }
      return false;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        title: const Text(
          'Buka bab terkunci?',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Buka Bab $chapter dengan $cost koin? '
          'Saldo kamu ${store.coinBalance} koin.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(
              'Buka Bab',
              style: TextStyle(color: AppTheme.accentGold),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return false;

    final unlocked = await store.unlockChapter(novelTitle, chapter);
    if (!unlocked && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Koin tidak cukup. Silakan top up.')),
      );
    }
    return unlocked;
  } catch (error, stackTrace) {
    debugPrint('Failed to unlock chapter: $error');
    debugPrintStack(stackTrace: stackTrace);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bab gagal dibuka. Coba lagi.')),
      );
    }
    return false;
  }
}
