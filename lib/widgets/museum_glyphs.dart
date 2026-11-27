import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Bespoke custom-drawn vector Ammonite Fossil Spiral icon (replaces generic emojis!)
class AmmoniteFossilGlyph extends StatelessWidget {
  final double size;
  final Color? color;

  const AmmoniteFossilGlyph({super.key, this.size = 24, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppTheme.paletteOf(context).primaryAccent;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _AmmonitePainter(color: c)),
    );
  }
}

class _AmmonitePainter extends CustomPainter {
  final Color color;
  const _AmmonitePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.52);
    final maxR = math.min(size.width, size.height) * 0.44;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.shortestSide * 0.08
      ..strokeCap = StrokeCap.round;

    final path = Path();
    const turns = 2.65;
    const steps = 65;
    for (int i = 0; i <= steps; i++) {
      final t = i / steps;
      final angle = t * turns * 2 * math.pi;
      final r = maxR * math.pow(t, 0.85);
      final pt = Offset(
        center.dx + r * math.cos(angle),
        center.dy + r * math.sin(angle),
      );
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    canvas.drawPath(path, stroke);

    // Septa chamber ribs along outer whorl
    final ribPaint = Paint()
      ..color = color.withValues(alpha: 0.55)
      ..strokeWidth = size.shortestSide * 0.05;
    for (int i = 18; i <= steps; i += 6) {
      final t = i / steps;
      final angle = t * turns * 2 * math.pi;
      final rOuter = maxR * math.pow(t, 0.85);
      final rInner = rOuter * 0.62;
      canvas.drawLine(
        Offset(
          center.dx + rInner * math.cos(angle),
          center.dy + rInner * math.sin(angle),
        ),
        Offset(
          center.dx + rOuter * math.cos(angle),
          center.dy + rOuter * math.sin(angle),
        ),
        ribPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AmmonitePainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Bespoke Explorer Compass Rose vector mark (replaces generic globe emoji!)
class CompassRoseGlyph extends StatelessWidget {
  final double size;
  final Color? color;

  const CompassRoseGlyph({super.key, this.size = 24, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppTheme.paletteOf(context).primaryAccent;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _CompassPainter(color: c)),
    );
  }
}

class _CompassPainter extends CustomPainter {
  final Color color;
  const _CompassPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.44;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = color.withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );

    final star = Path()
      ..moveTo(c.dx, c.dy - r)
      ..lineTo(c.dx + r * 0.22, c.dy - r * 0.22)
      ..lineTo(c.dx + r, c.dy)
      ..lineTo(c.dx + r * 0.22, c.dy + r * 0.22)
      ..lineTo(c.dx, c.dy + r)
      ..lineTo(c.dx - r * 0.22, c.dy + r * 0.22)
      ..lineTo(c.dx - r, c.dy)
      ..lineTo(c.dx - r * 0.22, c.dy - r * 0.22)
      ..close();

    canvas.drawPath(star, Paint()..color = color);
    canvas.drawCircle(c, r * 0.14, Paint()..color = AppTheme.bgDeep);
  }

  @override
  bool shouldRepaint(covariant _CompassPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Museum Catalogue Plate Tag (e.g. "PLATE أ¢â€‍â€“ 014 أ¢â‚¬آ¢ ARCHIVE")
class SpecimenPlateTag extends StatelessWidget {
  final String code;
  final Color? accent;

  const SpecimenPlateTag({super.key, required this.code, this.accent});

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    final c = accent ?? p.primaryAccent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.12),
        border: Border.all(color: c.withValues(alpha: 0.45), width: 0.9),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        code,
        style: TextStyle(
          fontSize: 10,
          letterSpacing: 1.1,
          fontWeight: FontWeight.w800,
          color: c,
        ),
      ),
    );
  }
}

enum TrackSpecimenKind {
  felineRetractable, // Lion, Leopard, Sand Cat (no claw marks!)
  canidClawed, // Wolf, Cheetah, Fox, Hyena (visible claw tips!)
  clovenHoof, // Oryx, Camel, Ibex, Moose
  theropodDino, // T. rex, Spinosaurus, Cassowary, Ostrich (3-toed!)
  desertSidewinder, // Horned Viper S-wave sand ribbon
  bearPlantigrade, // Grizzly & Polar Bear 5-claw broad pad
}

/// Custom-painted life-proportion anatomical footprint plate for Field Tracking!
class AnatomicalTrackPlate extends StatelessWidget {
  final TrackSpecimenKind kind;
  final Color color;
  final double height;

  const AnatomicalTrackPlate({
    super.key,
    required this.kind,
    required this.color,
    this.height = 120,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: p.bgDeep,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: p.borderSubtle),
      ),
      child: CustomPaint(
        painter: _TrackPainter(kind: kind, color: color),
      ),
    );
  }
}

class _TrackPainter extends CustomPainter {
  final TrackSpecimenKind kind;
  final Color color;

