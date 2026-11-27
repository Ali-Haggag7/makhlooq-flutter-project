import 'package:flutter/material.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/wildlife_widgets.dart';
import 'animal_detail_screen.dart';

class _GuidedExpedition {
  final String id;
  final IconData icon;
  final Color accent;
  final String titleAr;
  final String titleEn;
  final String subtitleAr;
  final String subtitleEn;
  final List<String> animalIds;

  const _GuidedExpedition({
    required this.id,
    required this.icon,
    required this.accent,
    required this.titleAr,
    required this.titleEn,
    required this.subtitleAr,
    required this.subtitleEn,
    required this.animalIds,
  });
}

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  static const List<_GuidedExpedition> _expeditions = [
    _GuidedExpedition(
      id: 'exp_deep_ocean',
      icon: Icons.waves_rounded,
      accent: Color(0xFF38BDF8),
      titleAr: 'أعاجيب أعماق المحيط والفيزياء البحرية',
      titleEn: 'Deep Ocean & Marine Physics Wonders',
      subtitleAr: 'من الفقاعة الشمسية للروبيان المسدسي إلى الأخطبوط المقلّد والخالد',
      subtitleEn: 'From cavitation shrimp to mimic octopuses & immortal jellyfish',
      animalIds: [
        'pistol_shrimp',
        'mimic_octopus',
        'vampire_squid',
        'goblin_shark',
        'gulper_eel',
        'blue_dragon',
        'immortal_jellyfish',
      ],
    ),
    _GuidedExpedition(
      id: 'exp_venom_stealth',
      icon: Icons.science_rounded,
      accent: Color(0xFFD96B43),
      titleAr: 'ترسانة السموم والقتل والتمويه الخارق',
      titleEn: 'Masters of Venom, Ambush & Stealth',
      subtitleAr: 'أخطر وأذكى تكتيكات الصيد والهروب الكيميائي في البر والبحر',
      subtitleEn: 'Deadliest toxins, boiling cannons & optical camouflage tactics',
      animalIds: [
        'box_jellyfish',
        'cone_snail',
        'blue_ringed_octopus',
        'stonefish',
        'bombardier_beetle',
        'bullet_ant',
        'jewel_wasp',
      ],
    ),
    _GuidedExpedition(
      id: 'exp_arab_treasures',
      icon: Icons.wb_sunny_rounded,
      accent: Color(0xFFC89D54),
      titleAr: 'كنوز مصر والجزيرة العربية والبحر الأحمر',
      titleEn: 'Treasures of Egypt, Arabia & the Red Sea',
      subtitleAr: 'المها العربي والوعل النوبي والوشق المصري وعروس البحر الأحمر',
      subtitleEn: 'Arabian Oryx, Nubian Ibex, Egyptian Caracal & Red Sea Dugong',
      animalIds: [
        'arabian_oryx',
        'arabian_leopard',
        'nubian_ibex',
        'caracal',
        'arabian_wolf',
        'dugong',
        'sacred_ibis',
        'spiny_tailed_lizard',
      ],
    ),
    _GuidedExpedition(
      id: 'exp_prehistoric',
      icon: Icons.history_edu_rounded,
      accent: Color(0xFFB56576),
      titleAr: 'عمالقة ما قبل التاريخ (540 مليون سنة)',
      titleEn: 'Prehistoric Titans Across Deep Time',
      subtitleAr: 'ساركوسوكس، أرجنتينوسورس، هيليكوبريون، سبينوصور، وتي ريكس',
      subtitleEn: 'SuperCroc, Argentinosaurus, Helicoprion, Spinosaurus & T. rex',
      animalIds: [
        'sarcosuchus',
        'argentinosaurus',
        'helicoprion',
        'liopleurodon',
        'therizinosaurus',
        'spinosaurus',
        'tyrannosaurus',
        'megalodon',
      ],
    ),
    _GuidedExpedition(
      id: 'exp_extremophiles',
      icon: Icons.biotech_rounded,
      accent: Color(0xFF4F8A6F),
      titleAr: 'سادة البقاء في الفضاء والقطب والأعماق',
      titleEn: 'Extreme Survival & Space-Proof Micro-Life',
      subtitleAr: 'دب الماء التارديغراد، غرير العسل، ملاك البحر، وسمكة الجريث',
      subtitleEn: 'Tardigrades, Honey Badger, Sea Angel & Slime-Cannon Hagfish',
      animalIds: [
        'tardigrade',
        'honey_badger',
        'sea_angel',
        'beluga_whale',
        'hagfish',
        'sea_cucumber',
      ],
    ),
  ];

  (String, IconData) _explorerRank(int level, AppLang lang) {
    if (level >= 6) {
      return (
        lang.tr('مرجع عالمي في علم الحيوان', 'Global Zoology Authority'),
        Icons.workspace_premium_rounded,
      );
    }
    if (level >= 4) {
      return (
        lang.tr('خبير الحياة البرية', 'Master Wildlife Naturalist'),
        Icons.explore_rounded,
      );
    }
    if (level >= 2) {
      return (
        lang.tr('باحث ميداني متقدم', 'Field Expedition Researcher'),
        Icons.eco_rounded,
      );
    }
    return (
      lang.tr('مستكشف صاعد', 'Rising Explorer'),
      Icons.spa_rounded,
    );
  }

  void _openExpeditionSheet(
    BuildContext context,
    _GuidedExpedition exp,
    AppLang lang,
  ) {
    final app = AppScope.of(context);
    final p = AppTheme.paletteOf(context);
    final list = exp.animalIds
        .map(WildlifeRepository.animalById)
        .whereType<Animal>()
        .toList();
    final completed = app.completedExpeditions.contains(exp.id);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.bgDeep,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.80,
        maxChildSize: 0.94,
        builder: (_, sc) => Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: p.borderSubtle,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: exp.accent.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(exp.icon, color: exp.accent),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lang.tr(exp.titleAr, exp.titleEn),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: p.textPrimary,
                          ),
                        ),
                        Text(
                          lang.tr(exp.subtitleAr, exp.subtitleEn),
                          style: TextStyle(
                            fontSize: 11.5,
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
              child: ListView.separated(
                controller: sc,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                itemCount: list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (_, idx) {
                  final a = list[idx];
                  return ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(color: p.borderSubtle),
                    ),
                    tileColor: p.bgCard,
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        a.imageAsset,
                        width: 48,
                        height: 48,
                        cacheWidth: 140,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      '${idx + 1}. ${a.name(lang)}',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: p.textPrimary,
                      ),
                    ),
                    subtitle: Text(
                      a.recordBadge(lang) ?? a.scientific,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11.5, color: p.textSecondary),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios_rounded,
                        size: 15, color: exp.accent),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => AnimalDetailScreen(
                            animal: a,
                            heroTag: 'exp_${exp.id}_${a.id}',
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: completed
                        ? null
                        : () {
                            app.completeExpedition(exp.id);
                            Navigator.of(ctx).pop();
                          },
                    icon: Icon(completed
                        ? Icons.verified_rounded
                        : Icons.flag_rounded),
                    label: Text(
                      completed
                          ? lang.tr('أُتمّت هذه الرحلة العلمية ✓',
                              'Expedition Completed ✓')
                          : lang.tr('ختم إتمام الرحلة (+35 XP)',
                              'Stamp Expedition Complete (+35 XP)'),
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

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lang = app.lang;
    final p = AppTheme.paletteOf(context);
    final (rankTitle, rankIcon) = _explorerRank(app.explorerLevel, lang);

    final favAnimals = app.favorites
        .map(WildlifeRepository.animalById)
        .whereType<Animal>()
        .toList();

    final recentAnimals = app.recentlyViewed
        .map(WildlifeRepository.animalById)
        .whereType<Animal>()
        .toList();

    final notedEntries = app.fieldNotes.entries
        .map((e) => (WildlifeRepository.animalById(e.key), e.value))
        .where((pair) => pair.$1 != null)
        .toList();

    final totalSpecies = WildlifeRepository.animals.length;
    final discoveredIds = {...app.favorites, ...app.recentlyViewed, ...app.mastered};
    final discoveredAnimals = discoveredIds
        .map(WildlifeRepository.animalById)
        .whereType<Animal>()
        .toList();
    final stampedBiomes = discoveredAnimals.map((a) => a.habitatId).toSet();

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lang.tr('جواز المستكشف والأختام ومفضلتي',
                        'Naturalist Passport, Stamps & Saved'),
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                      color: p.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Explorer Level & XP Passport Card
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1F3A2F), Color(0xFF14120F)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: p.primaryAccent.withValues(alpha: 0.48),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: p.primaryAccent.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: p.primaryAccent.withValues(alpha: 0.5),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Lv.${app.explorerLevel}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFFC89D54),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(rankIcon,
                                          size: 17,
                                          color: const Color(0xFFC89D54)),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          rankTitle,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 15.5,
                                            fontWeight: FontWeight.w900,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    lang.tr(
                                      '${app.xp} XP • اكتشفت ${discoveredIds.length}/$totalSpecies • أختام ${stampedBiomes.length}/${WildlifeRepository.habitats.length}',
                                      '${app.xp} XP • Explored ${discoveredIds.length}/$totalSpecies • Stamps ${stampedBiomes.length}/${WildlifeRepository.habitats.length}',
                                    ),
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: Color(0xFFC9C0B1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                            value: app.levelProgress,
                            minHeight: 8,
                            backgroundColor:
                                Colors.white.withValues(alpha: 0.12),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFFC89D54)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Brass Expedition Biome Stamps
                  Row(
                    children: [
                      Icon(Icons.approval_rounded,
                          color: p.primaryAccent, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          lang.tr(
                            'أختام الرحلات البيئية (${stampedBiomes.length}/${WildlifeRepository.habitats.length})',
                            'Biome Expedition Stamps (${stampedBiomes.length}/${WildlifeRepository.habitats.length})',
                          ),
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w900,
                            color: p.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 82,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: WildlifeRepository.habitats.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, idx) {
                        final hab = WildlifeRepository.habitats[idx];
                        final stamped = stampedBiomes.contains(hab.id);
                        return Container(
                          width: 112,
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: stamped
                                ? p.primaryAccent.withValues(alpha: 0.15)
                                : p.bgCard,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: stamped
                                  ? p.primaryAccent.withValues(alpha: 0.65)
                                  : p.borderSubtle,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                stamped
                                    ? Icons.verified_rounded
                                    : Icons.explore_off_rounded,
                                size: 22,
                                color: stamped
                                    ? p.primaryAccent
                                    : p.textSecondary.withValues(alpha: 0.45),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                hab.name(lang),
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  color: stamped
                                      ? p.textPrimary
                                      : p.textSecondary,
                                  height: 1.15,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Curated Guided Expeditions (Story Tours!)
                  Row(
                    children: [
                      Icon(Icons.route_rounded,
                          color: p.secondaryAccent, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          lang.tr('جولات استكشافية قصصية منظّمة',
                              'Curated Guided Expeditions'),
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w900,
                            color: p.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 124,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _expeditions.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (_, idx) {
                        final exp = _expeditions[idx];
                        final done = app.completedExpeditions.contains(exp.id);
                        return GestureDetector(
                          onTap: () => _openExpeditionSheet(context, exp, lang),
                          child: Container(
                            width: 224,
                            padding: const EdgeInsets.all(13),
                            decoration: BoxDecoration(
                              color: p.bgCard,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: exp.accent.withValues(alpha: 0.5),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(exp.icon, color: exp.accent, size: 20),
                                    const SizedBox(width: 7),
                                    Text(
                                      lang.tr('${exp.animalIds.length} محطات',
                                          '${exp.animalIds.length} Stops'),
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        color: exp.accent,
                                      ),
                                    ),
                                    const Spacer(),
                                    if (done)
                                      Icon(Icons.verified_rounded,
                                          size: 16, color: p.secondaryAccent),
                                  ],
                                ),
                                Text(
                                  lang.tr(exp.titleAr, exp.titleEn),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w900,
                                    color: p.textPrimary,
                                    height: 1.25,
                                  ),
                                ),
                                Text(
                                  lang.tr(exp.subtitleAr, exp.subtitleEn),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    color: p.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Achievements Badges Grid (Crisp Icons!)
                  Row(
                    children: [
                      Icon(Icons.military_tech_rounded,
                          color: p.primaryAccent, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          lang.tr('لوحة الأوسمة والإنجازات',
                              'Achievements & Medals'),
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
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 114,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: AppController.achievementsCatalog.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (_, idx) {
                        final ach = AppController.achievementsCatalog[idx];
                        final unlocked = ach.isUnlocked(app);
                        return Container(
                          width: 162,
                          padding: const EdgeInsets.all(11),
                          decoration: BoxDecoration(
                            color: unlocked
                                ? p.primaryAccent.withValues(alpha: 0.14)
                                : p.bgCard,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: unlocked
                                  ? p.primaryAccent.withValues(alpha: 0.55)
                                  : p.borderSubtle,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(
                                    ach.icon,
                                    size: 23,
                                    color: unlocked
                                        ? p.primaryAccent
                                        : p.textSecondary
                                            .withValues(alpha: 0.45),
                                  ),
                                  Icon(
                                    unlocked
                                        ? Icons.verified_rounded
                                        : Icons.lock_outline_rounded,
                                    size: 16,
                                    color: unlocked
                                        ? p.primaryAccent
                                        : p.textSecondary
                                            .withValues(alpha: 0.35),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ach.title(lang),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w800,
                                      color: unlocked
                                          ? p.textPrimary
                                          : p.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    ach.desc(lang),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      height: 1.2,
                                      color: p.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  // Personal Field Notes Section
                  if (notedEntries.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Icon(Icons.edit_note_rounded,
                            color: p.primaryAccent, size: 21),
                        const SizedBox(width: 7),
                        Text(
                          lang.tr('ملاحظاتي الميدانية المحفوظة',
                              'Saved Field Notes'),
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w900,
                            color: p.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    for (final entry in notedEntries)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: BorderSide(color: p.borderSubtle),
                          ),
                          tileColor: p.bgCard,
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(9),
                            child: Image.asset(
                              entry.$1!.imageAsset,
                              width: 44,
                              height: 44,
                              cacheWidth: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            entry.$1!.name(lang),
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: p.textPrimary,
                            ),
                          ),
                          subtitle: Text(
                            entry.$2,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: p.textSecondary),
                          ),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => AnimalDetailScreen(
                                  animal: entry.$1!,
                                  heroTag: 'note_${entry.$1!.id}',
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                  ],

                  if (recentAnimals.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Icon(Icons.history_rounded,
                            color: p.primaryAccent, size: 20),
                        const SizedBox(width: 7),
                        Text(
                          lang.tr('شاهدتها مؤخراً', 'Recently Viewed'),
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w900,
                            color: p.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 84,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: recentAnimals.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final item = recentAnimals[index];
                          final hab = WildlifeRepository.habitatOf(item);
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => AnimalDetailScreen(
                                    animal: item,
                                    heroTag: 'recent_${item.id}',
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              width: 185,
                              padding: const EdgeInsets.all(8),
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
                                      width: 60,
                                      height: double.infinity,
                                      child: Hero(
                                        tag: 'recent_${item.id}',
                                        child: WildlifeArtImage(
                                          assetPath: item.imageAsset,
                                          fallbackEmoji: item.emoji,
                                          gradientColors: hab.colors,
                                          emojiSize: 26,
                                          cacheWidth: 160,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 9),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          item.name(lang),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w800,
                                            color: p.textPrimary,
                                          ),
                                        ),
                                        Text(
                                          hab.name(lang),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 11,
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
                  ],

                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Icon(Icons.bookmark_rounded,
                          color: p.primaryAccent, size: 20),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          lang.tr('العينات المحفوظة (${favAnimals.length})',
                              'Saved Specimens (${favAnimals.length})'),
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
                  ),
                ],
              ),
            ),
          ),
          if (favAnimals.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 90),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.bookmark_border_rounded,
                          size: 48, color: p.textSecondary),
                      const SizedBox(height: 10),
                      Text(
                        lang.tr('قائمة المحفوظات فارغة حالياً',
                            'No saved specimens yet'),
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: p.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 115),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 230,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.78,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final animal = favAnimals[index];
                    final heroTag = 'fav_${animal.id}';
                    return AnimalGridCard(
                      animal: animal,
                      heroPrefix: 'fav',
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
                  childCount: favAnimals.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
