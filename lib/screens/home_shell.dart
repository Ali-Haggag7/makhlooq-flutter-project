import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/museum_glyphs.dart';
import '../widgets/wildlife_widgets.dart';
import 'animal_detail_screen.dart';
import 'atlas_screen.dart';
import 'explore_screen.dart';
import 'favorites_screen.dart';
import 'live_planet_explorer_screen.dart';
import 'red_list_screen.dart';
import 'world_map_screen.dart';

/// Responsive Museum Shell (Academic Edition):
/// - Mobile (< 900px): Floating frosted bottom navigation dock (4 Core Tabs).
/// - Laptop/Desktop/Tablet (>= 900px): Adaptive Studio NavigationRail +
///   Global Keyboard Shortcuts (Ctrl+K Command Palette, Ctrl+T Theme Switch, Alt+1..4 Tabs).
class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  void _openQuickCommandPalette(BuildContext context) {
    final lang = AppScope.of(context).lang;
    final p = AppTheme.paletteOf(context);
    String query = '';

    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlg) {
          final lq = query.trim().toLowerCase();
          final matches = lq.isEmpty
              ? WildlifeRepository.spotlights.take(8).toList()
              : WildlifeRepository.animals
                  .where((a) =>
                      a.nameAr.toLowerCase().contains(lq) ||
                      a.nameEn.toLowerCase().contains(lq) ||
                      a.scientific.toLowerCase().contains(lq))
                  .take(12)
                  .toList();

          return Dialog(
            backgroundColor: p.bgDeep,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(color: p.primaryAccent.withValues(alpha: 0.5)),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560, maxHeight: 540),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      autofocus: true,
                      onChanged: (v) => setDlg(() => query = v),
                      decoration: InputDecoration(
                        hintText: lang.tr(
                          'ابحث سريعاً في الـ 200 كائن والمختبرات (Ctrl+K)...',
                          'Quick Spotlight search across 200 species & labs (Ctrl+K)...',
                        ),
                        prefixIcon:
                            Icon(Icons.search_rounded, color: p.primaryAccent),
                        filled: true,
                        fillColor: p.bgCard,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        ActionChip(
                          avatar: Icon(Icons.public_rounded,
                              size: 15, color: p.primaryAccent),
                          label: Text(lang.tr('مستكشف أونلاين 1.5M+', 'Live 1.5M+ API')),
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (_) =>
                                    const LivePlanetExplorerScreen()));
                          },
                        ),
                        ActionChip(
                          avatar: Icon(Icons.shield_rounded,
                              size: 15, color: p.dangerAccent),
                          label: Text(lang.tr('القائمة الحمراء IUCN', 'IUCN Red List')),
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (_) => const RedListScreen()));
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: ListView.separated(
                        itemCount: matches.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 6),
                        itemBuilder: (_, idx) {
                          final a = matches[idx];
                          final hab = WildlifeRepository.habitatOf(a);
                          return ListTile(
                            dense: true,
                            tileColor: p.bgCard,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: SizedBox(
                                width: 42,
                                height: 42,
                                child: WildlifeArtImage(
                                  assetPath: a.imageAsset,
                                  fallbackEmoji: a.emoji,
                                  gradientColors: hab.colors,
                                  emojiSize: 18,
                                  cacheWidth: 110,
                                ),
                              ),
                            ),
                            title: Text(
                              a.name(lang),
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: p.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              '${a.scientific} • ${hab.name(lang)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 11, color: p.textSecondary),
                            ),
                            onTap: () {
                              Navigator.of(ctx).pop();
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => AnimalDetailScreen(
                                    animal: a,
                                    heroTag: 'cmd_${a.id}',
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lang = app.lang;
    final p = AppTheme.paletteOf(context);
    final tab = app.currentTab;
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    const pages = [
      ExploreScreen(),
      WorldMapScreen(),
      AtlasScreen(),
      FavoritesScreen(),
    ];

    final navItems = [
      (Icons.explore_outlined, Icons.explore_rounded, lang.tr('استكشف', 'Explore'), 0),
      (Icons.public_outlined, Icons.public_rounded, lang.tr('الخريطة', 'Map'), 0),
      (Icons.grid_view_outlined, Icons.grid_view_rounded, lang.tr('الأطلس', 'Atlas'), 0),
      (Icons.workspace_premium_outlined, Icons.workspace_premium_rounded, lang.tr('ملفي', 'Passport'), app.favorites.length),
    ];

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.keyK, control: true): () =>
            _openQuickCommandPalette(context),
        const SingleActivator(LogicalKeyboardKey.keyT, control: true):
            app.toggleThemeMode,
        const SingleActivator(LogicalKeyboardKey.digit1, alt: true): () =>
            app.setTab(0),
        const SingleActivator(LogicalKeyboardKey.digit2, alt: true): () =>
            app.setTab(1),
        const SingleActivator(LogicalKeyboardKey.digit3, alt: true): () =>
            app.setTab(2),
        const SingleActivator(LogicalKeyboardKey.digit4, alt: true): () =>
            app.setTab(3),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: p.bgDeep,
          extendBody: !isDesktop,
          body: isDesktop
              ? Row(
                  children: [
                    // Desktop Studio NavigationRail
                    Container(
                      width: 102,
                      decoration: BoxDecoration(
                        color: p.bgSurface,
                        border: BorderDirectional(
                          end: BorderSide(color: p.borderSubtle),
                        ),
                      ),
                      child: SafeArea(
                        child: Column(
                          children: [
                            const SizedBox(height: 14),
                            Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: p.primaryAccent.withValues(
                                        alpha: p.isDark ? 0.18 : 0.22),
                                    blurRadius: 16,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                'assets/branding/makhlooq_emblem_transparent.png',
                                fit: BoxFit.contain,
                                filterQuality: FilterQuality.high,
                                isAntiAlias: true,
                                cacheWidth: 160,
                                errorBuilder: (_, _, _) => Center(
                                  child: CompassRoseGlyph(
                                      size: 28, color: p.primaryAccent),
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              lang.tr('مَخلوق', 'MAKHLOOQ'),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                color: p.primaryAccent,
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Quick Command Palette Button (Ctrl+K)
                            Tooltip(
                              message:
                                  lang.tr('بحث سريع (Ctrl+K)', 'Quick Search (Ctrl+K)'),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () => _openQuickCommandPalette(context),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: p.primaryAccent.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: p.primaryAccent
                                          .withValues(alpha: 0.45),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(Icons.search_rounded,
                                          size: 19, color: p.primaryAccent),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Ctrl+K',
                                        style: TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w900,
                                          color: p.primaryAccent,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Expanded(
                              child: ListView.separated(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                itemCount: navItems.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 6),
                                itemBuilder: (_, i) {
                                  final item = navItems[i];
                                  final sel = tab == i;
                                  return InkWell(
                                    borderRadius: BorderRadius.circular(14),
                                    onTap: () => app.setTab(i),
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 200),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 11, horizontal: 4),
                                      decoration: BoxDecoration(
                                        color: sel
                                            ? p.primaryAccent
                                                .withValues(alpha: 0.18)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(14),
                                        border: sel
                                            ? Border.all(
                                                color: p.primaryAccent
                                                    .withValues(alpha: 0.45))
                                            : null,
                                      ),
                                      child: Column(
                                        children: [
                                          Icon(
                                            sel ? item.$2 : item.$1,
                                            size: 22,
                                            color: sel
                                                ? p.primaryAccent
                                                : p.textSecondary,
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            item.$3,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 10.5,
                                              fontWeight: sel
                                                  ? FontWeight.w900
                                                  : FontWeight.w600,
                                              color: sel
                                                  ? p.primaryAccent
                                                  : p.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            // Quick Desktop Studio Theme & Lang Toggles
                            IconButton(
                              tooltip: lang.tr('تبديل الثيم (Ctrl+T)',
                                  'Toggle Theme (Ctrl+T)'),
                              onPressed: app.toggleThemeMode,
                              icon: Icon(
                                app.isDarkBasalt
                                    ? Icons.menu_book_rounded
                                    : Icons.nights_stay_rounded,
                                color: p.primaryAccent,
                              ),
                            ),
                            TextButton(
                              onPressed: app.toggleLanguage,
                              child: Text(
                                lang.isAr ? 'EN' : 'عربي',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  color: p.primaryAccent,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: IndexedStack(
                        index: tab,
                        children: pages,
                      ),
                    ),
                  ],
                )
              : IndexedStack(
                  index: tab,
                  children: pages,
                ),
          bottomNavigationBar: isDesktop
              ? null
              : SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                        child: Container(
                          height: 66,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            color: p.bgSurface.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: p.borderSubtle),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                    alpha: p.isDark ? 0.45 : 0.12),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              for (int i = 0; i < navItems.length; i++)
                                _NavButton(
                                  selected: tab == i,
                                  icon: navItems[i].$1,
                                  activeIcon: navItems[i].$2,
                                  label: navItems[i].$3,
                                  badgeCount: navItems[i].$4,
                                  onTap: () => app.setTab(i),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final bool selected;
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final int badgeCount;
  final VoidCallback onTap;

  const _NavButton({
    required this.selected,
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.onTap,
    this.badgeCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
          decoration: BoxDecoration(
            color: selected
                ? p.primaryAccent.withValues(alpha: 0.18)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    selected ? activeIcon : icon,
                    size: 21,
                    color: selected ? p.primaryAccent : p.textSecondary,
                  ),
                  if (badgeCount > 0)
                    Positioned(
                      right: -8,
                      top: -4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 1),
                        decoration: BoxDecoration(
                          color: p.dangerAccent,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          '$badgeCount',
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: selected ? p.primaryAccent : p.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
