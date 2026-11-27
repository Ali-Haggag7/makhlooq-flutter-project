import '../models/wildlife_models.dart';
import 'animals_part1.dart';
import 'animals_part2.dart';
import 'animals_part3.dart';
import 'animals_part4.dart';
import 'animals_v5_expansion.dart';
import 'discoveries_animals_data.dart';
import 'extinct_animals_data.dart';
import 'habitats_data.dart';

export 'habitats_data.dart';

enum TrophicRole { apex, hunter, herbivoreEngineer }

extension TrophicRoleX on TrophicRole {
  String title(AppLang lang) => switch (this) {
        TrophicRole.apex =>
          lang.tr('مفترسات القمة (المستوى الأعلى)', 'Apex Predators (Top Tier)'),
        TrophicRole.hunter => lang.tr(
            'الصيادون التكتيكيون والمستهلكون الثانويون',
            'Tactical Hunters & Mesopredators'),
        TrophicRole.herbivoreEngineer => lang.tr(
            'العواشب والملقّحات ومهندسو النظام البيئي',
            'Herbivores, Pollinators & Eco-Engineers'),
      };

  String badge(AppLang lang) => switch (this) {
        TrophicRole.apex => lang.tr('مفترس قمة', 'Apex Predator'),
        TrophicRole.hunter => lang.tr('صياد متخصص', 'Specialist Hunter'),
        TrophicRole.herbivoreEngineer =>
          lang.tr('عمود توازن بيئي', 'Ecosystem Pillar'),
      };
}

class WildlifeRepository {
  WildlifeRepository._();

  static const List<Habitat> habitats = kHabitats;

  /// All creatures in the entire archive (200 Species: Living + Modern Discoveries + Extinct Titans + v5.0 Deep Marine & Extremes)
  static final List<Animal> animals = List.unmodifiable([
    ...kAnimalsPart1,
    ...kAnimalsPart2,
    ...kAnimalsPart3,
    ...kAnimalsPart4,
    ...kDiscoveriesAnimals,
    ...kExtinctAnimals,
    ...kAnimalsV5Expansion,
  ]);

  static final List<Animal> livingAnimals =
      animals.where((a) => !a.isExtinct).toList(growable: false);

  static final List<Animal> extinctAnimals =
      animals.where((a) => a.isExtinct).toList(growable: false);

  static final List<Animal> discoveriesAndFossils =
      animals.where((a) => a.discoveryBadge != null).toList(growable: false);

  static final Map<String, Habitat> _habitatById = {
    for (final h in habitats) h.id: h,
  };

  static final Map<String, Animal> _animalById = {
    for (final a in animals) a.id: a,
  };

  static final Map<String, int> _specimenIndexById = {
    for (int i = 0; i < animals.length; i++) animals[i].id: i + 1,
  };

  static String specimenCodeOf(Animal a) {
    final idx = _specimenIndexById[a.id] ?? 1;
    final prefix = a.isExtinct ? 'FOSSIL' : 'SPEC';
    return '$prefix № ${idx.toString().padLeft(3, '0')}';
  }

  static Habitat habitatOf(Animal animal) =>
      _habitatById[animal.habitatId] ?? habitats.first;

  static Habitat? habitatById(String id) => _habitatById[id];

  static Animal? animalById(String id) => _animalById[id];

  static List<Animal> byHabitat(String habitatId, {bool includeExtinct = false}) =>
      animals
          .where((a) =>
              a.habitatId == habitatId && (includeExtinct || !a.isExtinct))
          .toList(growable: false);

  static List<Animal> byCategory(AnimalCategory category,
          {bool includeExtinct = true}) =>
      animals
          .where((a) =>
              a.category == category && (includeExtinct || !a.isExtinct))
          .toList(growable: false);

  static List<Animal> byEra(GeologicalEra era) =>
      extinctAnimals.where((a) => a.era == era).toList(growable: false);

  static List<Animal> byConservation(ConservationStatus status) =>
      animals.where((a) => a.conservation == status).toList(growable: false);

