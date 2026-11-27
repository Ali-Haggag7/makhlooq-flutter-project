import 'package:flutter/material.dart';
import '../data/deep_knowledge_engine.dart';
import '../models/wildlife_models.dart';
import '../theme/app_theme.dart';

/// Compact, zero-clutter 4-card progressive-disclosure launcher strip
/// placed inside AnimalDetailScreen. Tapping any tile opens an Apple-style
/// interactive DraggableScrollableSheet with all 4 deep scientific modules!
class DeepKnowledgeLauncherStrip extends StatelessWidget {
  final Animal animal;
  final AppLang lang;

  const DeepKnowledgeLauncherStrip({
    super.key,
    required this.animal,
    required this.lang,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    final items = [
      (
        0,
        Icons.accessibility_new_rounded,
        lang.tr('التشريح والعظام', 'Anatomy & Bones'),
        lang.tr('أرقام وإحصائيات دقيقة', 'Verified metrics'),
        p.primaryAccent,
      ),
      (
        1,
        Icons.handshake_rounded,
        lang.tr('علاقته بالبشر', 'Human Impact'),
        lang.tr('الطباع والفوائد العلمية', 'Safety & benefits'),
        p.secondaryAccent,
      ),
      (
        2,
        Icons.auto_stories_rounded,
        lang.tr('حكاية حقيقية', 'True Story'),
        lang.tr('موقف موثق بالتاريخ', 'Verified case'),
        const Color(0xFF569DAA),
      ),
      (
        3,
        Icons.diamond_outlined,
        lang.tr('حقائق نادرة', 'Rare Trivia'),
        lang.tr('معلومات لا يعرفها الأغلب', 'Little-known facts'),
        const Color(0xFFA27B9B),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.auto_awesome_rounded, size: 18, color: p.primaryAccent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                lang.tr('غرفة التعمّق العلمي (اضغط للاستكشاف)',
                    'Deep Knowledge Vault (Tap to Inspect)'),
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w900,
                  color: p.textPrimary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 9,
            crossAxisSpacing: 9,
            mainAxisExtent: 74,
          ),
          itemBuilder: (_, idx) {
            final (tabIdx, icon, title, sub, accent) = items[idx];
            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => showDeepKnowledgeSheet(
                context,
                animal: animal,
                lang: lang,
                initialSection: tabIdx,
              ),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
                decoration: BoxDecoration(
                  color: p.bgCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: accent.withValues(alpha: 0.35)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(icon, size: 19, color: accent),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w900,
                              color: p.textPrimary,
                            ),
                          ),
                          Text(
                            sub,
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
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

void showDeepKnowledgeSheet(
  BuildContext context, {
  required Animal animal,
  required AppLang lang,
  int initialSection = 0,
}) {
  final p = AppTheme.paletteOf(context);
  final profile = DeepKnowledgeEngine.profileFor(animal);
  int section = initialSection;

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheet) {
        final pills = [
          (0, Icons.accessibility_new_rounded, lang.tr('التشريح', 'Anatomy')),
          (1, Icons.handshake_rounded, lang.tr('البشر', 'Humans')),
          (2, Icons.auto_stories_rounded, lang.tr('القصة', 'Story')),
          (3, Icons.diamond_outlined, lang.tr('نادرة', 'Trivia')),
        ];

        return DraggableScrollableSheet(
          initialChildSize: 0.78,
          minChildSize: 0.52,
          maxChildSize: 0.94,
          builder: (_, scrollCtrl) => Container(
            decoration: BoxDecoration(
              color: p.bgDeep,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(28)),
              border: Border.all(color: p.borderSubtle),
            ),
            child: Column(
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
                // Sheet Header with Animal Thumbnail + Close
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          animal.imageAsset,
                          width: 46,
                          height: 46,
                          cacheWidth: 140,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              animal.name(lang),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: p.textPrimary,
                              ),
                            ),
                            Text(
                              animal.scientific,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                                color: p.primaryAccent,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: Icon(Icons.close_rounded, color: p.textSecondary),
                      ),
                    ],
                  ),
                ),

                // 4-Pill Smooth Section Switcher
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: p.bgCard,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: p.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        for (final (idx, icon, label) in pills)
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setSheet(() => section = idx),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 4),
                                decoration: BoxDecoration(
                                  color: section == idx
                                      ? p.primaryAccent
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      icon,
                                      size: 14,
                                      color: section == idx
                                          ? (p.isDark
                                              ? const Color(0xFF1A1204)
                                              : Colors.white)
                                          : p.textSecondary,
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        label,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                          color: section == idx
                                              ? (p.isDark
                                                  ? const Color(0xFF1A1204)
                                                  : Colors.white)
                                              : p.textSecondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Scrollable Module Body
                Expanded(
                  child: ListView(
                    controller: scrollCtrl,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(18, 4, 18, 32),
                    children: switch (section) {
                      0 => _buildAnatomyContent(profile, lang, p),
                      1 => _buildHumanContent(profile, lang, p),
                      2 => _buildStoryContent(profile, lang, p),
                      _ => _buildRareTriviaContent(profile, lang, p),
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

List<Widget> _buildAnatomyContent(
  DeepKnowledgeProfile profile,
  AppLang lang,
  AppPalette p,
) {
  final unc = profile.uncertaintyNote(lang);
  return [
    Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: p.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.primaryAccent.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.biotech_rounded, size: 18, color: p.primaryAccent),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  lang.tr('البنية التشريحية والهيكلية الموثقة',
                      'Verified Anatomical Blueprint'),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: p.primaryAccent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            profile.skeletonSummary(lang),
            style: TextStyle(
              fontSize: 14,
              height: 1.65,
              color: p.textPrimary,
            ),
          ),
        ],
      ),
    ),
    const SizedBox(height: 12),
    for (final m in profile.anatomyMetrics)
      Padding(
        padding: const EdgeInsets.only(bottom: 9),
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
              Text(
                m.label(lang),
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: p.textSecondary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                m.value(lang),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: p.textPrimary,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ),
    if (unc != null) ...[
      const SizedBox(height: 6),
      Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: p.primaryAccent.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: p.primaryAccent.withValues(alpha: 0.35)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.verified_user_outlined,
                size: 18, color: p.primaryAccent),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                unc,
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.55,
                  color: p.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  ];
}

List<Widget> _buildHumanContent(
  DeepKnowledgeProfile profile,
  AppLang lang,
  AppPalette p,
) {
  return [
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: p.secondaryAccent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: p.secondaryAccent.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Icon(Icons.shield_outlined, size: 19, color: p.secondaryAccent),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              profile.temperamentBadge(lang),
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w900,
                color: p.textPrimary,
              ),
            ),
          ),
        ],
      ),
    ),
    const SizedBox(height: 12),
    _VaultTextCard(
      icon: Icons.people_outline_rounded,
      title: lang.tr('علاقته بالبشر والتعامل الآمن',
          'Human Relationship & Coexistence'),
      body: profile.humanRelation(lang),
      accent: p.primaryAccent,
    ),
    const SizedBox(height: 12),
    _VaultTextCard(
      icon: Icons.medical_services_outlined,
      title: lang.tr('كيف يستفيد البشر والعلوم والبيئة منه؟',
          'Scientific, Medical & Ecological Benefits'),
      body: profile.humanBenefit(lang),
      accent: p.secondaryAccent,
    ),
  ];
}

