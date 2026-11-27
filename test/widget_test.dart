import 'dart:io';
import 'package:animals_world/data/wildlife_repository.dart';
import 'package:animals_world/main.dart';
import 'package:animals_world/models/wildlife_models.dart';
import 'package:animals_world/screens/atlas_screen.dart';
import 'package:animals_world/screens/favorites_screen.dart';
import 'package:animals_world/screens/live_planet_explorer_screen.dart';
import 'package:animals_world/screens/red_list_screen.dart';
import 'package:animals_world/screens/world_map_screen.dart';
import 'package:animals_world/services/live_wildlife_service.dart';
import 'package:animals_world/state/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Makhlooq Academic Edition: 200 unique species, 11 biomes & offline assets',
      () {
    expect(WildlifeRepository.habitats.length, 11);
    expect(WildlifeRepository.animals.length, 200);

    final seenIds = <String>{};
    for (final a in WildlifeRepository.animals) {
      expect(seenIds.add(a.id), isTrue, reason: 'Duplicate animal id: ${a.id}');
      expect(
        File(a.imageAsset).existsSync(),
        isTrue,
        reason: 'Missing offline photo for ${a.id}: ${a.imageAsset}',
      );
    }

    for (final h in WildlifeRepository.habitats) {
      final inBiome = WildlifeRepository.byHabitat(h.id);
      for (final c in AnimalCategory.values) {
        expect(
          inBiome.any((a) => a.category == c),
          isTrue,
          reason: 'Biome ${h.id} must cover category ${c.name}',
        );
      }
    }
  });

  testWidgets('Academic Edition Mobile & Desktop 4-Tab Navigation (No Arena)',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final controller = AppController();
    await tester.pumpWidget(AnimalsWorldApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('مَخلوق'), findsOneWidget);
    await tester.tap(find.text('مَخلوق'));
    await tester.pumpAndSettle();

    // Verify 4 core tabs exist and Arena tab is completely removed
    expect(find.text('استكشف'), findsOneWidget);
    expect(find.text('الخريطة'), findsOneWidget);
    expect(find.text('الأطلس'), findsOneWidget);
    expect(find.text('ملفي'), findsOneWidget);
    expect(find.text('الساحة'), findsNothing);

    // Toggle light/dark theme cleanly
    expect(controller.isDarkBasalt, isTrue);
    await tester.tap(find.byIcon(Icons.menu_book_rounded));
    await tester.pumpAndSettle();
    expect(controller.isDarkBasalt, isFalse);

    // Desktop Studio Mode (>= 900px) renders NavigationRail with Ctrl+K
    tester.view.physicalSize = const Size(1280, 800);
    await tester.pumpAndSettle();
    expect(find.text('Ctrl+K'), findsOneWidget);
  });

  testWidgets('All Academic Edition screens render with zero overflows & safe API rules',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final controller = AppController();

    for (final screen in const [
      WorldMapScreen(),
      AtlasScreen(),
      RedListScreen(),
      LivePlanetExplorerScreen(),
      FavoritesScreen(),
    ]) {
      await tester.pumpWidget(
        AppScope(
          controller: controller,
          child: MaterialApp(home: Scaffold(body: screen)),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    // Verify safety shield & dynamic taxonomic grouping
    expect(LiveWildlifeService.isBlockedQuery('nsfw'), isTrue);
    expect(LiveWildlifeService.resolveLocalArabicTaxon('قطة'), 'Felis');
    expect(LiveWildlifeService.matchesSelectedGroup(47273, 47273), isTrue);
    expect(LiveWildlifeService.matchesSelectedGroup(47273, 41944), isFalse);
  });
}
