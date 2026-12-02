import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Displays a bundled or network novel cover with bounded decode memory.
class NovelCoverImage extends StatelessWidget {
  const NovelCoverImage({
    super.key,
    required this.imageUrl,
    required this.fallbackTitle,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.showTitle = false,
    this.cacheWidth,
  });

  final String imageUrl;
  final String fallbackTitle;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool showTitle;
  final int? cacheWidth;

  int get _resolvedCacheWidth {
    if (cacheWidth != null && cacheWidth! > 0) return cacheWidth!;
    final targetWidth = width;
    if (targetWidth != null && targetWidth.isFinite && targetWidth > 0) {
      return (targetWidth * 2).round().clamp(120, 640);
    }
    return 540;
  }

  Widget _buildPlaceholder() {
    final iconSize = height == null
        ? 48.0
        : height! < 70
        ? 18.0
        : height! < 120
        ? 30.0
        : 42.0;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primary.withValues(alpha: 0.35),
            AppTheme.cardColor,
            AppTheme.background,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            right: -iconSize * 0.25,
            bottom: -iconSize * 0.2,
            child: Icon(
              Icons.auto_stories_rounded,
              size: iconSize * 2.2,
              color: AppTheme.primary.withValues(alpha: 0.14),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.auto_stories_rounded,
                size: iconSize,
                color: AppTheme.primary,
              ),
              if (showTitle) ...[
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    fallbackTitle,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) return _buildPlaceholder();

    if (imageUrl.startsWith('assets/')) {
      return Image.asset(
        imageUrl,
        width: width,
        height: height,
        cacheWidth: _resolvedCacheWidth,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => Image.asset(
          'assets/novel_covers/image.png',
          width: width,
          height: height,
          cacheWidth: _resolvedCacheWidth,
          fit: fit,
          errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
        ),
      );
    }

    return Image.network(
      imageUrl,
      width: width,
      height: height,
      cacheWidth: _resolvedCacheWidth,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) =>
          loadingProgress == null ? child : _buildPlaceholder(),
      errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
    );
  }
}
