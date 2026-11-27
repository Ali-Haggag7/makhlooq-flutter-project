import 'dart:math';
import 'package:flutter/material.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/museum_glyphs.dart';
import '../widgets/wildlife_widgets.dart';
import 'animal_detail_screen.dart';
import 'habitat_detail_screen.dart';
import 'live_planet_explorer_screen.dart';
import 'red_list_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final PageController _spotlightController =
      PageController(viewportFraction: 0.92);
  int _spotlightIndex = 0;
  final Random _rng = Random();

  @override
  void dispose() {
    _spotlightController.dispose();
    super.dispose();
  }

  void _openSurpriseAnimal(BuildContext context) {
    final all = WildlifeRepository.animals;
    final pick = all[_rng.nextInt(all.length)];
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AnimalDetailScreen(
          animal: pick,
          heroTag: 'surprise_${pick.id}',
        ),
      ),
    );
  }

  void _openCategorySheet(BuildContext context, AnimalCategory category) {
    final lang = AppScope.of(context).lang;
    final p = AppTheme.paletteOf(context);
    final list = WildlifeRepository.byCategory(category);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.bgDeep,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.82,
          minChildSize: 0.5,
          maxChildSize: 0.94,
          builder: (_, scrollController) {
            return Column(
              children: [
                const SizedBox(height: 10),
                Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: p.borderSubtle,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: category.gradient),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(category.icon, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${category.label(lang)} (${list.length})',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: p.textPrimary,
                              ),
                            ),
                            Text(
                              category.subtitle(lang),
                              style: TextStyle(
                                fontSize: 12,
                                color: p.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 225,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.76,
                    ),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final animal = list[index];
                      final heroTag = 'cat_${category.name}_${animal.id}';
                      return AnimalGridCard(
                        animal: animal,
                        heroPrefix: 'cat_${category.name}',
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
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lang = app.lang;
    final p = AppTheme.paletteOf(context);
    final spotlights = WildlifeRepository.spotlights;
    final records = WildlifeRepository.recordHolders;

    return TopographicBackdrop(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Editorial Museum Masthead Header
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: p.primaryAccent
                                    .withValues(alpha: p.isDark ? 0.18 : 0.22),
                                blurRadius: 14,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'assets/branding/makhlooq_emblem_transparent.png',
                            fit: BoxFit.contain,
                            filterQuality: FilterQuality.high,
                            isAntiAlias: true,
                            cacheWidth: 150,
                            errorBuilder: (_, _, _) => Center(
                              child: CompassRoseGlyph(
                                  size: 26, color: p.primaryAccent),
                            ),
                          ),
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lang.tr('مَخلوق', 'MAKHLOOQ'),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: lang.isAr ? 0 : 1.4,
                                  color: p.textPrimary,
                                  height: 1.15,
                                ),
                              ),
                              Text(
                                lang.tr(
                                  '${WildlifeRepository.animals.length} كائن موثق • موسوعة بديع الخلق العالمية',
                                  '${WildlifeRepository.animals.length} Specimens • Global Natural Archive',
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: p.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Random Specimen Discovery
                        IconButton(
                          tooltip: lang.tr('اكتشاف عشوائي', 'Random Specimen'),
                          onPressed: () => _openSurpriseAnimal(context),
                          style: IconButton.styleFrom(
                            backgroundColor: p.bgCard,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(color: p.borderSubtle),
                            ),
                          ),
                          icon: Icon(Icons.explore_outlined,
                              size: 19, color: p.primaryAccent),
                        ),
                        const SizedBox(width: 6),
                        // Dual Museum Theme Switcher: Basalt Night <-> Archival Parchment!
                        IconButton(
                          tooltip: app.isDarkBasalt
                              ? lang.tr('وضع المخطوطة الورقية النهاري',
                                  'Archival Parchment Light Mode')
                              : lang.tr('بازلت المتحف الليلي',
                                  'Obsidian Basalt Dark Mode'),
                          onPressed: app.toggleThemeMode,
                          style: IconButton.styleFrom(
                            backgroundColor: p.bgCard,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(
                                color: p.primaryAccent.withValues(alpha: 0.45),
                              ),
                            ),
                          ),
                          icon: Icon(
                            app.isDarkBasalt
                                ? Icons.menu_book_rounded
                                : Icons.nights_stay_rounded,
                            size: 19,
                            color: p.primaryAccent,
                          ),
                        ),
                        const SizedBox(width: 6),
                        // Language Switcher
                        InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: app.toggleLanguage,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 9),
                            decoration: BoxDecoration(
                              color: p.primaryAccent.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: p.primaryAccent.withValues(alpha: 0.50),
                              ),
                            ),
                            child: Text(
                              lang.isAr ? 'EN' : 'عربي',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                color: p.primaryAccent,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Editorial Cover Spread Carousel
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 6),
                SizedBox(
                  height: 238,
                  child: PageView.builder(
                    controller: _spotlightController,
                    itemCount: spotlights.length,
                    onPageChanged: (idx) =>
                        setState(() => _spotlightIndex = idx),
                    itemBuilder: (context, index) {
                      final animal = spotlights[index];
                      final habitat = WildlifeRepository.habitatOf(animal);
                      final heroTag = 'spotlight_${animal.id}';
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: GestureDetector(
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
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: p.primaryAccent.withValues(alpha: 0.40),
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Hero(
                                  tag: heroTag,
                                  child: WildlifeArtImage(
                                    assetPath: animal.imageAsset,
                                    fallbackEmoji: animal.emoji,
                                    gradientColors: habitat.colors,
                                    emojiSize: 90,
                                    cacheWidth: 900,
                                  ),
                                ),
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.black.withValues(alpha: 0.18),
                                        Colors.black.withValues(alpha: 0.88),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 12,
                                  left: 12,
                                  right: 12,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      FrostedBadge(
                                        child: Text(
                                          WildlifeRepository.specimenCodeOf(
                                              animal),
                                          style: const TextStyle(
                                            fontSize: 10.5,
                                            letterSpacing: 0.9,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFFC89D54),
                                          ),
                                        ),
                                      ),
                                      ConservationBadge(
                                        status: animal.conservation,
                                        lang: lang,
                                        compact: true,
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  left: 16,
                                  right: 16,
                                  bottom: 14,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        animal.isExtinct
                                            ? (animal.period(lang) ?? '')
                                            : '${habitat.name(lang)} • ${habitat.coordinates}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFFD9C5A0),
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              animal.name(lang),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 21,
                                                fontWeight: FontWeight.w900,
                                                color: Color(0xFFF4EFE6),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFC89D54),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              lang.tr('افتح الملف', 'Inspect'),
                                              style: const TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w900,
                                                color: Color(0xFF1A1204),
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
                      );
                    },
                  ),
                ),
                const SizedBox(height: 9),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(spotlights.length, (i) {
                    final active = i == _spotlightIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                      height: 4,
                      width: active ? 22 : 6,
                      decoration: BoxDecoration(
                        color: active
                            ? p.primaryAccent
                            : p.textSecondary.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          // Clean Academic Portal Strip: Live Global Explorer (REST API) + IUCN Red List
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 22, 18, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SpecimenPlateTag(code: 'GLOBAL ARCHIVE & CONSERVATION'),
                  const SizedBox(height: 8),
                  Text(
                    lang.tr('الاستكشاف العلمي الحيّ وحماية الحياة البرية',
                        'Live Biodiversity Explorer & Conservation'),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: p.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _MuseumPortalTile(
                          icon: Icons.travel_explore_rounded,
                          title: lang.tr(
                              'الكوكب الحي 1.5M+', 'Live 1.5M+ Taxa'),
                          subtitle: lang.tr(
                              'بحث مقيّد بالقوائم • رصد حي • أصوات برية',
                              'Verified Dropdown Search, Sightings & Audio'),
                          accent: const Color(0xFF38BDF8),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    const LivePlanetExplorerScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _MuseumPortalTile(
                          icon: Icons.shield_outlined,
                          title: lang.tr(
                              'مرصد الانقراض IUCN', 'IUCN Red List'),
                          subtitle: lang.tr(
                              'الكائنات المهددة وحالة الحفظ العالمية',
                              'Endangered Species & Conservation Status'),
                          accent: p.dangerAccent,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const RedListScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Taxonomic Classes Strip
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 24, 18, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      lang.tr('الفهرس التصنيفي الكامل', 'Taxonomic Divisions'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: p.textPrimary,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => app.setTab(2),
                    child: Text(lang.tr('الأطلس الشامل ←', 'Full Archive →')),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 102,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                scrollDirection: Axis.horizontal,
                itemCount: AnimalCategory.values.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final cat = AnimalCategory.values[index];
                  final count = WildlifeRepository.byCategory(cat).length;
                  return GestureDetector(
                    onTap: () => _openCategorySheet(context, cat),
                    child: Container(
                      width: 142,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: p.bgCard,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: p.borderSubtle),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(cat.icon,
                                  size: 22, color: cat.gradient.last),
                              Text(
                                '№ $count',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: p.primaryAccent,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            cat.shortLabel(lang),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w900,
                              color: p.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // World Records Strip
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 24, 18, 10),
              child: Row(
                children: [
                  Icon(Icons.workspace_premium_outlined,
                      color: p.primaryAccent, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      lang.tr('السجلات القياسية عبر العصور',
                          'All-Time Natural Records'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: p.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 124,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                scrollDirection: Axis.horizontal,
                itemCount: records.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final animal = records[index];
                  final habitat = WildlifeRepository.habitatOf(animal);
                  final heroTag = 'record_${animal.id}';
                  return GestureDetector(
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
                    child: Container(
                      width: 262,
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: p.bgCard,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: p.borderSubtle),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              width: 80,
                              height: double.infinity,
                              child: Hero(
                                tag: heroTag,
                                child: WildlifeArtImage(
                                  assetPath: animal.imageAsset,
                                  fallbackEmoji: animal.emoji,
                                  gradientColors: habitat.colors,
                                  emojiSize: 36,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  animal.recordBadge(lang) ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    color: p.primaryAccent,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  animal.name(lang),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                    color: p.textPrimary,
                                  ),
                                ),
                                Text(
                                  animal.scientific,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontStyle: FontStyle.italic,
                                    color: p.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // 11 Global Biomes Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 26, 18, 12),
              child: Row(
                children: [
                  CompassRoseGlyph(size: 19, color: p.secondaryAccent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      lang.tr('الأقاليم البيئية الأحد عشر (بما فيها الخنادق السحيقة)',
                          '11 Global Biomes & Abyssal Trenches'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 17.5,
                        fontWeight: FontWeight.w900,
                        color: p.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 112),
            sliver: SliverList.separated(
              itemCount: WildlifeRepository.habitats.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final habitat = WildlifeRepository.habitats[index];
                final residents = WildlifeRepository.byHabitat(habitat.id);
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => HabitatDetailScreen(habitat: habitat),
                      ),
                    );
                  },
                  child: Container(
                    height: 170,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: p.borderSubtle),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        WildlifeArtImage(
                          assetPath: habitat.imageAsset,
                          fallbackEmoji: habitat.emoji,
                          gradientColors: habitat.colors,
                          emojiSize: 76,
                        ),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.20),
                                Colors.black.withValues(alpha: 0.86),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10,
                          left: 12,
                          right: 12,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: FrostedBadge(
                                  child: Text(
                                    '${habitat.coordinates} • ${habitat.tempRange}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFFE6DFD3),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              FrostedBadge(
                                child: Text(
                                  lang.tr('${residents.length} نوعاً حياً',
                                      '${residents.length} living'),
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFFC89D54),
                                  ),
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
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      habitat.name(lang),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFFF4EFE6),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      habitat.description(lang),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        height: 1.35,
                                        color: Colors.white
                                            .withValues(alpha: 0.80),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: const Color(0x33C89D54),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: const Color(0x88C89D54)),
                                ),
                                child: const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Color(0xFFF4EFE6),
                                  size: 17,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MuseumPortalTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;

  const _MuseumPortalTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: p.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: p.borderSubtle),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: accent),
                ),
                Icon(Icons.arrow_outward_rounded, size: 15, color: accent),
              ],
            ),
            const SizedBox(height: 9),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w900,
                color: p.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                height: 1.25,
                color: p.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