  const _TrackPainter({required this.kind, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final s = math.min(size.width, size.height) / 110.0;
    final fill = Paint()
      ..color = color.withValues(alpha: 0.82)
      ..style = PaintingStyle.fill;
    final guide = Paint()
      ..color = color.withValues(alpha: 0.14)
      ..strokeWidth = 1;

    // Crosshair measurement ticks
    canvas.drawLine(Offset(cx - 46 * s, cy), Offset(cx + 46 * s, cy), guide);
    canvas.drawLine(Offset(cx, cy - 46 * s), Offset(cx, cy + 46 * s), guide);

    switch (kind) {
      case TrackSpecimenKind.felineRetractable:
        // Broad 3-lobed heel pad + 4 asymmetrical toes, ZERO claw marks
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(cx, cy + 14 * s),
            width: 38 * s,
            height: 26 * s,
          ),
          fill,
        );
        for (final off in const [
          Offset(-20, -6),
          Offset(-7, -18),
          Offset(8, -18),
          Offset(20, -6),
        ]) {
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(cx + off.dx * s, cy + off.dy * s),
              width: 11 * s,
              height: 16 * s,
            ),
            fill,
          );
        }
      case TrackSpecimenKind.canidClawed:
        // Triangular heel pad + 4 oval toes + 4 sharp nail pricks ahead!
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(cx, cy + 16 * s),
            width: 30 * s,
            height: 22 * s,
          ),
          fill,
        );
        for (final off in const [
          Offset(-18, -4),
          Offset(-6, -15),
          Offset(6, -15),
          Offset(18, -4),
        ]) {
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(cx + off.dx * s, cy + off.dy * s),
              width: 10 * s,
              height: 15 * s,
            ),
            fill,
          );
          // Distinct claw point!
          final claw = Path()
            ..moveTo(cx + off.dx * s, cy + (off.dy - 14) * s)
            ..lineTo(cx + (off.dx - 2.5) * s, cy + (off.dy - 8.5) * s)
            ..lineTo(cx + (off.dx + 2.5) * s, cy + (off.dy - 8.5) * s)
            ..close();
          canvas.drawPath(claw, fill);
        }
      case TrackSpecimenKind.clovenHoof:
        // Paired symmetrical crescent hooves
        final leftHoof = Path()
          ..moveTo(cx - 3 * s, cy - 28 * s)
          ..quadraticBezierTo(cx - 26 * s, cy - 4 * s, cx - 14 * s, cy + 28 * s)
          ..quadraticBezierTo(cx - 3 * s, cy + 24 * s, cx - 3 * s, cy - 28 * s);
        final rightHoof = Path()
          ..moveTo(cx + 3 * s, cy - 28 * s)
          ..quadraticBezierTo(cx + 26 * s, cy - 4 * s, cx + 14 * s, cy + 28 * s)
          ..quadraticBezierTo(cx + 3 * s, cy + 24 * s, cx + 3 * s, cy - 28 * s);
        canvas.drawPath(leftHoof, fill);
        canvas.drawPath(rightHoof, fill);
      case TrackSpecimenKind.theropodDino:
        // Classic 3-toed tridactyl dinosaur / giant bird talon print!
        final dino = Path()
          ..moveTo(cx, cy + 32 * s)
          ..lineTo(cx - 10 * s, cy + 12 * s)
          ..lineTo(cx - 32 * s, cy - 16 * s)
          ..lineTo(cx - 12 * s, cy - 4 * s)
          ..lineTo(cx, cy - 36 * s)
          ..lineTo(cx + 12 * s, cy - 4 * s)
          ..lineTo(cx + 32 * s, cy - 16 * s)
          ..lineTo(cx + 10 * s, cy + 12 * s)
          ..close();
        canvas.drawPath(dino, fill);
      case TrackSpecimenKind.desertSidewinder:
        // Parallel diagonal J-shaped sand furrows of Cerastes horned viper!
        final furrow = Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5.5 * s
          ..strokeCap = StrokeCap.round;
        for (int i = -1; i <= 1; i++) {
          final dx = i * 26.0 * s;
          final p = Path()
            ..moveTo(cx + dx - 18 * s, cy + 24 * s)
            ..quadraticBezierTo(
              cx + dx,
              cy - 6 * s,
              cx + dx + 16 * s,
              cy - 24 * s,
            )
            ..lineTo(cx + dx + 22 * s, cy - 19 * s);
          canvas.drawPath(p, furrow);
        }
      case TrackSpecimenKind.bearPlantigrade:
        // Broad human-like sole + 5 front toes + 5 long curved claws
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(cx, cy + 14 * s),
              width: 46 * s,
              height: 26 * s,
            ),
            Radius.circular(12 * s),
          ),
          fill,
        );
        for (int i = -2; i <= 2; i++) {
          final tx = cx + i * 11.0 * s;
          final ty = cy - (10 - i.abs() * 2) * s;
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(tx, ty),
              width: 8.5 * s,
              height: 12 * s,
            ),
            fill,
          );
          canvas.drawLine(
            Offset(tx, ty - 7 * s),
            Offset(tx, ty - 14 * s),
            Paint()
              ..color = color
              ..strokeWidth = 2.5 * s
              ..strokeCap = StrokeCap.round,
          );
        }
    }
  }

  @override
  bool shouldRepaint(covariant _TrackPainter oldDelegate) =>
      oldDelegate.kind != kind || oldDelegate.color != color;
}
