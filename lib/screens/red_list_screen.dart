import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/wildlife_widgets.dart';
import 'animal_detail_screen.dart';

class RedListScreen extends StatefulWidget {
  const RedListScreen({super.key});

  @override
  State<RedListScreen> createState() => _RedListScreenState();
}

class _RedListScreenState extends State<RedListScreen> {
  ConservationStatus _selected = ConservationStatus.en;

  @override
  Widget build(BuildContext context) {
    final lang = AppScope.of(context).lang;
    final counts = {
      for (final s in ConservationStatus.values)
        s: WildlifeRepository.byConservation(s).length,
    };
    final total = WildlifeRepository.animals.length;
    final threatenedTotal = WildlifeRepository.threatenedSpecies.length;
    final list = WildlifeRepository.byConservation(_selected);

    final p = AppTheme.paletteOf(context);
    return Scaffold(
      backgroundColor: p.bgDeep,
      appBar: AppBar(
        title: Text(
          lang.tr(
            'المرصد العالمي للانقراض (IUCN)',
            'IUCN Red List Observatory',
          ),
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
        ),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Analytics Donut Card
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.paletteOf(context).bgCard,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 118,
                          height: 118,
                          child: CustomPaint(
                            painter: _ConservationDonutPainter(counts: counts),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '$threatenedTotal',
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFFF97316),
                                    ),
                                  ),
                                  Text(
                                    lang.tr('في دائرة الخطر', 'At Risk'),
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppTheme.paletteOf(context).textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lang.tr(
                                  'مؤشر التنوع الحيوي العالمي',
                                  'Global Biodiversity Index',
                                ),
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 6),
                              for (final s
                                  in ConservationStatus.values.reversed)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 9,
                                        height: 9,
                                        decoration: BoxDecoration(
                                          color: s.color,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          '${s.code} • ${s.label(lang)}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            color: AppTheme.paletteOf(context).textSecondary,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '${counts[s]} (${(((counts[s] ?? 0) / total) * 100).round()}%)',
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Status Filter Selector
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final s in ConservationStatus.values.reversed) ...[
                          ChoiceChip(
                            selected: _selected == s,
                            selectedColor: s.color.withValues(alpha: 0.26),
                            label: Text(
                              '${s.code} • ${s.label(lang)} (${counts[s]})',
                            ),
                            onSelected: (_) => setState(() => _selected = s),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Explanation Banner
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _selected.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: _selected.color.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.shield_rounded, color: _selected.color),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _selected.threatExplanation(lang),
                            style: const TextStyle(
                              fontSize: 13,
                              height: 1.45,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 36),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 230,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final animal = list[index];
                final heroTag = 'red_${animal.id}';
                return AnimalGridCard(
                  animal: animal,
                  heroPrefix: 'red',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => AnimalDetailScreen(
                          animal: animal,
                          heroTag: heroTag,
                        ),
                      ),
                    );
                  },
                );
              }, childCount: list.length),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConservationDonutPainter extends CustomPainter {
  final Map<ConservationStatus, int> counts;
  const _ConservationDonutPainter({required this.counts});

  @override
  void paint(Canvas canvas, Size size) {
    final total = counts.values.fold<int>(0, (a, b) => a + b);
    if (total == 0) return;
    final rect = Offset.zero & size;
    const stroke = 13.0;
    final insetRect = rect.deflate(stroke / 2);
    double startAngle = -math.pi / 2;

    for (final s in ConservationStatus.values.reversed) {
      final c = counts[s] ?? 0;
      if (c == 0) continue;
      final sweep = (c / total) * 2 * math.pi;
      final paint = Paint()
        ..color = s.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(insetRect, startAngle, sweep - 0.04, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _ConservationDonutPainter oldDelegate) => false;
}
