import 'package:flutter/material.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/wildlife_widgets.dart';
import 'animal_detail_screen.dart';
import 'habitat_detail_screen.dart';

class WorldMapScreen extends StatefulWidget {
  const WorldMapScreen({super.key});

  @override
  State<WorldMapScreen> createState() => _WorldMapScreenState();
}

class _WorldMapScreenState extends State<WorldMapScreen> {
  String _selectedHabitatId = 'desert';
  bool _showFoodWeb = false;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lang = app.lang;
    final selectedHabitat =
        WildlifeRepository.habitatById(_selectedHabitatId) ??
        WildlifeRepository.habitats.first;
    final species = WildlifeRepository.byHabitat(selectedHabitat.id);

    final apexList = species
        .where((a) => WildlifeRepository.trophicRoleOf(a) == TrophicRole.apex)
        .toList();
    final hunterList = species
        .where((a) => WildlifeRepository.trophicRoleOf(a) == TrophicRole.hunter)
        .toList();
    final baseList = species
        .where(
          (a) =>
              WildlifeRepository.trophicRoleOf(a) ==
              TrophicRole.herbivoreEngineer,
        )
        .toList();

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.public_rounded,
                        color: AppTheme.emeraldAccent,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          lang.tr(
                            'خريطة الكوكب والسلسلة الغذائية',
                            'Interactive World Biomes & Food Web',
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    lang.tr(
                      'اضغط على أي موطن جغرافي فوق الخريطة لاستكشاف مناخه وهرم الطاقة الحيوي فيه',
                      'Tap any global biome pin on the map to inspect its climate & trophic pyramid',
                    ),
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.paletteOf(context).textSecondary,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Interactive World Map Canvas with Tappable Pins
                  Container(
                    height: 235,
                    decoration: BoxDecoration(
                      color: const Color(0xFF081512),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: AppTheme.emeraldAccent.withValues(alpha: 0.30),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final w = constraints.maxWidth;
                        final h = constraints.maxHeight;
                        return Stack(
                          children: [
                            Positioned.fill(
                              child: CustomPaint(
                                painter: _WorldContinentsPainter(),
                              ),
                            ),
                            for (final hab in WildlifeRepository.habitats)
                              Positioned(
                                left: (hab.mapX * w - 20).clamp(4.0, w - 44),
                                top: (hab.mapY * h - 20).clamp(4.0, h - 44),
                                child: GestureDetector(
                                  onTap: () => setState(
                                    () => _selectedHabitatId = hab.id,
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 220),
                                    width: hab.id == selectedHabitat.id
                                        ? 42
                                        : 32,
                                    height: hab.id == selectedHabitat.id
                                        ? 42
                                        : 32,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        colors: hab.colors,
                                      ),
                                      border: Border.all(
                                        color: hab.id == selectedHabitat.id
                                            ? Colors.white
                                            : Colors.white54,
                                        width: hab.id == selectedHabitat.id
                                            ? 2.5
                                            : 1.2,
                                      ),
                                      boxShadow: [
                                        if (hab.id == selectedHabitat.id)
                                          BoxShadow(
                                            color: hab.colors.last.withValues(
                                              alpha: 0.8,
                                            ),
                                            blurRadius: 16,
                                            spreadRadius: 2,
                                          ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Text(
                                        hab.emoji,
                                        style: TextStyle(
                                          fontSize: hab.id == selectedHabitat.id
                                              ? 19
                                              : 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            Positioned(
                              left: 10,
                              bottom: 8,
                              child: FrostedBadge(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                child: Text(
                                  lang.tr(
                                    '${WildlifeRepository.habitats.length} أقاليم بيئية • ${WildlifeRepository.animals.length} نوعاً',
                                    '${WildlifeRepository.habitats.length} Global Biomes • ${WildlifeRepository.animals.length} Species',
                                  ),
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Quick Horizontal Biome Selector Pills
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final hab in WildlifeRepository.habitats) ...[
                          ChoiceChip(
                            selected: hab.id == selectedHabitat.id,
                            label: Text('${hab.emoji} ${hab.name(lang)}'),
                            onSelected: (_) =>
                                setState(() => _selectedHabitatId = hab.id),
                          ),
                          const SizedBox(width: 7),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Selected Biome Spotlight Card
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.paletteOf(context).bgCard,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: selectedHabitat.colors.last.withValues(
                          alpha: 0.35,
                        ),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 135,
                          width: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              WildlifeArtImage(
                                assetPath: selectedHabitat.imageAsset,
                                fallbackEmoji: selectedHabitat.emoji,
                                gradientColors: selectedHabitat.colors,
                                emojiSize: 64,
                              ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withValues(alpha: 0.2),
                                      Colors.black.withValues(alpha: 0.85),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 10,
                                left: 12,
                                right: 12,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    FrostedBadge(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.thermostat_rounded,
                                              size: 13,
                                              color: Color(0xFFC89D54)),
                                          const SizedBox(width: 4),
                                          Text(
                                            selectedHabitat.tempRange,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w800,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (selectedHabitat
                                        .areaStat(lang)
                                        .isNotEmpty)
                                      FrostedBadge(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.straighten_rounded,
                                                size: 13,
                                                color: Color(0xFFC89D54)),
                                            const SizedBox(width: 4),
                                            Text(
                                              selectedHabitat.areaStat(lang),
                                              style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w800,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Positioned(
                                left: 14,
                                right: 14,
                                bottom: 12,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${selectedHabitat.emoji} ${selectedHabitat.name(lang)}',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white,
                                            ),
                                          ),
                                          Text(
                                            selectedHabitat.region(lang),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              color: Colors.white70,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    FilledButton.tonalIcon(
                                      onPressed: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) => HabitatDetailScreen(
                                              habitat: selectedHabitat,
                                            ),
                                          ),
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.open_in_new_rounded,
                                        size: 15,
                                      ),
                                      label: Text(
                                        lang.tr('صفحة البيئة', 'Full Page'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selectedHabitat.description(lang),
                                style: TextStyle(
                                  fontSize: 13.5,
                                  height: 1.5,
                                  color: AppTheme.paletteOf(context).textPrimary,
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Class breakdown badges inside this biome
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  for (final cat in AnimalCategory.values)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 9,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.paletteOf(context).bgElevated,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        '${cat.emoji} ${cat.shortLabel(lang)}: ${species.where((a) => a.category == cat).length}',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                        ),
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
                  const SizedBox(height: 16),

                  // Mode Switch: Food Web Pyramid vs Resident Grid
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppTheme.paletteOf(context).bgCard,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _showFoodWeb = false),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 9),
                              decoration: BoxDecoration(
                                color: !_showFoodWeb
                                    ? AppTheme.emeraldAccent
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.pets_rounded,
                                      size: 15,
                                      color: !_showFoodWeb
                                          ? const Color(0xFF042619)
                                          : AppTheme.paletteOf(context)
                                              .textSecondary,
                                    ),
                                    const SizedBox(width: 5),
                                    Flexible(
                                      child: Text(
                                        lang.tr(
                                          'كائنات الإقليم (${species.length})',
                                          'Residents (${species.length})',
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w800,
                                          color: !_showFoodWeb
                                              ? const Color(0xFF042619)
                                              : AppTheme.paletteOf(context)
                                                  .textSecondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _showFoodWeb = true),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 9),
                              decoration: BoxDecoration(
                                color: _showFoodWeb
                                    ? AppTheme.goldAccent
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.hub_rounded,
                                      size: 15,
                                      color: _showFoodWeb
                                          ? const Color(0xFF291800)
                                          : AppTheme.paletteOf(context)
                                              .textSecondary,
                                    ),
                                    const SizedBox(width: 5),
                                    Flexible(
                                      child: Text(
                                        lang.tr(
                                          'هرم السلسلة الغذائية',
                                          'Food Web Pyramid',
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w800,
                                          color: _showFoodWeb
                                              ? const Color(0xFF291800)
                                              : AppTheme.paletteOf(context)
                                                  .textSecondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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

          if (_showFoodWeb)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 115),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _PyramidTierCard(
                    title: TrophicRole.apex.title(lang),
                    subtitle: lang.tr(
                      'تضبط أعداد الفرائس وتمنع الرعي الجائر في قمة النظام البيئي',
                      'Top regulators maintaining predator-prey balance',
                    ),
                    color: const Color(0xFFEF4444),
                    animals: apexList,
                    lang: lang,
                    widthFactor: 0.84,
                  ),
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 4),
                      child: Icon(
                        Icons.keyboard_double_arrow_up_rounded,
                        color: AppTheme.goldAccent,
                        size: 22,
                      ),
                    ),
                  ),
                  _PyramidTierCard(
                    title: TrophicRole.hunter.title(lang),
                    subtitle: lang.tr(
                      'حلقة الوصل الحيوية من الجوارح والزواحف والأسماك القنّاصة',
                      'Agile mid-tier hunters linking base energy to the apex',
                    ),
                    color: const Color(0xFFF59E0B),
                    animals: hunterList,
                    lang: lang,
                    widthFactor: 0.92,
                  ),
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 4),
                      child: Icon(
                        Icons.keyboard_double_arrow_up_rounded,
                        color: AppTheme.emeraldAccent,
                        size: 22,
                      ),
                    ),
                  ),
                  _PyramidTierCard(
                    title: TrophicRole.herbivoreEngineer.title(lang),
                    subtitle: lang.tr(
                      'قاعدة الحياة التي تلقّح النباتات وتنثر البذور وتحول طاقة الشمس لغذاء',
                      'Primary foundation converting plant energy & pollinating flora',
                    ),
                    color: const Color(0xFF10B981),
                    animals: baseList,
                    lang: lang,
                    widthFactor: 1.0,
                  ),
                ]),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 115),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 230,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.78,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final animal = species[index];
                  final heroTag = 'map_${animal.id}';
                  return AnimalGridCard(
                    animal: animal,
                    heroPrefix: 'map',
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
                }, childCount: species.length),
              ),
            ),
        ],
      ),
    );
  }
}

class _PyramidTierCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final List<Animal> animals;
  final AppLang lang;
  final double widthFactor;

