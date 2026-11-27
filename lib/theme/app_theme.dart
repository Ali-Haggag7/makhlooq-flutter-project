import 'dart:math' as math;
import 'package:flutter/material.dart';

enum MuseumThemeMode { obsidianBasalt, archivalParchment }

class AppPalette {
  final bool isDark;
  final Color bgDeep;
  final Color bgSurface;
  final Color bgCard;
  final Color bgElevated;
  final Color primaryAccent; // Antique Brass / Burnished Bronze
  final Color secondaryAccent; // Botanical Sage / Deep Moss
  final Color dangerAccent; // Terracotta / Amber Crimson
  final Color textPrimary;
  final Color textSecondary;
  final Color borderSubtle;
  final Color contourLine;

  const AppPalette({
    required this.isDark,
    required this.bgDeep,
    required this.bgSurface,
    required this.bgCard,
    required this.bgElevated,
    required this.primaryAccent,
    required this.secondaryAccent,
    required this.dangerAccent,
    required this.textPrimary,
    required this.textSecondary,
    required this.borderSubtle,
    required this.contourLine,
  });

  /// Default: Warm Museum Obsidian Basalt & Antique Brass
  static const AppPalette basalt = AppPalette(
    isDark: true,
    bgDeep: Color(0xFF0C0B09),
    bgSurface: Color(0xFF151310),
    bgCard: Color(0xFF1B1915),
    bgElevated: Color(0xFF25221C),
    primaryAccent: Color(0xFFC89D54), // Antique Brass
    secondaryAccent: Color(0xFF4F8A6F), // Botanical Specimen Sage
    dangerAccent: Color(0xFFD96B43), // Terracotta Ochre
    textPrimary: Color(0xFFF4EFE6), // Warm Archival Bone
    textSecondary: Color(0xFFA89F91), // Warm Stone Muted
    borderSubtle: Color(0xFF332E25),
    contourLine: Color(0x14C89D54),
  );

  /// Light Mode: Archival Field-Paper Manuscript & Ink
  static const AppPalette parchment = AppPalette(
    isDark: false,
    bgDeep: Color(0xFFF3EDE1), // Authentic Museum Vellum Paper
    bgSurface: Color(0xFFEBE2D1),
    bgCard: Color(0xFFFAF6EE),
    bgElevated: Color(0xFFE4D9C5),
    primaryAccent: Color(0xFF8F621B), // Burnished Bronze Ink
    secondaryAccent: Color(0xFF285943), // Deep Herbarium Green
    dangerAccent: Color(0xFFB54424),
    textPrimary: Color(0xFF1C1914), // Deep Archival Ink
    textSecondary: Color(0xFF635A4C), // Sepia Caption Ink
    borderSubtle: Color(0xFFD4C7B0),
    contourLine: Color(0x148F621B),
  );
}

class AppTheme {
  AppTheme._();

  // Legacy static aliases mapped to Museum Basalt tokens for crisp compatibility
  static const Color bgDeep = Color(0xFF0C0B09);
  static const Color bgSurface = Color(0xFF151310);
  static const Color bgCard = Color(0xFF1B1915);
  static const Color bgElevated = Color(0xFF25221C);
  static const Color emeraldAccent = Color(0xFF4F8A6F);
  static const Color goldAccent = Color(0xFFC89D54);
  static const Color textPrimary = Color(0xFFF4EFE6);
  static const Color textSecondary = Color(0xFFA89F91);

  static AppPalette paletteOf(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? AppPalette.basalt : AppPalette.parchment;
  }

  static ThemeData buildTheme(MuseumThemeMode mode) {
    final p = mode == MuseumThemeMode.obsidianBasalt
        ? AppPalette.basalt
        : AppPalette.parchment;

    final scheme = ColorScheme(
      brightness: p.isDark ? Brightness.dark : Brightness.light,
      primary: p.primaryAccent,
      onPrimary: p.isDark ? const Color(0xFF1A1204) : Colors.white,
      secondary: p.secondaryAccent,
      onSecondary: Colors.white,
      error: p.dangerAccent,
      onError: Colors.white,
      surface: p.bgSurface,
      onSurface: p.textPrimary,
      surfaceContainerHighest: p.bgElevated,
      outline: p.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      fontFamily: 'Cairo',
      scaffoldBackgroundColor: p.bgDeep,
      colorScheme: scheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        foregroundColor: p.textPrimary,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: p.bgCard,
        selectedColor: p.primaryAccent.withValues(alpha: 0.22),
        side: BorderSide(color: p.borderSubtle),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        labelStyle: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: p.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: p.bgCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: p.borderSubtle),
        ),
      ),
      dividerColor: p.borderSubtle,
    );
  }
}

/// Subtle, bespoke topographic elevation lines & archival grid backdrop
/// that gives Wildpedia an unmistakable Naturalist Expedition Atlas feel.
class TopographicBackdrop extends StatelessWidget {
  final Widget child;
  const TopographicBackdrop({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return Stack(
      children: [
        Positioned.fill(
          child: RepaintBoundary(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _TopographicLinesPainter(lineColor: p.contourLine),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _TopographicLinesPainter extends CustomPainter {
  final Color lineColor;
  const _TopographicLinesPainter({required this.lineColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Draw organic topographic elevation contours in upper & lower corners
    for (int ring = 1; ring <= 6; ring++) {
      final r = ring * 46.0;
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * 0.92, size.height * 0.08),
          width: r * 2.3,
          height: r * 1.5,
        ),
        paint,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * 0.06, size.height * 0.72),
          width: r * 2.1,
          height: r * 1.6,
        ),
        paint,
      );
    }

    // Subtle compass meridian tick line on margin
    final tickPaint = Paint()
      ..color = lineColor.withValues(alpha: 0.06)
      ..strokeWidth = 0.8;
    final x = size.width - 10;
    for (double y = 60; y < math.min(size.height, 600); y += 18) {
      canvas.drawLine(Offset(x - 4, y), Offset(x, y), tickPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TopographicLinesPainter oldDelegate) =>
      oldDelegate.lineColor != lineColor;
}
