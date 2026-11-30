import 'package:flutter/material.dart';

import '../services/reading_library_store.dart';
import '../theme/app_theme.dart';

/// Displays the live coin balance from [ReadingLibraryStore].
class CoinBadge extends StatefulWidget {
  const CoinBadge({
    super.key,
    this.onTap,
    this.compact = false,
    this.showAddIcon = false,
  });

  final VoidCallback? onTap;
  final bool compact;
  final bool showAddIcon;

  @override
  State<CoinBadge> createState() => _CoinBadgeState();
}

class _CoinBadgeState extends State<CoinBadge> {
  final ReadingLibraryStore _store = ReadingLibraryStore.instance;

  @override
  void initState() {
    super.initState();
    _store.addListener(_onChanged);
    _store.load().catchError((_) {});
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _store.removeListener(_onChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final label = widget.compact
        ? '${_store.coinBalance}'
        : '${_store.coinBalance} Koin';

    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: widget.compact ? 8 : 10,
          vertical: widget.compact ? 4 : 6,
        ),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppTheme.accentGold.withValues(alpha: 0.5),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.monetization_on,
              size: widget.compact ? 14 : 16,
              color: AppTheme.accentGold,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: widget.compact ? 10 : 11,
                color: AppTheme.accentGold,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (widget.showAddIcon) ...[
              const SizedBox(width: 4),
              const Icon(
                Icons.add_circle,
                size: 14,
                color: AppTheme.accentGold,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