  const _PyramidTierCard({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.animals,
    required this.lang,
    required this.widthFactor,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: FractionallySizedBox(
        widthFactor: widthFactor,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color.withValues(alpha: 0.22), AppTheme.paletteOf(context).bgCard],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withValues(alpha: 0.48)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11.5,
                  color: AppTheme.paletteOf(context).textSecondary,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final a in animals)
                    ActionChip(
                      avatar: Text(
                        a.emoji,
                        style: const TextStyle(fontSize: 14),
                      ),
                      label: Text(a.name(lang)),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => AnimalDetailScreen(
                              animal: a,
                              heroTag: 'pyr_${a.id}',
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WorldContinentsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Subtle ocean latitude/longitude lines
    final gridPaint = Paint()
      ..color = AppTheme.emeraldAccent.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (int i = 1; i < 6; i++) {
      final y = size.height * (i / 6);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    for (int i = 1; i < 8; i++) {
      final x = size.width * (i / 8);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    // Stylized Equator dashed glow
    canvas.drawLine(
      Offset(0, size.height * 0.54),
      Offset(size.width, size.height * 0.54),
      Paint()
        ..color = AppTheme.goldAccent.withValues(alpha: 0.16)
        ..strokeWidth = 1.2,
    );

    final landFill = Paint()
      ..color = const Color(0xFF153228)
      ..style = PaintingStyle.fill;
    final landBorder = Paint()
      ..color = AppTheme.emeraldAccent.withValues(alpha: 0.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    void drawMass(List<Offset> normPts) {
      final p = Path();
      for (int i = 0; i < normPts.length; i++) {
        final pt = Offset(
          normPts[i].dx * size.width,
          normPts[i].dy * size.height,
        );
        if (i == 0) {
          p.moveTo(pt.dx, pt.dy);
        } else {
          p.lineTo(pt.dx, pt.dy);
        }
      }
      p.close();
      canvas.drawPath(p, landFill);
      canvas.drawPath(p, landBorder);
    }

    // North America
    drawMass(const [
      Offset(0.08, 0.18),
      Offset(0.32, 0.16),
      Offset(0.30, 0.36),
      Offset(0.22, 0.46),
      Offset(0.14, 0.36),
    ]);
    // South America
    drawMass(const [
      Offset(0.25, 0.50),
      Offset(0.37, 0.54),
      Offset(0.33, 0.84),
      Offset(0.27, 0.86),
      Offset(0.24, 0.64),
    ]);
    // Eurasia
    drawMass(const [
      Offset(0.44, 0.17),
      Offset(0.88, 0.16),
      Offset(0.90, 0.38),
      Offset(0.78, 0.52),
      Offset(0.66, 0.48),
      Offset(0.58, 0.38),
      Offset(0.45, 0.33),
    ]);
    // Africa & Arabia
    drawMass(const [
      Offset(0.45, 0.37),
      Offset(0.63, 0.37),
      Offset(0.62, 0.55),
      Offset(0.56, 0.80),
      Offset(0.49, 0.76),
      Offset(0.44, 0.52),
    ]);
    // Australia
    drawMass(const [
      Offset(0.78, 0.65),
      Offset(0.91, 0.66),
      Offset(0.90, 0.82),
      Offset(0.79, 0.80),
    ]);
    // Arctic / Greenland cap
    drawMass(const [
      Offset(0.36, 0.06),
      Offset(0.58, 0.05),
      Offset(0.54, 0.14),
      Offset(0.38, 0.13),
    ]);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
