import 'dart:ui';
import 'package:flutter/material.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';

/// Displays real offline museum/wildlife asset photography with smooth fade-in
/// and an archival botanical/paleo fallback if an image is ever missing.
class WildlifeArtImage extends StatelessWidget {
  final String assetPath;
  final String fallbackEmoji;
  final List<Color> gradientColors;
  final double emojiSize;
  final Alignment alignment;
  final int? cacheWidth;

  const WildlifeArtImage({
    super.key,
    required this.assetPath,
    required this.fallbackEmoji,
    required this.gradientColors,
    this.emojiSize = 64,
    this.alignment = Alignment.center,
    this.cacheWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Image.asset(
        assetPath,
        fit: BoxFit.cover,
        alignment: alignment,
        cacheWidth: cacheWidth,
        filterQuality: cacheWidth != null ? FilterQuality.medium : FilterQuality.high,
        isAntiAlias: true,
        gaplessPlayback: true,
        width: double.infinity,
        height: double.infinity,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded) return child;
          return AnimatedOpacity(
            opacity: frame == null ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOut,
            child: child,
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                right: -emojiSize * 0.35,
                top: -emojiSize * 0.35,
                child: Container(
                  width: emojiSize * 2.1,
                  height: emojiSize * 2.1,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.10),
                  ),
                ),
              ),
              Center(
                child: Text(
                  fallbackEmoji,
                  style: TextStyle(
                    fontSize: emojiSize,
                    shadows: const [
                      Shadow(
                        blurRadius: 18,
                        color: Colors.black54,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class FrostedBadge extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final BorderRadius borderRadius;

  const FrostedBadge({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    this.backgroundColor,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor ?? const Color(0xB80E0D0B),
            borderRadius: borderRadius,
            border: Border.all(
              color: const Color(0x45C89D54),
              width: 0.9,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

class ConservationBadge extends StatelessWidget {
  final ConservationStatus status;
  final AppLang lang;
  final bool compact;

  const ConservationBadge({
    super.key,
    required this.status,
    required this.lang,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = status.color;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 7 : 10,
        vertical: compact ? 3 : 4.5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xCC0F0E0C),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.75), width: 1.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.5,
            height: 6.5,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(
            compact ? status.code : '${status.code} • ${status.label(lang)}',
            style: TextStyle(
              fontSize: compact ? 10 : 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.4,
              color: const Color(0xFFF4EFE6),
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// Editorial Museum Specimen Plate Card — works seamlessly in BOTH
/// Obsidian Basalt Dark Mode and Archival Parchment Light Mode!
class AnimalGridCard extends StatelessWidget {
  final Animal animal;
  final VoidCallback onTap;
  final String? heroPrefix;

  const AnimalGridCard({
    super.key,
    required this.animal,
    required this.onTap,
    this.heroPrefix,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lang = app.lang;
    final palette = AppTheme.paletteOf(context);
    final habitat = WildlifeRepository.habitatOf(animal);
    final isFav = app.isFavorite(animal.id);
    final heroTag = '${heroPrefix ?? 'grid'}_${animal.id}';
    final specCode = WildlifeRepository.specimenCodeOf(animal);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: palette.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: animal.isExtinct
                ? const Color(0xFF8E4A62).withValues(alpha: 0.45)
                : palette.borderSubtle,
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: palette.isDark ? 0.32 : 0.08),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: heroTag,
                    child: WildlifeArtImage(
                      assetPath: animal.imageAsset,
                      fallbackEmoji: animal.emoji,
                      gradientColors: habitat.colors,
                      emojiSize: 52,
                      cacheWidth: 440,
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.22),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.78),
                        ],
                        stops: const [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 7,
                    left: 7,
                    right: 7,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ConservationBadge(
                          status: animal.conservation,
                          lang: lang,
                          compact: true,
                        ),
                        GestureDetector(
                          onTap: () => app.toggleFavorite(animal.id),
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.black.withValues(alpha: 0.50),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.18),
                              ),
                            ),
                            child: Icon(
                              isFav
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                              size: 16,
                              color: isFav
                                  ? AppPalette.basalt.primaryAccent
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 7,
                    left: 9,
                    right: 9,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            animal.isExtinct
                                ? (animal.era?.title(lang) ?? '')
                                : habitat.name(lang),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFE6DFD3),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Museum Brass/Sepia Index Plate Footer
            Container(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 9),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: palette.primaryAccent.withValues(alpha: 0.28),
                    width: 0.8,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    specCode,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 9.5,
                      letterSpacing: 0.9,
                      fontWeight: FontWeight.w800,
                      color: palette.primaryAccent,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    animal.name(lang),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w900,
                      color: palette.textPrimary,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          animal.scientific,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontStyle: FontStyle.italic,
                            color: palette.textSecondary,
                          ),
                        ),
                      ),
                      Text(
                        '${animal.stats.overallScore}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: palette.primaryAccent,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
