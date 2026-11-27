import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/wildlife_models.dart';
import '../theme/app_theme.dart';

class HumanScaleVisualizer extends StatelessWidget {
  final Animal animal;
  final double animalLengthMeters;
  final AppLang lang;
  final Color accentColor;

  const HumanScaleVisualizer({
    super.key,
    required this.animal,
    required this.animalLengthMeters,
    required this.lang,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    final bool microscopic = animalLengthMeters < 0.01;
    final bool microMode = animalLengthMeters < 0.22;
    final double refMeters = microscopic ? 0.01 : (microMode ? 0.18 : 1.75);
    final String refTitle = microscopic
        ? lang.tr('رأس دبوس / ظفر (10 ملم)', 'Fingernail (10 mm)')
        : (microMode
            ? lang.tr('كف يد إنسان', 'Human Hand')
            : lang.tr('إنسان بالغ', 'Adult Human'));
    final String refDim = microscopic
        ? lang.tr('10 ملم', '10 mm')
        : (microMode
            ? lang.tr('18 سم', '18 cm')
            : lang.tr('1.75 متر', '1.75 m'));

    final double maxVal = math.max(refMeters, animalLengthMeters);
    final double refRatio = (refMeters / maxVal).clamp(0.08, 1.0);
    final double animalRatio = (animalLengthMeters / maxVal).clamp(0.08, 1.0);

    final String ratioSentence;
    if (animalLengthMeters >= 1.75) {
      final mult = (animalLengthMeters / 1.75).toStringAsFixed(1);
      ratioSentence = lang.tr(
        'يعادل $mult ضعف طول الإنسان البالغ تقريباً!',
        'Roughly ${mult}x the scale of an adult human!',
      );
    } else if (microscopic) {
      final mm = (animalLengthMeters * 1000).toStringAsFixed(1);
      ratioSentence = lang.tr(
        'وضع المجهر العلمي: طوله $mm ملم فقط مقارنةً بظفر الإنسان (10 ملم)',
        'Microscope Scale: Only $mm mm compared to a human fingernail (10 mm)',
      );
    } else if (microMode) {
      final cm = (animalLengthMeters * 100).toStringAsFixed(1);
      ratioSentence = lang.tr(
        'وضع العدسة المكبرة: طوله حوالي $cm سم مقارنةً بكف اليد',
        'Macro Scale: ~$cm cm compared to a human palm',
      );
    } else {
      final pct = ((animalLengthMeters / 1.75) * 100).round();
      ratioSentence = lang.tr(
        'يبلغ نحو $pct% من طول الإنسان البالغ',
        'Measures about $pct% of adult human height',
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                microscopic
                    ? Icons.biotech_rounded
                    : (microMode
                        ? Icons.back_hand_rounded
                        : Icons.accessibility_new_rounded),
                size: 18,
                color: accentColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  ratioSentence,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: accentColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 146,
            width: double.infinity,
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _BlueprintGridPainter(
                  color: accentColor,
                  bg: p.bgDeep,
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        flex: 4,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: FractionallySizedBox(
                            heightFactor: refRatio,
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: Icon(
                                microscopic
                                    ? Icons.fingerprint_rounded
                                    : (microMode
                                        ? Icons.back_hand_rounded
                                        : Icons.accessibility_new_rounded),
                                size: 100,
                                color: p.textSecondary.withValues(alpha: 0.65),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 6,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: FractionallySizedBox(
                            heightFactor: animalRatio,
                            widthFactor: animalRatio.clamp(0.32, 1.0),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    accentColor.withValues(alpha: 0.35),
                                    accentColor.withValues(alpha: 0.14),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: accentColor.withValues(alpha: 0.72),
                                  width: 1.5,
                                ),
                              ),
                              child: Center(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Padding(
                                    padding: const EdgeInsets.all(6),
                                    child: Icon(
                                      animal.category.icon,
                                      size: 46,
                                      color: accentColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Clear, Non-Truncated Side-by-Side Dimension Cards (Zero '...' cutoff!)
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: p.bgSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: p.borderSubtle),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        refTitle,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: p.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        refDim,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                          color: p.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 6,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.11),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: accentColor.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        animal.name(lang),
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: accentColor,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        animal.size(lang),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                          color: p.textPrimary,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BlueprintGridPainter extends CustomPainter {
  final Color color;
  final Color bg;
  const _BlueprintGridPainter({required this.color, required this.bg});

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..color = bg
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(12)),
      bgPaint,
    );

    final gridPaint = Paint()
      ..color = color.withValues(alpha: 0.12)
      ..strokeWidth = 1;
    const step = 22.0;
    for (double x = step; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _BlueprintGridPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.bg != bg;
}

class WildlifeRadarChart extends StatelessWidget {
  final AnimalStats primary;
  final AnimalStats? secondary;
  final Color primaryColor;
  final Color secondaryColor;
  final AppLang lang;
  final double size;

  const WildlifeRadarChart({
    super.key,
    required this.primary,
    this.secondary,
    this.primaryColor = AppTheme.goldAccent,
    this.secondaryColor = AppTheme.emeraldAccent,
    required this.lang,
    this.size = 210,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    final labels = [
      lang.tr('السرعة', 'Speed'),
      lang.tr('القوة', 'Power'),
      lang.tr('التخفي', 'Stealth'),
      lang.tr('الذكاء', 'Intel'),
      lang.tr('العمر', 'Longevity'),
    ];
    return SizedBox(
      height: size,
      width: double.infinity,
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _RadarPainter(
            primary: _toNormalized(primary),
            secondary: secondary == null ? null : _toNormalized(secondary!),
            primaryColor: primaryColor,
            secondaryColor: secondaryColor,
            webColor: p.borderSubtle,
            labelColor: p.textSecondary,
            labels: labels,
          ),
        ),
      ),
    );
  }

  List<double> _toNormalized(AnimalStats s) {
    final longevityScore = (s.avgLifespanYears / 80.0).clamp(0.12, 1.0);
    return [
      (s.speed / 100.0).clamp(0.08, 1.0),
      (s.power / 100.0).clamp(0.08, 1.0),
      (s.stealth / 100.0).clamp(0.08, 1.0),
      (s.intelligence / 100.0).clamp(0.08, 1.0),
      longevityScore,
    ];
  }
}

class _RadarPainter extends CustomPainter {
  final List<double> primary;
  final List<double>? secondary;
  final Color primaryColor;
  final Color secondaryColor;
  final Color webColor;
  final Color labelColor;
  final List<String> labels;

  const _RadarPainter({
    required this.primary,
    this.secondary,
    required this.primaryColor,
    required this.secondaryColor,
    required this.webColor,
    required this.labelColor,
    required this.labels,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 + 4);
    final radius = math.min(size.width, size.height) * 0.34;
    final count = labels.length;

    final webPaint = Paint()
      ..color = webColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int ring = 1; ring <= 4; ring++) {
      final r = radius * (ring / 4);
      final path = Path();
      for (int i = 0; i < count; i++) {
        final angle = -math.pi / 2 + (2 * math.pi * i / count);
        final pt = Offset(
            center.dx + r * math.cos(angle), center.dy + r * math.sin(angle));
        if (i == 0) {
          path.moveTo(pt.dx, pt.dy);
        } else {
          path.lineTo(pt.dx, pt.dy);
        }
      }
      path.close();
      canvas.drawPath(path, webPaint);
    }

    for (int i = 0; i < count; i++) {
      final angle = -math.pi / 2 + (2 * math.pi * i / count);
      final end = Offset(center.dx + radius * math.cos(angle),
          center.dy + radius * math.sin(angle));
      canvas.drawLine(center, end, webPaint);

      final labelOffset = Offset(
        center.dx + (radius + 22) * math.cos(angle),
        center.dy + (radius + 18) * math.sin(angle),
      );
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: labelColor,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(labelOffset.dx - tp.width / 2, labelOffset.dy - tp.height / 2),
      );
    }

    void drawDataPolygon(List<double> vals, Color color) {
      final path = Path();
      final points = <Offset>[];
      for (int i = 0; i < count; i++) {
        final angle = -math.pi / 2 + (2 * math.pi * i / count);
        final r = radius * vals[i];
        final pt = Offset(
            center.dx + r * math.cos(angle), center.dy + r * math.sin(angle));
        points.add(pt);
        if (i == 0) {
          path.moveTo(pt.dx, pt.dy);
        } else {
          path.lineTo(pt.dx, pt.dy);
        }
      }
      path.close();
      canvas.drawPath(
        path,
        Paint()
          ..color = color.withValues(alpha: 0.24)
          ..style = PaintingStyle.fill,
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2,
      );
      for (final pt in points) {
        canvas.drawCircle(pt, 3.5, Paint()..color = color);
      }
    }

    if (secondary != null) {
      drawDataPolygon(secondary!, secondaryColor);
    }
    drawDataPolygon(primary, primaryColor);
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.secondaryColor != secondaryColor ||
      oldDelegate.webColor != webColor ||
      oldDelegate.labelColor != labelColor ||
      oldDelegate.primary.toString() != primary.toString() ||
      oldDelegate.secondary.toString() != secondary.toString();
}
