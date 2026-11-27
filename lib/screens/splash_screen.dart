import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import 'home_shell.dart';

/// Out-of-this-galaxy Cinematic Museum Opening Sequence for مَخلوق (Makhlooq).
/// Pure 60fps CustomPainter astrolabe geometry + sculpted crest shimmer + staggered reveal.
class MakhlooqSplashScreen extends StatefulWidget {
  const MakhlooqSplashScreen({super.key});

  @override
  State<MakhlooqSplashScreen> createState() => _MakhlooqSplashScreenState();
}

class _MakhlooqSplashScreenState extends State<MakhlooqSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2350),
    )..forward();

    _ctrl.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _enterMuseum();
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _enterMuseum() {
    if (_navigated || !mounted) return;
    _navigated = true;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 520),
        pageBuilder: (_, _, _) => const HomeShell(),
        transitionsBuilder: (_, anim, _, child) {
          final fade = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
          final scale = Tween<double>(begin: 1.035, end: 1.0).animate(fade);
          return FadeTransition(
            opacity: fade,
            child: ScaleTransition(scale: scale, child: child),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = AppScope.of(context).lang;
    const bgBasalt = Color(0xFF0C0B09);
    const antiqueBrass = Color(0xFFC89D54);
    const brightGold = Color(0xFFF3D59B);
    const sageGlow = Color(0xFF4F8A6F);

    final crestScale = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.08, 0.56, curve: Curves.easeOutBack),
    );
    final crestOpacity = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.06, 0.42, curve: Curves.easeOut),
    );
    final titleReveal = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.36, 0.72, curve: Curves.easeOutCubic),
    );
    final verseReveal = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.54, 0.88, curve: Curves.easeOutCubic),
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _enterMuseum,
      child: Scaffold(
        backgroundColor: bgBasalt,
        body: Stack(
          fit: StackFit.expand,
          children: [
            // 1. Live Animated Celestial Astrolabe & Topographic Field Canvas
            RepaintBoundary(
              child: AnimatedBuilder(
                animation: _ctrl,
                builder: (_, _) => CustomPaint(
                  painter: _AstrolabeLaunchPainter(
                    progress: _ctrl.value,
                    brass: antiqueBrass,
                    sage: sageGlow,
                  ),
                ),
              ),
            ),

            // 2. Centered Museum Monolith Presentation
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Pure Floating Sculpted Emblem with Alpha-Masked Liquid Gold Shimmer!
                      FadeTransition(
                        opacity: crestOpacity,
                        child: ScaleTransition(
                          scale: Tween<double>(begin: 0.78, end: 1.0)
                              .animate(crestScale),
                          child: AnimatedBuilder(
                            animation: _ctrl,
                            builder: (_, child) {
                              final sweep = ((_ctrl.value - 0.25) / 0.55)
                                  .clamp(-0.4, 1.4);
                              return Container(
                                width: 168,
                                height: 168,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: antiqueBrass.withValues(
                                        alpha: 0.24 * crestOpacity.value,
                                      ),
                                      blurRadius: 52,
                                      spreadRadius: 2,
                                    ),
                                    BoxShadow(
                                      color: sageGlow.withValues(
                                        alpha: 0.14 * crestOpacity.value,
                                      ),
                                      blurRadius: 72,
                                      spreadRadius: 4,
                                    ),
                                  ],
                                ),
                                child: ShaderMask(
                                  blendMode: BlendMode.srcATop,
                                  shaderCallback: (bounds) {
                                    return LinearGradient(
                                      begin:
                                          Alignment(-1.6 + sweep * 2.4, -1.0),
                                      end: Alignment(-0.4 + sweep * 2.4, 1.0),
                                      colors: [
                                        Colors.white.withValues(alpha: 0.0),
                                        brightGold.withValues(alpha: 0.34),
                                        Colors.white.withValues(alpha: 0.0),
                                      ],
                                      stops: const [0.0, 0.5, 1.0],
                                    ).createShader(bounds);
                                  },
                                  child: child!,
                                ),
                              );
                            },
                            child: Image.asset(
                              'assets/branding/makhlooq_emblem_transparent.png',
                              fit: BoxFit.contain,
                              filterQuality: FilterQuality.high,
                              isAntiAlias: true,
                              errorBuilder: (_, _, _) => const Center(
                                child: Icon(
                                  Icons.explore_rounded,
                                  size: 72,
                                  color: antiqueBrass,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Majestic Brand Wordmark: مَخلوق
                      AnimatedBuilder(
                        animation: titleReveal,
                        builder: (_, child) => Opacity(
                          opacity: titleReveal.value,
                          child: Transform.translate(
                            offset: Offset(0, 18 * (1 - titleReveal.value)),
                            child: child,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              lang.tr('مَخلوق', 'MAKHLOOQ'),
                              style: TextStyle(
                                fontSize: lang.isAr ? 42 : 34,
                                fontWeight: FontWeight.w900,
                                letterSpacing: lang.isAr ? 0.5 : 6.0,
                                color: const Color(0xFFF4EFE6),
                                height: 1.1,
                                shadows: const [
                                  Shadow(
                                    color: Color(0x55C89D54),
                                    blurRadius: 24,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            // Delicate Brass Hairline Ornament
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 44,
                                  height: 1,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.transparent,
                                        antiqueBrass.withValues(alpha: 0.8),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  width: 6,
                                  height: 6,
                                  transform: Matrix4.rotationZ(math.pi / 4),
                                  transformAlignment: Alignment.center,
                                  decoration: const BoxDecoration(
                                    color: antiqueBrass,
                                  ),
                                ),
                                Container(
                                  width: 44,
                                  height: 1,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        antiqueBrass.withValues(alpha: 0.8),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Quranic Motto & Archive Signature
                      AnimatedBuilder(
                        animation: verseReveal,
                        builder: (_, child) => Opacity(
                          opacity: verseReveal.value,
                          child: Transform.translate(
                            offset: Offset(0, 12 * (1 - verseReveal.value)),
                            child: child,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              lang.tr(
                                '« أَعْطَىٰ كُلَّ شَيْءٍ خَلْقَهُ ثُمَّ هَدَىٰ »',
                                '“Gave each thing its form and then guided it”',
                              ),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: brightGold,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              lang.tr(
                                'موسوعة بديع الخلق العالمية • 200 كائن موثق',
                                'GLOBAL NATURAL HISTORY ARCHIVE • 200 SPECIES',
                              ),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                letterSpacing: lang.isAr ? 0.2 : 2.0,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFFA89F91),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 3. Subtle Bottom Brass Progress Hairline
            Positioned(
              left: 0,
              right: 0,
              bottom: 34,
              child: Center(
                child: SizedBox(
                  width: 112,
                  child: AnimatedBuilder(
                    animation: _ctrl,
                    builder: (_, _) => ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: _ctrl.value,
                        minHeight: 2.4,
                        backgroundColor: Colors.white.withValues(alpha: 0.08),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(antiqueBrass),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AstrolabeLaunchPainter extends CustomPainter {
  final double progress;
  final Color brass;
  final Color sage;

  const _AstrolabeLaunchPainter({
    required this.progress,
    required this.brass,
    required this.sage,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.43);
    final maxR = math.min(size.width, size.height) * 0.48;

    // Warm deep radial basalt-brass aura
    final auraPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          brass.withValues(alpha: 0.14 * progress.clamp(0.2, 1.0)),
          sage.withValues(alpha: 0.05 * progress.clamp(0.2, 1.0)),
          Colors.transparent,
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: maxR * 1.35));
    canvas.drawCircle(center, maxR * 1.35, auraPaint);

    // Rotating Astrolabe Meridian Rings drawing smoothly
    final ringPaint = Paint()
      ..color = brass.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final sweepAngle = (progress * 1.45).clamp(0.0, 1.0) * math.pi * 2;
    final rot = progress * 0.35;

    for (final factor in [0.58, 0.80, 1.04]) {
      final r = maxR * factor;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: r),
        -math.pi / 2 + rot * (factor > 0.8 ? -1 : 1),
        sweepAngle,
        false,
        ringPaint,
      );
    }

    // Precision Astrolabe Degree Tick Marks around outer ring
    final tickR = maxR * 0.80;
    final tickPaint = Paint()
      ..color = brass.withValues(alpha: 0.22 * progress.clamp(0.0, 1.0))
      ..strokeWidth = 1.0;
    for (int i = 0; i < 48; i++) {
      final a = (i / 48.0) * math.pi * 2 + rot;
      final len = (i % 6 == 0) ? 9.0 : 4.0;
      final p1 = Offset(
          center.dx + (tickR - len) * math.cos(a),
          center.dy + (tickR - len) * math.sin(a));
      final p2 = Offset(
          center.dx + tickR * math.cos(a),
          center.dy + tickR * math.sin(a));
      canvas.drawLine(p1, p2, tickPaint);
    }

    // Subtle rising golden motes
    final motePaint = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < 18; i++) {
      final seed = (i * 73.17) % 1.0;
      final x = size.width * ((i * 0.17 + 0.08) % 0.92 + 0.04);
      final baseY = size.height * ((i * 0.23 + 0.15) % 0.85 + 0.08);
      final y = baseY - progress * (26 + seed * 34);
      final alpha = (math.sin((progress + seed) * math.pi).clamp(0.0, 1.0)) *
          0.35;
      motePaint.color = (i % 3 == 0 ? sage : brass).withValues(alpha: alpha);
      canvas.drawCircle(Offset(x, y), 1.4 + seed * 1.4, motePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _AstrolabeLaunchPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

