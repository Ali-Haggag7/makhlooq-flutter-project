import 'package:flutter/material.dart';
import '../data/conservation_stewardship_engine.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/deep_knowledge_drawer.dart';
import '../widgets/museum_glyphs.dart';
import '../widgets/scale_and_radar_charts.dart';
import '../widgets/wildlife_widgets.dart';
import 'habitat_detail_screen.dart';
import 'red_list_screen.dart';

class AnimalDetailScreen extends StatefulWidget {
  final Animal animal;
  final String heroTag;

  const AnimalDetailScreen({
    super.key,
    required this.animal,
    required this.heroTag,
  });

  @override
  State<AnimalDetailScreen> createState() => _AnimalDetailScreenState();
}

class _AnimalDetailScreenState extends State<AnimalDetailScreen> {
  bool _markedViewed = false;
  int _detailTab = 0; // 0 = Dossier & Radar, 1 = Extinction/Threats & Protection
  late TextEditingController _noteCtrl;

  @override
  void initState() {
    super.initState();
    _noteCtrl = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final app = AppScope.of(context);
    if (!_markedViewed) {
      _markedViewed = true;
      _noteCtrl.text = app.noteFor(widget.animal.id);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          AppScope.of(context).markViewed(widget.animal.id);
        }
      });
    }
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  void _openHdPhotoViewer(BuildContext context, Animal animal, AppLang lang) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.94),
      builder: (ctx) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            InteractiveViewer(
              minScale: 0.9,
              maxScale: 4.5,
              child: Center(
                child: Image.asset(
                  animal.imageAsset,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                  isAntiAlias: true,
                ),
              ),
            ),
            SafeArea(
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FrostedBadge(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(animal.category.icon,
                                size: 15, color: const Color(0xFFC89D54)),
                            const SizedBox(width: 6),
                            Text(
                              '${animal.name(lang)} • HD',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton.filled(
                        onPressed: () => Navigator.of(ctx).pop(),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white12,
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lang = app.lang;
    final p = AppTheme.paletteOf(context);
    final animal = widget.animal;
    final habitat = WildlifeRepository.habitatOf(animal);
    final stewardship = ConservationStewardshipEngine.guideFor(animal);
    final role = WildlifeRepository.trophicRoleOf(animal);
    final superpower = WildlifeRepository.effectiveSuperpower(animal);
    final isFav = app.isFavorite(animal.id);
    final isMastered = app.isMastered(animal.id);
    final isPledged = app.isPledged(animal.id);

    final neighbors = animal.isExtinct
        ? WildlifeRepository.byEra(animal.era!)
            .where((a) => a.id != animal.id)
            .toList()
        : WildlifeRepository.byHabitat(habitat.id)
            .where((a) => a.id != animal.id)
            .toList();
    final recordBadge = animal.recordBadge(lang);

    final isWideDesktop = MediaQuery.sizeOf(context).width >= 960;

    final bodySlivers = <Widget>[
      if (!isWideDesktop)
        SliverAppBar(
          pinned: true,
          expandedHeight: 375,
          backgroundColor: p.bgDeep,
          automaticallyImplyLeading: false,
          leadingWidth: 64,
          leading: Padding(
            padding: const EdgeInsetsDirectional.only(
                start: 14, top: 6, bottom: 6),
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const FrostedBadge(
                padding: EdgeInsets.zero,
                child: Center(
                  child: Icon(Icons.arrow_back_ios_new_rounded,
                      size: 18, color: Colors.white),
                ),
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  end: 8, top: 6, bottom: 6),
              child: GestureDetector(
                onTap: () => _openHdPhotoViewer(context, animal, lang),
                child: const FrostedBadge(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Icon(
                    Icons.zoom_in_rounded,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  end: 8, top: 6, bottom: 6),
              child: GestureDetector(
                onTap: () => app.toggleMastered(animal.id),
                child: FrostedBadge(
                  padding: const EdgeInsets.symmetric(horizontal: 11),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isMastered
                            ? Icons.verified_rounded
                            : Icons.check_circle_outline_rounded,
                        size: 17,
                        color: isMastered
                            ? const Color(0xFFC89D54)
                            : Colors.white,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        lang.tr('دُرِس', 'Studied'),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: isMastered
                              ? const Color(0xFFC89D54)
                              : Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(
                  end: 14, top: 6, bottom: 6),
              child: GestureDetector(
                onTap: () => app.toggleFavorite(animal.id),
                child: FrostedBadge(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Icon(
                    isFav
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    size: 20,
                    color: isFav ? const Color(0xFFC89D54) : Colors.white,
                  ),
                ),
              ),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                GestureDetector(
                  onTap: () => _openHdPhotoViewer(context, animal, lang),
                  child: Hero(
                    tag: widget.heroTag,
                    child: WildlifeArtImage(
                      assetPath: animal.imageAsset,
                      fallbackEmoji: animal.emoji,
                      gradientColors: habitat.colors,
                      emojiSize: 130,
                    ),
                  ),
                ),
                IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.35),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.84),
                          p.bgDeep,
                        ],
                        stops: const [0.0, 0.35, 0.84, 1.0],
                      ),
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
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FrostedBadge(
                            child: Text(
                              WildlifeRepository.specimenCodeOf(animal),
                              style: const TextStyle(
                                fontSize: 10.5,
                                letterSpacing: 0.9,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFFC89D54),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const RedListScreen(),
                                ),
                              );
                            },
                            child: ConservationBadge(
                              status: animal.conservation,
                              lang: lang,
                            ),
                          ),
                          if (animal.discoveryBadge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4.5),
                              decoration: BoxDecoration(
                                color: animal.discoveryBadge!.color
                                    .withValues(alpha: 0.85),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                animal.discoveryYear != null
                                    ? '${animal.discoveryBadge!.label(lang)} (${animal.discoveryYear})'
                                    : animal.discoveryBadge!.label(lang),
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          if (recordBadge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4.5),
                              decoration: BoxDecoration(
                                color: const Color(0xFFC89D54),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                recordBadge,
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF1A1204),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        animal.name(lang),
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: p.isDark ? Colors.white : p.textPrimary,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${animal.secondaryName(lang)}  •  ${animal.scientific}',
                        style: TextStyle(
                          fontSize: 13.5,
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
        ),
      SliverPadding(
        padding: EdgeInsets.fromLTRB(
            18, isWideDesktop ? 22 : 6, 18, 40),
        sliver: SliverList(
          delegate: SliverChildListDelegate([
                  if (animal.period(lang) != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 13, vertical: 9),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8E4A62).withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color:
                              const Color(0xFF8E4A62).withValues(alpha: 0.50),
                        ),
                      ),
                      child: Row(
                        children: [
                          const AmmoniteFossilGlyph(
                              size: 19, color: Color(0xFFD98A9E)),
                          const SizedBox(width: 9),
                          Expanded(
                            child: Text(
                              animal.period(lang)!,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                color: p.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],

                  // Tags Row
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        label: Text(habitat.name(lang)),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  HabitatDetailScreen(habitat: habitat),
                            ),
                          );
                        },
                      ),
                      Chip(label: Text(animal.category.label(lang))),
                      Chip(label: Text(role.badge(lang))),
                      if (superpower != null)
                        Chip(label: Text(superpower.title(lang))),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // 2-Tab Archival Dossier Navigation (Academic Edition)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: p.bgCard,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: p.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        _DetailTabButton(
                          active: _detailTab == 0,
                          label: lang.tr('الملف والرادار', 'Dossier & Radar'),
                          onTap: () => setState(() => _detailTab = 0),
                        ),
                        _DetailTabButton(
                          active: _detailTab == 1,
                          label: animal.isExtinct
                              ? lang.tr('سبب الانقراض', 'Extinction')
                              : lang.tr('التهديد والحماية', 'Stewardship'),
                          onTap: () => setState(() => _detailTab = 1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  if (_detailTab == 0) ...[
                    _SectionHeader(
                      icon: Icons.article_outlined,
                      title:
                          lang.tr('السجل العلمي والسلوكي', 'Archival Monograph'),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: p.bgCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: p.borderSubtle),
                      ),
                      child: Text(
                        animal.description(lang),
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.65,
                          color: p.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    _SectionHeader(
                      icon: Icons.straighten_rounded,
                      title: lang.tr('القياسات الحيوية', 'Biometric Ledger'),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _MetricTile(
                            icon: Icons.restaurant_rounded,
                            label: lang.tr('الغذاء', 'Diet'),
                            value: animal.diet(lang),
                            accent: p.secondaryAccent,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _MetricTile(
                            icon: Icons.speed_rounded,
                            label: lang.tr('السرعة', 'Velocity'),
                            value: animal.speed(lang),
                            accent: p.primaryAccent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _MetricTile(
                            icon: Icons.straighten_rounded,
                            label: lang.tr('الأبعاد', 'Dimensions'),
                            value: animal.size(lang),
                            accent: const Color(0xFF569DAA),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _MetricTile(
                            icon: Icons.scale_rounded,
                            label: lang.tr('الكتلة', 'Mass'),
                            value: animal.weight(lang),
                            accent: const Color(0xFFA27B9B),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _MetricTile(
                            icon: Icons.hourglass_bottom_rounded,
                            label: lang.tr('العمر', 'Longevity'),
                            value: animal.lifespan(lang),
                            accent: p.dangerAccent,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _MetricTile(
                            icon: Icons.wb_twilight_rounded,
                            label: lang.tr('النمط البيئي', 'Niche'),
                            value: animal.activity(lang),
                            accent: p.secondaryAccent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Clean, Zero-Clutter Deep Knowledge Vault Launcher (Anatomy, Humans, True Stories, Rare Trivia!)
                    DeepKnowledgeLauncherStrip(animal: animal, lang: lang),
                    const SizedBox(height: 22),

                    _SectionHeader(
                      icon: Icons.radar_rounded,
                      title: lang.tr(
                          'مخطط الرادار الخماسي', '5-Axis Capability Radar'),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: p.bgCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: p.borderSubtle),
                      ),
                      child: Column(
                        children: [
                          WildlifeRadarChart(
                            primary: animal.stats,
                            primaryColor: p.primaryAccent,
                            lang: lang,
                            size: 205,
                          ),
                          Divider(height: 24, color: p.borderSubtle),
                          _AnimatedTraitBar(
                            label:
                                lang.tr('السرعة والرشاقة', 'Speed & Agility'),
                            value: animal.stats.speed,
                            color: p.primaryAccent,
                          ),
                          const SizedBox(height: 10),
                          _AnimatedTraitBar(
                            label:
                                lang.tr('القوة الميكانيكية', 'Power & Defense'),
                            value: animal.stats.power,
                            color: p.dangerAccent,
                          ),
                          const SizedBox(height: 10),
                          _AnimatedTraitBar(
                            label: lang.tr(
                                'التخفي والتمويه', 'Stealth & Camouflage'),
                            value: animal.stats.stealth,
                            color: p.secondaryAccent,
                          ),
                          const SizedBox(height: 10),
                          _AnimatedTraitBar(
                            label: lang.tr(
                                'الذكاء والتكيف', 'Cognitive Adaptation'),
                            value: animal.stats.intelligence,
                            color: const Color(0xFF569DAA),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Archival Fact Plate
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: p.primaryAccent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: p.primaryAccent.withValues(alpha: 0.45)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SpecimenPlateTag(
                              code: 'ARCHIVAL DISCOVERY NOTE'),
                          const SizedBox(height: 8),
                          Text(
                            animal.fact(lang),
                            style: TextStyle(
                              fontSize: 14.5,
                              height: 1.6,
                              fontWeight: FontWeight.w600,
                              color: p.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    // TAB 1: EXTINCTION ROOT CAUSES, THREATS & PRACTICAL HUMAN PROTECTION!
                    _SectionHeader(
                      icon: Icons.shield_outlined,
                      title: lang.tr(
                        stewardship.rootCauseTitleAr,
                        stewardship.rootCauseTitleEn,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: p.bgCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color:
                              animal.conservation.color.withValues(alpha: 0.55),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 6-level IUCN Scale including EX!
                          Row(
                            children: [
                              for (final st in ConservationStatus.values)
                                Expanded(
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 1.5),
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 7),
                                    decoration: BoxDecoration(
                                      color: st == animal.conservation
                                          ? st.color
                                          : st.color.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(6),
                                      border: st == animal.conservation
                                          ? Border.all(
                                              color: p.textPrimary, width: 1.6)
                                          : null,
                                    ),
                                    child: Center(
                                      child: Text(
                                        st.code,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w900,
                                          color: st == animal.conservation
                                              ? Colors.white
                                              : st.color,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            animal.conservation.label(lang),
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: animal.conservation.color,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            lang.tr(
                              stewardship.rootCauseBodyAr,
                              stewardship.rootCauseBodyEn,
                            ),
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.6,
                              color: p.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Global Sanctuary / Lesson Learned Card
                    _InfoDeepCard(
                      icon: animal.isExtinct
                          ? Icons.lightbulb_outline_rounded
                          : Icons.public_rounded,
                      title: animal.isExtinct
                          ? lang.tr('الدرس البيئي المستفاد للبشرية اليوم',
                              'Ecological Lesson for Today')
                          : lang.tr('جهود الإنقاذ والمحميات العالمية القائمة',
                              'Global Sanctuary & Recovery Efforts'),
                      body: lang.tr(
                        stewardship.globalEffortsAr,
                        stewardship.globalEffortsEn,
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Actionable Checklist: How YOU Can Protect Survivors!
                    _SectionHeader(
                      icon: Icons.volunteer_activism_outlined,
                      title: lang.tr(
                        'كيف نساهم عملياً في حماية المتبقي والتوازن البيئي؟',
                        'Practical Actions You Can Take Today',
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: p.secondaryAccent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: p.secondaryAccent.withValues(alpha: 0.45)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final step in (lang.isAr
                              ? stewardship.userActionsAr
                              : stewardship.userActionsEn))
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.check_circle_rounded,
                                      size: 18, color: p.secondaryAccent),
                                  const SizedBox(width: 9),
                                  Expanded(
                                    child: Text(
                                      step,
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        height: 1.5,
                                        color: p.textPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: 6),
                          FilledButton.icon(
                            onPressed: () => app.togglePledge(animal.id),
                            style: FilledButton.styleFrom(
                              backgroundColor: isPledged
                                  ? p.secondaryAccent
                                  : p.primaryAccent,
                              foregroundColor: isPledged
                                  ? Colors.white
                                  : const Color(0xFF1A1204),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            icon: Icon(
                              isPledged
                                  ? Icons.verified_user_rounded
                                  : Icons.handshake_outlined,
                              size: 18,
                            ),
                            label: Text(
                              isPledged
                                  ? lang.tr('تم توقيع تعهّد الحماية الأخضر ✓',
                                      'Stewardship Pledge Signed ✓')
                                  : lang.tr('وقّع تعهّد حماية الطبيعة (+20 XP)',
                                      'Sign Conservation Pledge (+20 XP)'),
                              style:
                                  const TextStyle(fontWeight: FontWeight.w900),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Personal Field Journal
                    _SectionHeader(
                      icon: Icons.edit_note_rounded,
                      title: lang.tr(
                          'دفتر ملاحظات الباحث الشخصية', 'Field Journal Notes'),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: p.bgCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: p.borderSubtle),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextField(
                            controller: _noteCtrl,
                            maxLines: 3,
                            decoration: InputDecoration(
                              hintText: lang.tr(
                                'دوّن ملاحظاتك العلمية الخاصة حول هذا الكائن هنا...',
                                'Record your personal research notes here...',
                              ),
                              hintStyle: TextStyle(
                                fontSize: 12.5,
                                color: p.textSecondary,
                              ),
                              filled: true,
                              fillColor: p.bgDeep,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: p.borderSubtle),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          FilledButton.icon(
                            onPressed: () {
                              app.saveNote(animal.id, _noteCtrl.text);
                              FocusScope.of(context).unfocus();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(lang.tr(
                                      'تم حفظ الملاحظة في أرشيفك الميداني!',
                                      'Saved to your Field Archive!')),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            icon: const Icon(Icons.save_outlined, size: 18),
                            label: Text(
                              lang.tr('حفظ الملاحظة', 'Save Note'),
                              style:
                                  const TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  if (neighbors.isNotEmpty) ...[
                    const SizedBox(height: 26),
                    _SectionHeader(
                      icon: Icons.collections_bookmark_outlined,
                      title: animal.isExtinct
                          ? lang.tr(
                              'كائنات أخرى عاصرت نفس الحقبة الجيولوجية',
                              'Contemporaries from the Same Era')
                          : lang.tr('كائنات تعيش معه في ${habitat.nameAr}',
                              'Co-existing in ${habitat.nameEn}'),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 204,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: neighbors.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final neighbor = neighbors[index];
                          final neighborHero =
                              'neighbor_${animal.id}_${neighbor.id}';
                          return SizedBox(
                            width: 154,
                            child: AnimalGridCard(
                              animal: neighbor,
                              heroPrefix: 'neighbor_${animal.id}',
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => AnimalDetailScreen(
                                      animal: neighbor,
                                      heroTag: neighborHero,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ]),
              ),
            ),
    ];

    final scrollArea = CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: bodySlivers,
    );

    return Scaffold(
      backgroundColor: p.bgDeep,
      body: TopographicBackdrop(
        child: isWideDesktop
            ? Row(
                children: [
                  // Desktop Left Studio Pane: Sticky Full-HD Photo & Controls
                  SizedBox(
                    width: (MediaQuery.sizeOf(context).width * 0.42)
                        .clamp(380.0, 560.0),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        GestureDetector(
                          onTap: () => _openHdPhotoViewer(context, animal, lang),
                          child: Hero(
                            tag: widget.heroTag,
                            child: WildlifeArtImage(
                              assetPath: animal.imageAsset,
                              fallbackEmoji: animal.emoji,
                              gradientColors: habitat.colors,
                              emojiSize: 130,
                            ),
                          ),
                        ),
                        IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withValues(alpha: 0.40),
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.90),
                                ],
                                stops: const [0.0, 0.45, 1.0],
                              ),
                            ),
                          ),
                        ),
                        SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () => Navigator.of(context).pop(),
                                      child: const FrostedBadge(
                                        padding: EdgeInsets.all(10),
                                        child: Icon(
                                          Icons.arrow_back_ios_new_rounded,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    GestureDetector(
                                      onTap: () => _openHdPhotoViewer(
                                          context, animal, lang),
                                      child: const FrostedBadge(
                                        padding: EdgeInsets.all(10),
                                        child: Icon(Icons.zoom_in_rounded,
                                            size: 20, color: Colors.white),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onTap: () =>
                                          app.toggleMastered(animal.id),
                                      child: FrostedBadge(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 11, vertical: 10),
                                        child: Icon(
                                          isMastered
                                              ? Icons.verified_rounded
                                              : Icons
                                                  .check_circle_outline_rounded,
                                          size: 19,
                                          color: isMastered
                                              ? const Color(0xFFC89D54)
                                              : Colors.white,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onTap: () =>
                                          app.toggleFavorite(animal.id),
                                      child: FrostedBadge(
                                        padding: const EdgeInsets.all(10),
                                        child: Icon(
                                          isFav
                                              ? Icons.bookmark_rounded
                                              : Icons.bookmark_border_rounded,
                                          size: 20,
                                          color: isFav
                                              ? const Color(0xFFC89D54)
                                              : Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: [
                                        FrostedBadge(
                                          child: Text(
                                            WildlifeRepository.specimenCodeOf(
                                                animal),
                                            style: const TextStyle(
                                              fontSize: 11,
                                              letterSpacing: 0.9,
                                              fontWeight: FontWeight.w800,
                                              color: Color(0xFFC89D54),
                                            ),
                                          ),
                                        ),
                                        ConservationBadge(
                                          status: animal.conservation,
                                          lang: lang,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      animal.name(lang),
                                      style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.white,
                                        height: 1.15,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${animal.secondaryName(lang)}  •  ${animal.scientific}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontStyle: FontStyle.italic,
                                        color: Color(0xFFD6CEC0),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(width: 1, color: p.borderSubtle),
                  Expanded(child: scrollArea),
                ],
              )
            : scrollArea,
      ),
    );
  }
}

class _DetailTabButton extends StatelessWidget {
  final bool active;
  final String label;
  final VoidCallback onTap;

  const _DetailTabButton({
    required this.active,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 4),
          decoration: BoxDecoration(
            color: active ? p.primaryAccent : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Center(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: active
                    ? (p.isDark ? const Color(0xFF1A1204) : Colors.white)
                    : p.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoDeepCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _InfoDeepCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: p.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.borderSubtle),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: p.primaryAccent, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: p.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: p.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionHeader({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return Row(
      children: [
        Icon(icon, size: 19, color: p.primaryAccent),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w900,
              color: p.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color accent;

  const _MetricTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return Container(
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
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 15, color: accent),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: p.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: p.textPrimary,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedTraitBar extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _AnimatedTraitBar({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value / 100.0),
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeOutCubic,
      builder: (context, progress, _) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: p.textPrimary,
                    ),
                  ),
                ),
                Text(
                  '$value / 100',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 7,
                backgroundColor: p.borderSubtle,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ],
        );
      },
    );
  }
}