List<Widget> _buildStoryContent(
  DeepKnowledgeProfile profile,
  AppLang lang,
  AppPalette p,
) {
  return [
    Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: p.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.primaryAccent.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: p.primaryAccent.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              lang.tr('واقعة علمية / تاريخية موثقة', 'VERIFIED DOCUMENTED CASE'),
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w900,
                color: p.primaryAccent,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            profile.storyTitle(lang),
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
              color: p.textPrimary,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            profile.storyBody(lang),
            style: TextStyle(
              fontSize: 14.5,
              height: 1.75,
              color: p.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.menu_book_rounded, size: 15, color: p.textSecondary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${lang.tr("المصدر:", "Source:")} ${profile.storySource(lang)}',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: p.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ];
}

List<Widget> _buildRareTriviaContent(
  DeepKnowledgeProfile profile,
  AppLang lang,
  AppPalette p,
) {
  final facts = profile.rareFacts(lang);
  return [
    for (int i = 0; i < facts.length; i++)
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: p.bgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: p.borderSubtle),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: p.primaryAccent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Center(
                  child: Text(
                    '0${i + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: p.primaryAccent,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  facts[i],
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.65,
                    color: p.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
  ];
}

class _VaultTextCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final Color accent;

  const _VaultTextCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.accent,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 19, color: accent),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: p.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: TextStyle(
              fontSize: 14,
              height: 1.65,
              color: p.textPrimary.withValues(alpha: 0.92),
            ),
          ),
        ],
      ),
    );
  }
}