  static List<Animal> get threatenedSpecies => livingAnimals
      .where((a) =>
          a.conservation == ConservationStatus.cr ||
          a.conservation == ConservationStatus.en ||
          a.conservation == ConservationStatus.vu)
      .toList(growable: false);

  static List<Animal> get spotlights =>
      animals.where((a) => a.isSpotlight).toList(growable: false);

  static List<Animal> get recordHolders =>
      animals.where((a) => a.recordBadgeAr != null).toList(growable: false);

  /// Finds extinct ancestors/cousins pointing to [livingAnimalId]
  static List<Animal> extinctRelativesOf(String livingAnimalId) =>
      extinctAnimals
          .where((e) => e.closestRelativeId == livingAnimalId)
          .toList(growable: false);

  static SuperpowerKind? effectiveSuperpower(Animal a) {
    if (a.superpower != null) return a.superpower;
    return switch (a.id) {
      'great_white_shark' ||
      'pink_dolphin' ||
      'platypus' ||
      'orca' ||
      'fennec_fox' ||
      'walrus' =>
        SuperpowerKind.electroSense,
      'scorpion' || 'blue_morpho' || 'peacock' => SuperpowerKind.bioGlow,
      'octopus' ||
      'arctic_fox' ||
      'snowy_owl' ||
      'snow_leopard' ||
      'sloth' ||
      'atlas_moth' =>
        SuperpowerKind.camouflage,
      'poison_frog' ||
      'komodo_dragon' ||
      'meerkat' ||
      'clownfish' =>
        SuperpowerKind.venomShield,
      'dung_beetle' ||
      'sea_turtle' ||
      'monarch_butterfly' ||
      'arabian_oryx' =>
        SuperpowerKind.cosmicNav,
      'cheetah' ||
      'jaguar' ||
      'saltwater_crocodile' ||
      'golden_eagle' ||
      'blue_whale' ||
      'elephant' ||
      'green_anaconda' =>
        SuperpowerKind.extremeTitan,
      _ => null,
    };
  }

  static List<Animal> bySuperpower(SuperpowerKind kind) => animals
      .where((a) => effectiveSuperpower(a) == kind)
      .toList(growable: false);

  static TrophicRole trophicRoleOf(Animal a) {
    const herbivoresAndPollinators = {
      'sloth',
      'blue_morpho',
      'elephant',
      'giraffe',
      'ostrich',
      'dung_beetle',
      'camel',
      'arabian_oryx',
      'sea_turtle',
      'manta_ray',
      'giant_panda',
      'orangutan',
      'atlas_moth',
      'kangaroo',
      'koala',
      'monarch_butterfly',
      'capybara',
      'howler_monkey',
      'toucan',
      'white_rhino',
      'zebra',
      'spiny_tailed_lizard',
      'reindeer',
      'arctic_bumblebee',
      'whale_shark',
      'red_panda',
      'asian_elephant',
      'great_hornbill',
      'cassowary',
      'alpine_ibex',
      'moose',
      'beaver',
      'greek_tortoise',
      'honey_bee',
      'hippopotamus',
      'flamingo',
      'koi_fish',
      'olinguito',
      'tapanuli_orangutan',
      'saola',
      'okapi',
      'kakapo',
      'yeti_crab',
      'triceratops',
      'brachiosaurus',
      'woolly_mammoth',
      'megatherium',
      'irish_elk',
      'dodo',
      'stellers_sea_cow',
      'passenger_pigeon',
      'quagga',
      'dugong',
      'sea_cucumber',
      'hercules_beetle',
      'nubian_ibex',
      'argentinosaurus',
      'therizinosaurus',
      'tardigrade',
      'vampire_squid',
    };
    if (herbivoresAndPollinators.contains(a.id)) {
      return TrophicRole.herbivoreEngineer;
    }
    if (a.stats.power >= 84) {
      return TrophicRole.apex;
    }
    return TrophicRole.hunter;
  }
}
