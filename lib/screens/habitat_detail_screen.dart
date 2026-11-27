import 'package:flutter/material.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/wildlife_widgets.dart';
import 'animal_detail_screen.dart';

class HabitatDetailScreen extends StatefulWidget {
  final Habitat habitat;

  const HabitatDetailScreen({super.key, required this.habitat});

  @override
  State<HabitatDetailScreen> createState() => _HabitatDetailScreenState();
}

class _HabitatDetailScreenState extends State<HabitatDetailScreen> {
  AnimalCategory? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final lang = AppScope.of(context).lang;
    final habitat = widget.habitat;
    final allInHabitat = WildlifeRepository.byHabitat(habitat.id);
    final availableCategories = allInHabitat
        .map((a) => a.category)
        .toSet()
        .toList();
    final filtered = _selectedCategory == null
        ? allInHabitat
        : allInHabitat
              .where((a) => a.category == _selectedCategory)
              .toList(growable: false);

    final p = AppTheme.paletteOf(context);
    return Scaffold(
      backgroundColor: p.bgDeep,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 280,
            backgroundColor: AppTheme.paletteOf(context).bgDeep,
            automaticallyImplyLeading: false,
            leadingWidth: 64,
            leading: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: 14,
                top: 6,
                bottom: 6,
              ),
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const FrostedBadge(
                  padding: EdgeInsets.zero,
                  child: Center(
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  WildlifeArtImage(
                    assetPath: habitat.imageAsset,
                    fallbackEmoji: habitat.emoji,
                    gradientColors: habitat.colors,
                    emojiSize: 100,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.transparent,
                          AppTheme.paletteOf(context).bgDeep.withValues(alpha: 0.85),
                          AppTheme.paletteOf(context).bgDeep,
                        ],
                        stops: const [0.0, 0.35, 0.85, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 14,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FrostedBadge(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.location_on_rounded,
                                size: 14,
                                color: AppTheme.emeraldAccent,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                habitat.region(lang),
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          habitat.name(lang),
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.thermostat_rounded,
                                size: 15, color: Color(0xFFC89D54)),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                habitat.climate(lang),
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: Colors.white.withValues(alpha: 0.85),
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
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppTheme.paletteOf(context).bgCard,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.06),
                      ),
                    ),
                    child: Text(
                      habitat.description(lang),
                      style: TextStyle(
                        fontSize: 14.5,
                        height: 1.6,
                        color: AppTheme.paletteOf(context).textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        ChoiceChip(
                          selected: _selectedCategory == null,
                          label: Text(
                            lang.tr(
                              'الكل (${allInHabitat.length})',
                              'All (${allInHabitat.length})',
                            ),
                          ),
                          onSelected: (_) =>
                              setState(() => _selectedCategory = null),
                        ),
                        const SizedBox(width: 8),
                        for (final cat in availableCategories) ...[
                          ChoiceChip(
                            selected: _selectedCategory == cat,
                            label: Text('${cat.emoji} ${cat.shortLabel(lang)}'),
                            onSelected: (_) =>
                                setState(() => _selectedCategory = cat),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 230,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final animal = filtered[index];
                final heroTag = 'hab_${habitat.id}_${animal.id}';
                return AnimalGridCard(
                  animal: animal,
                  heroPrefix: 'hab_${habitat.id}',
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
              }, childCount: filtered.length),
            ),
          ),
        ],
      ),
    );
  }
}
