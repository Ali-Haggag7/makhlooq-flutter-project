import 'package:flutter/material.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/wildlife_widgets.dart';
import 'animal_detail_screen.dart';

enum AtlasSort { overall, speed, weight, lifespan, alpha }
enum ArchiveScope { all, livingOnly, extinctOnly, discoveriesOnly }

class AtlasScreen extends StatefulWidget {
  const AtlasScreen({super.key});

  @override
  State<AtlasScreen> createState() => _AtlasScreenState();
}

class _AtlasScreenState extends State<AtlasScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';
  ArchiveScope _scope = ArchiveScope.all;
  String? _habitatFilter;
  AnimalCategory? _categoryFilter;
  ConservationStatus? _statusFilter;
  AtlasSort _sort = AtlasSort.overall;
  bool _gridMode = true;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Animal> _computeFiltered(AppLang lang) {
    final q = _query.trim().toLowerCase();
    final list = WildlifeRepository.animals.where((a) {
      if (_scope == ArchiveScope.livingOnly && a.isExtinct) return false;
      if (_scope == ArchiveScope.extinctOnly && !a.isExtinct) return false;
      if (_scope == ArchiveScope.discoveriesOnly && a.discoveryBadge == null) {
        return false;
      }
      if (_habitatFilter != null && a.habitatId != _habitatFilter) {
        return false;
      }
      if (_categoryFilter != null && a.category != _categoryFilter) {
        return false;
      }
      if (_statusFilter != null && a.conservation != _statusFilter) {
        return false;
      }
      if (q.isEmpty) return true;
      final hab = WildlifeRepository.habitatOf(a);
      return a.nameAr.toLowerCase().contains(q) ||
          a.nameEn.toLowerCase().contains(q) ||
          a.scientific.toLowerCase().contains(q) ||
          hab.nameAr.toLowerCase().contains(q) ||
          hab.nameEn.toLowerCase().contains(q) ||
          a.descriptionAr.toLowerCase().contains(q) ||
          a.descriptionEn.toLowerCase().contains(q);
    }).toList();

    switch (_sort) {
      case AtlasSort.overall:
        list.sort(
            (a, b) => b.stats.overallScore.compareTo(a.stats.overallScore));
      case AtlasSort.speed:
        list.sort((a, b) => b.stats.topSpeedKmh.compareTo(a.stats.topSpeedKmh));
      case AtlasSort.weight:
        list.sort((a, b) => b.stats.maxWeightKg.compareTo(a.stats.maxWeightKg));
      case AtlasSort.lifespan:
        list.sort((a, b) =>
            b.stats.avgLifespanYears.compareTo(a.stats.avgLifespanYears));
      case AtlasSort.alpha:
        list.sort((a, b) => a.name(lang).compareTo(b.name(lang)));
    }
    return list;
  }

  String _sortLabel(AtlasSort sort, AppLang lang) => switch (sort) {
        AtlasSort.overall => lang.tr('الأقوى تقييماً', 'Top Rated'),
        AtlasSort.speed => lang.tr('الأسرع', 'Fastest'),
        AtlasSort.weight => lang.tr('الأضخم كتلةً', 'Heaviest'),
        AtlasSort.lifespan => lang.tr('الأطول عمراً', 'Longest Lived'),
        AtlasSort.alpha => lang.tr('أبجدياً', 'Alphabetical'),
      };

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lang = app.lang;
    final p = AppTheme.paletteOf(context);
    final results = _computeFiltered(lang);

    return TopographicBackdrop(
      child: SafeArea(
        bottom: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            lang.tr(
                                'الأرشيف الموسوعي الشامل', 'Master Specimen Atlas'),
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                              color: p.textPrimary,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: lang.tr('تبديل العرض', 'Toggle View'),
                          onPressed: () =>
                              setState(() => _gridMode = !_gridMode),
                          style: IconButton.styleFrom(
                            backgroundColor: p.bgCard,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(color: p.borderSubtle),
                            ),
                          ),
                          icon: Icon(
                            _gridMode
                                ? Icons.view_agenda_outlined
                                : Icons.grid_view_rounded,
                            size: 20,
                            color: p.primaryAccent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _searchCtrl,
                      onChanged: (val) => setState(() => _query = val),
                      decoration: InputDecoration(
                        hintText: lang.tr(
                            'ابحث في ${WildlifeRepository.animals.length} نوعاً حياً ومنقرضاً أو بالاسم اللاتيني...',
                            'Search all living, extinct & newly discovered species...'),
                        hintStyle: TextStyle(
                          color: p.textSecondary,
                          fontSize: 13,
                        ),
                        prefixIcon:
                            Icon(Icons.search_rounded, color: p.primaryAccent),
                        suffixIcon: _query.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  _searchCtrl.clear();
                                  setState(() => _query = '');
                                },
                                icon: const Icon(Icons.close_rounded, size: 18),
                              )
                            : null,
                        filled: true,
                        fillColor: p.bgCard,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: p.borderSubtle),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: p.borderSubtle),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: p.primaryAccent),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Archive Era / Scope Filter
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ChoiceChip(
                            selected: _scope == ArchiveScope.all,
                            label: Text(lang.tr('كل الأرشيف', 'Entire Archive')),
                            onSelected: (_) =>
                                setState(() => _scope = ArchiveScope.all),
                          ),
                          const SizedBox(width: 7),
                          ChoiceChip(
                            selected: _scope == ArchiveScope.livingOnly,
                            label:
                                Text(lang.tr('الأحياء اليوم', 'Living Today')),
                            onSelected: (_) =>
                                setState(() => _scope = ArchiveScope.livingOnly),
                          ),
                          const SizedBox(width: 7),
                          ChoiceChip(
                            selected: _scope == ArchiveScope.extinctOnly,
                            label: Text(lang.tr('الديناصورات والمنقرضات',
                                'Extinct & Dinosaurs')),
                            onSelected: (_) => setState(
                                () => _scope = ArchiveScope.extinctOnly),
                          ),
                          const SizedBox(width: 7),
                          ChoiceChip(
                            selected: _scope == ArchiveScope.discoveriesOnly,
                            label: Text(lang.tr(
                                'مكتشفات وحفريات حية', 'New & Living Fossils')),
                            onSelected: (_) => setState(
                                () => _scope = ArchiveScope.discoveriesOnly),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Habitat Filter
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ChoiceChip(
                            selected: _habitatFilter == null,
                            label: Text(lang.tr('كل الأقاليم', 'All Biomes')),
                            onSelected: (_) =>
                                setState(() => _habitatFilter = null),
                          ),
                          const SizedBox(width: 7),
                          for (final h in WildlifeRepository.habitats) ...[
                            ChoiceChip(
                              selected: _habitatFilter == h.id,
                              label: Text(h.name(lang)),
                              onSelected: (_) => setState(() => _habitatFilter =
                                  _habitatFilter == h.id ? null : h.id),
                            ),
                            const SizedBox(width: 7),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Category Filter
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ChoiceChip(
                            selected: _categoryFilter == null,
                            label: Text(lang.tr('كل الفصائل', 'All Classes')),
                            onSelected: (_) =>
                                setState(() => _categoryFilter = null),
                          ),
                          const SizedBox(width: 7),
                          for (final c in AnimalCategory.values) ...[
                            ChoiceChip(
                              selected: _categoryFilter == c,
                              label: Text(c.shortLabel(lang)),
                              onSelected: (_) => setState(() =>
                                  _categoryFilter =
                                      _categoryFilter == c ? null : c),
                            ),
                            const SizedBox(width: 7),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),

                    // IUCN Status Filter
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ChoiceChip(
                            selected: _statusFilter == null,
                            label: Text(lang.tr('كل الحالات', 'All Status')),
                            onSelected: (_) =>
                                setState(() => _statusFilter = null),
                          ),
                          const SizedBox(width: 7),
                          for (final st
                              in ConservationStatus.values.reversed) ...[
                            ChoiceChip(
                              selected: _statusFilter == st,
                              label: Text('${st.code} • ${st.label(lang)}'),
                              onSelected: (_) => setState(() => _statusFilter =
                                  _statusFilter == st ? null : st),
                            ),
                            const SizedBox(width: 7),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            lang.tr('السجلات المطابقة: ${results.length}',
                                'Matching Specimens: ${results.length}'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: p.textSecondary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        PopupMenuButton<AtlasSort>(
                          initialValue: _sort,
                          onSelected: (s) => setState(() => _sort = s),
                          color: p.bgCard,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          itemBuilder: (_) => [
                            for (final s in AtlasSort.values)
                              PopupMenuItem(
                                value: s,
                                child: Text(_sortLabel(s, lang)),
                              ),
                          ],
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 11, vertical: 6),
                            decoration: BoxDecoration(
                              color: p.bgCard,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: p.borderSubtle),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.sort_rounded,
                                    size: 16, color: p.primaryAccent),
                                const SizedBox(width: 5),
                                Text(
                                  _sortLabel(_sort, lang),
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: p.textPrimary,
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
              ),
            ),

            if (results.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.search_off_rounded,
                          size: 44, color: p.textSecondary),
                      const SizedBox(height: 10),
                      Text(
                        lang.tr('لا توجد عينات مطابقة للفلاتر الحالية',
                            'No specimens match active filters'),
                        style: TextStyle(fontSize: 15, color: p.textSecondary),
                      ),
                      TextButton(
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() {
                            _query = '';
                            _scope = ArchiveScope.all;
                            _habitatFilter = null;
                            _categoryFilter = null;
                            _statusFilter = null;
                          });
                        },
                        child: Text(lang.tr('إعادة ضبط الفلاتر', 'Reset All')),
                      ),
                    ],
                  ),
                ),
              )
            else if (_gridMode)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 112),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 230,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.76,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final animal = results[index];
                      final heroTag = 'atlas_${animal.id}';
                      return AnimalGridCard(
                        animal: animal,
                        heroPrefix: 'atlas',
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
                    childCount: results.length,
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 112),
                sliver: SliverList.separated(
                  itemCount: results.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final animal = results[index];
                    final habitat = WildlifeRepository.habitatOf(animal);
                    final heroTag = 'atlas_list_${animal.id}';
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
                        height: 110,
                        padding: const EdgeInsets.all(10),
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
                                width: 90,
                                height: double.infinity,
                                child: Hero(
                                  tag: heroTag,
                                  child: WildlifeArtImage(
                                    assetPath: animal.imageAsset,
                                    fallbackEmoji: animal.emoji,
                                    gradientColors: habitat.colors,
                                    emojiSize: 38,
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
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          animal.name(lang),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w900,
                                            color: p.textPrimary,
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
                                  const SizedBox(height: 2),
                                  Text(
                                    '${WildlifeRepository.specimenCodeOf(animal)} • ${animal.scientific}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontStyle: FontStyle.italic,
                                      color: p.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    '${animal.speed(lang)}  •  ${animal.weight(lang)}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: p.primaryAccent,
                                      fontWeight: FontWeight.w700,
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
      ),
    );
  }
}
