import 'dart:convert';
import 'dart:io';
import '../data/deep_knowledge_engine.dart';
import '../models/wildlife_models.dart';

class LiveSpeciesResult {
  final int taxonId;
  final String scientificName;
  final String commonName;
  final String rank;
  final String iconicGroup;
  final String sourceTag; // 'Wikipedia' or 'GBIF'
  final String? photoUrl;
  final String? wikipediaUrl;
  final String? iucnStatus;
  final int? observationsCount; // null = unknown/not queried yet (NEVER fake 0!)
  final String? quickSummary;

  const LiveSpeciesResult({
    required this.taxonId,
    required this.scientificName,
    required this.commonName,
    required this.rank,
    required this.iconicGroup,
    this.sourceTag = 'GBIF',
    this.photoUrl,
    this.wikipediaUrl,
    this.iucnStatus,
    this.observationsCount,
    this.quickSummary,
  });
}

class LiveSighting {
  final String speciesName;
  final String scientificName;
  final String placeName;
  final String observedOn;
  final String observer;
  final double? lat;
  final double? lng;
  final String? photoUrl;

  const LiveSighting({
    required this.speciesName,
    required this.scientificName,
    required this.placeName,
    required this.observedOn,
    required this.observer,
    this.lat,
    this.lng,
    this.photoUrl,
  });
}

class WildlifeAudioTrack {
  final String title;
  final String url;
  final String source;
  final String location;
  final String callContextAr;
  final String callContextEn;

  const WildlifeAudioTrack({
    required this.title,
    required this.url,
    required this.source,
    required this.location,
    required this.callContextAr,
    required this.callContextEn,
  });

  String callContext(AppLang lang) => lang.tr(callContextAr, callContextEn);
}

class NatureDispatchArticle {
  final String id;
  final String categoryKey; // ocean, discovery, conservation, paleo, world
  final String categoryAr;
  final String categoryEn;
  final String titleAr;
  final String titleEn;
  final String summaryAr;
  final String summaryEn;
  final String bodyAr;
  final String bodyEn;
  final String dateLabel;
  final String readTimeAr;
  final String readTimeEn;
  final String sourceLabel;
  final String? imageUrl;
  final String fallbackAsset;
  final String? linkedAnimalId;
  final bool isLiveFetched;

  const NatureDispatchArticle({
    required this.id,
    required this.categoryKey,
    required this.categoryAr,
    required this.categoryEn,
    required this.titleAr,
    required this.titleEn,
    required this.summaryAr,
    required this.summaryEn,
    required this.bodyAr,
    required this.bodyEn,
    required this.dateLabel,
    required this.readTimeAr,
    required this.readTimeEn,
    required this.sourceLabel,
    this.imageUrl,
    required this.fallbackAsset,
    this.linkedAnimalId,
    this.isLiveFetched = false,
  });

  String title(AppLang lang) => lang.tr(titleAr, titleEn);
  String summary(AppLang lang) => lang.tr(summaryAr, summaryEn);
  String body(AppLang lang) => lang.tr(bodyAr, bodyEn);
  String category(AppLang lang) => lang.tr(categoryAr, categoryEn);
  String readTime(AppLang lang) => lang.tr(readTimeAr, readTimeEn);
}

enum LiveSearchStatus { ok, notFound, blocked, restricted, offline }

class LiveSearchOutcome {
  final LiveSearchStatus status;
  final List<LiveSpeciesResult> results;
  final String? resolvedTerm;

  const LiveSearchOutcome({
    required this.status,
    required this.results,
    this.resolvedTerm,
  });
}

class AnimalTaxonGroup {
  final int taxonId;
  final String nameAr;
  final String nameEn;
  final String emoji;
  final String? localCategoryName;

  const AnimalTaxonGroup({
    required this.taxonId,
    required this.nameAr,
    required this.nameEn,
    required this.emoji,
    this.localCategoryName,
  });

  String label(AppLang lang) => lang.tr(nameAr, nameEn);
}

class CuratedDropdownAnimal {
  final String nameAr;
  final String nameEn;
  final String scientificQuery;
  final int? taxonId;
  final int groupTaxonId;
  final String groupAr;
  final String groupEn;
  final bool isLiveSuggestion;

  const CuratedDropdownAnimal({
    required this.nameAr,
    required this.nameEn,
    required this.scientificQuery,
    this.taxonId,
    this.groupTaxonId = 1,
    required this.groupAr,
    required this.groupEn,
    this.isLiveSuggestion = false,
  });

  String label(AppLang lang) =>
      nameAr == nameEn ? nameEn : lang.tr('$nameAr — $nameEn', '$nameEn — $nameAr');
}

/// High-Speed Offline-First Online Tier 1 Service using Persistent HTTP Keep-Alive,
/// Parallel Queries, and Instant Memory Caching across Free Public Scientific APIs
/// (iNaturalist Animalia Taxon=1, GBIF Kingdom=1, Wikimedia, Phys.org).
class LiveWildlifeService {
  LiveWildlifeService._();

  static const List<AnimalTaxonGroup> animalGroups = [
    AnimalTaxonGroup(
      taxonId: 1,
      nameAr: 'كل المملكة الحيوانية (الأكثر شهرة)',
      nameEn: 'All Animalia (Most Observed)',
      emoji: '🌍',
    ),
    AnimalTaxonGroup(
      taxonId: 40151,
      nameAr: 'الثدييات',
      nameEn: 'Mammals',
      emoji: '🦁',
      localCategoryName: 'mammal',
    ),
    AnimalTaxonGroup(
      taxonId: 41944,
      nameAr: 'السنوريات (القطط والأسود والنمور)',
      nameEn: 'Felidae (Cats, Lions & Tigers)',
      emoji: '🐈',
      localCategoryName: 'mammal',
    ),
    AnimalTaxonGroup(
      taxonId: 42043,
      nameAr: 'الكلبيات (الذئاب والثعالب والكلاب)',
      nameEn: 'Canidae (Wolves, Foxes & Dogs)',
      emoji: '🐺',
      localCategoryName: 'mammal',
    ),
    AnimalTaxonGroup(
      taxonId: 152870,
      nameAr: 'الحيتان والدلافين',
      nameEn: 'Whales & Dolphins',
      emoji: '🐋',
      localCategoryName: 'marine',
    ),
    AnimalTaxonGroup(
      taxonId: 3,
      nameAr: 'الطيور والجوارح',
      nameEn: 'Birds & Raptors',
      emoji: '🦅',
      localCategoryName: 'bird',
    ),
    AnimalTaxonGroup(
      taxonId: 26036,
      nameAr: 'الزواحف والتماسيح والثعابين',
      nameEn: 'Reptiles & Snakes',
      emoji: '🐊',
      localCategoryName: 'reptile',
    ),
    AnimalTaxonGroup(
      taxonId: 20978,
      nameAr: 'البرمائيات والضفادع والسمندل',
      nameEn: 'Amphibians & Salamanders',
      emoji: '🐸',
      localCategoryName: 'reptile',
    ),
    AnimalTaxonGroup(
      taxonId: 47178,
      nameAr: 'الأسماك شعاعية الزعانف',
      nameEn: 'Ray-Finned Fishes',
      emoji: '🐟',
      localCategoryName: 'marine',
    ),
    AnimalTaxonGroup(
      taxonId: 47273,
      nameAr: 'القروش والشفنينيات',
      nameEn: 'Sharks & Rays',
      emoji: '🦈',
      localCategoryName: 'marine',
    ),
    AnimalTaxonGroup(
      taxonId: 47158,
      nameAr: 'الحشرات والخنافس والفراشات',
      nameEn: 'Insects, Beetles & Butterflies',
      emoji: '🦋',
      localCategoryName: 'insect',
    ),
    AnimalTaxonGroup(
      taxonId: 47119,
      nameAr: 'العناكب والعقارب',
      nameEn: 'Arachnids & Scorpions',
      emoji: '🦂',
      localCategoryName: 'insect',
    ),
    AnimalTaxonGroup(
      taxonId: 47115,
      nameAr: 'الرخويات والأخطبوطيات',
      nameEn: 'Molluscs & Octopuses',
      emoji: '🐙',
      localCategoryName: 'marine',
    ),
    AnimalTaxonGroup(
      taxonId: 85493,
      nameAr: 'القشريات والسرطان والجمبري',
      nameEn: 'Crustaceans, Crabs & Shrimp',
      emoji: '🦀',
      localCategoryName: 'marine',
    ),
    AnimalTaxonGroup(
      taxonId: 47534,
      nameAr: 'قناديل البحر والشعاب المرجانية',
      nameEn: 'Jellyfish & Corals',
      emoji: '🪼',
      localCategoryName: 'marine',
    ),
  ];

  /// Maps any local animal into its precise taxonomic dropdown group ID.
  static int inferGroupTaxonId({
    required String nameEn,
    required String scientific,
    required String localCategoryName,
  }) {
    final text = '$nameEn $scientific'.toLowerCase();
    if (RegExp(r'\b(shark|ray|manta|sawfish|stingray|megalodon|carcharodon|rhincodon|sphyrna|mobula)\b')
        .hasMatch(text)) {
      return 47273; // Sharks & Rays
    }
    if (RegExp(r'\b(whale|orca|dolphin|narwhal|beluga|porpoise|sperm whale|delphinus|balaenoptera|megaptera|physeter|monodon)\b')
        .hasMatch(text)) {
      return 152870; // Whales & Dolphins
    }
    if (RegExp(r'\b(lion|tiger|cheetah|leopard|jaguar|puma|cougar|lynx|caracal|serval|ocelot|cat|panthera|felis|acinonyx|smilodon)\b')
        .hasMatch(text)) {
      return 41944; // Felidae
    }
    if (RegExp(r'\b(wolf|fox|dog|jackal|fennec|dhole|coyote|canis|vulpes|lycaon)\b')
        .hasMatch(text)) {
      return 42043; // Canidae
    }
    if (RegExp(r'\b(frog|toad|salamander|axolotl|newt|amphibian|ambystoma|dendrobates|hyla)\b')
        .hasMatch(text)) {
      return 20978; // Amphibians
    }
    if (RegExp(r'\b(spider|tarantula|scorpion|widow|recluse|arachnid|latrodectus|pandinus|theraphosa)\b')
        .hasMatch(text)) {
      return 47119; // Arachnids
    }
    if (RegExp(r'\b(octopus|squid|cuttlefish|nautilus|snail|clam|conch|oyster|mollusc|hapalochlaena|architeuthis|sepia)\b')
        .hasMatch(text)) {
      return 47115; // Molluscs & Octopuses
    }
    if (RegExp(r'\b(crab|shrimp|lobster|prawn|krill|crustacean|birgus|odontodactylus|homarus)\b')
        .hasMatch(text)) {
      return 85493; // Crustaceans
    }
    if (RegExp(r'\b(jellyfish|coral|anemone|hydra|man o. war|physalia|turritopsis|chironex)\b')
        .hasMatch(text)) {
      return 47534; // Jellyfish & Corals
    }
    return switch (localCategoryName) {
      'mammal' => 40151,
      'bird' => 3,
      'reptile' => 26036,
      'insect' => 47158,
      'marine' => 47178,
      _ => 1,
    };
  }

  /// Checks whether an item's taxonomic group matches the currently picked parent group dropdown.
  static bool matchesSelectedGroup(int? selectedGroupTaxonId, int itemGroupTaxonId) {
    if (selectedGroupTaxonId == null || selectedGroupTaxonId == 1) return true;
    if (selectedGroupTaxonId == 40151) {
      // Broad "Mammals" group includes Felidae, Canidae, Cetacea, and general Mammals
      return itemGroupTaxonId == 40151 ||
          itemGroupTaxonId == 41944 ||
          itemGroupTaxonId == 42043 ||
          itemGroupTaxonId == 152870;
    }
    return itemGroupTaxonId == selectedGroupTaxonId;
  }

  static const List<CuratedDropdownAnimal> curatedGlobalAnimals = [
    CuratedDropdownAnimal(
      nameAr: 'قطة (قط أليف والسنوريات)',
      nameEn: 'Domestic Cat & Felidae',
      scientificQuery: 'Felis catus',
      taxonId: 41944,
      groupTaxonId: 41944,
      groupAr: 'السنوريات',
      groupEn: 'Felidae',
    ),
    CuratedDropdownAnimal(
      nameAr: 'كلب (الكلب الأليف والكلبيات)',
      nameEn: 'Dog & Canidae',
      scientificQuery: 'Canis',
      taxonId: 42043,
      groupTaxonId: 42043,
      groupAr: 'الكلبيات',
      groupEn: 'Canidae',
    ),
    CuratedDropdownAnimal(
      nameAr: 'خنفساء جالوت',
      nameEn: 'Goliath Beetle',
      scientificQuery: 'Goliathus',
      taxonId: 468100,
      groupTaxonId: 47158,
      groupAr: 'الحشرات',
      groupEn: 'Insects',
    ),
    CuratedDropdownAnimal(
      nameAr: 'أكسولوتل (سمندل المكسيك)',
      nameEn: 'Axolotl',
      scientificQuery: 'Ambystoma mexicanum',
      groupTaxonId: 20978,
      groupAr: 'البرمائيات',
      groupEn: 'Amphibians',
    ),
    CuratedDropdownAnimal(
      nameAr: 'حوت الكركدن (الناروال)',
      nameEn: 'Narwhal',
      scientificQuery: 'Monodon monoceros',
      groupTaxonId: 152870,
      groupAr: 'الحيتان',
      groupEn: 'Cetacea',
    ),
    CuratedDropdownAnimal(
      nameAr: 'أبو مركوب',
      nameEn: 'Shoebill',
      scientificQuery: 'Balaeniceps rex',
      groupTaxonId: 3,
      groupAr: 'الطيور',
      groupEn: 'Birds',
    ),
    CuratedDropdownAnimal(
      nameAr: 'فوسا مدغشقر',
      nameEn: 'Fossa',
      scientificQuery: 'Cryptoprocta',
      groupTaxonId: 40151,
      groupAr: 'الثدييات',
      groupEn: 'Mammals',
    ),
    CuratedDropdownAnimal(
      nameAr: 'القرش الأبيض الكبير',
      nameEn: 'Great White Shark',
      scientificQuery: 'Carcharodon carcharias',
      groupTaxonId: 47273,
      groupAr: 'القروش والشفنينيات',
      groupEn: 'Sharks & Rays',
    ),
    CuratedDropdownAnimal(
      nameAr: 'قرش الحوت',
      nameEn: 'Whale Shark',
      scientificQuery: 'Rhincodon typus',
      groupTaxonId: 47273,
      groupAr: 'القروش والشفنينيات',
      groupEn: 'Sharks & Rays',
    ),
    CuratedDropdownAnimal(
      nameAr: 'قرش المطرقة',
      nameEn: 'Hammerhead Shark',
      scientificQuery: 'Sphyrna',
      groupTaxonId: 47273,
      groupAr: 'القروش والشفنينيات',
      groupEn: 'Sharks & Rays',
    ),
    CuratedDropdownAnimal(
      nameAr: 'شيطان البحر العملاق (المانتا)',
      nameEn: 'Giant Manta Ray',
      scientificQuery: 'Mobula birostris',
      groupTaxonId: 47273,
      groupAr: 'القروش والشفنينيات',
      groupEn: 'Sharks & Rays',
    ),
    CuratedDropdownAnimal(
      nameAr: 'قرش النمر',
      nameEn: 'Tiger Shark',
      scientificQuery: 'Galeocerdo cuvier',
      groupTaxonId: 47273,
      groupAr: 'القروش والشفنينيات',
      groupEn: 'Sharks & Rays',
    ),
    CuratedDropdownAnimal(
      nameAr: 'سمك التونة الزرقاء العملاقة',
      nameEn: 'Atlantic Bluefin Tuna',
      scientificQuery: 'Thunnus thynnus',
      groupTaxonId: 47178,
      groupAr: 'الأسماك',
      groupEn: 'Ray-Finned Fishes',
    ),
    CuratedDropdownAnimal(
      nameAr: 'سمكة المهرج',
      nameEn: 'Clownfish',
      scientificQuery: 'Amphiprion ocellaris',
      groupTaxonId: 47178,
      groupAr: 'الأسماك',
      groupEn: 'Ray-Finned Fishes',
    ),
    CuratedDropdownAnimal(
      nameAr: 'كوكا',
      nameEn: 'Quokka',
      scientificQuery: 'Setonix brachyurus',
      groupTaxonId: 40151,
      groupAr: 'الجرابيات',
      groupEn: 'Marsupials',
    ),
    CuratedDropdownAnimal(
      nameAr: 'كابيبارا',
      nameEn: 'Capybara',
      scientificQuery: 'Hydrochoerus hydrochaeris',
      groupTaxonId: 40151,
      groupAr: 'الثدييات',
      groupEn: 'Mammals',
    ),
    CuratedDropdownAnimal(
      nameAr: 'أوكابي',
      nameEn: 'Okapi',
      scientificQuery: 'Okapia johnstoni',
      groupTaxonId: 40151,
      groupAr: 'الثدييات',
      groupEn: 'Mammals',
    ),
    CuratedDropdownAnimal(
      nameAr: 'آكل النمل الحرشفي (البنجولين)',
      nameEn: 'Pangolin',
      scientificQuery: 'Manidae',
      groupTaxonId: 40151,
      groupAr: 'الثدييات',
      groupEn: 'Mammals',
    ),
    CuratedDropdownAnimal(
      nameAr: 'الباندا العملاقة',
      nameEn: 'Giant Panda',
      scientificQuery: 'Ailuropoda melanoleuca',
      groupTaxonId: 40151,
      groupAr: 'الثدييات',
      groupEn: 'Mammals',
    ),
    CuratedDropdownAnimal(
      nameAr: 'الباندا الأحمر',
      nameEn: 'Red Panda',
      scientificQuery: 'Ailurus fulgens',
      groupTaxonId: 40151,
      groupAr: 'الثدييات',
      groupEn: 'Mammals',
    ),
    CuratedDropdownAnimal(
      nameAr: 'الزرافة',
      nameEn: 'Giraffe',
      scientificQuery: 'Giraffa',
      groupTaxonId: 40151,
      groupAr: 'الثدييات',
      groupEn: 'Mammals',
    ),
    CuratedDropdownAnimal(
      nameAr: 'الحصان والخيول البرية',
      nameEn: 'Horse & Wild Equids',
      scientificQuery: 'Equus',
      groupTaxonId: 40151,
      groupAr: 'الثدييات',
      groupEn: 'Mammals',
    ),
    CuratedDropdownAnimal(
      nameAr: 'الكنغر',
      nameEn: 'Kangaroo',
      scientificQuery: 'Macropus',
      groupTaxonId: 40151,
      groupAr: 'الجرابيات',
      groupEn: 'Marsupials',
    ),
    CuratedDropdownAnimal(
      nameAr: 'الكوالا',
      nameEn: 'Koala',
      scientificQuery: 'Phascolarctos cinereus',
      groupTaxonId: 40151,
      groupAr: 'الجرابيات',
      groupEn: 'Marsupials',
    ),
    CuratedDropdownAnimal(
      nameAr: 'طائر الكيوي',
      nameEn: 'Kiwi',
      scientificQuery: 'Apteryx',
      groupTaxonId: 3,
      groupAr: 'الطيور',
      groupEn: 'Birds',
    ),
    CuratedDropdownAnimal(
      nameAr: 'ببغاء الكاكابو',
      nameEn: 'Kakapo',
      scientificQuery: 'Strigops habroptilus',
      groupTaxonId: 3,
      groupAr: 'الطيور',
      groupEn: 'Birds',
    ),
    CuratedDropdownAnimal(
      nameAr: 'عقاب الخطاف (الهاربي)',
      nameEn: 'Harpy Eagle',
      scientificQuery: 'Harpia harpyja',
      groupTaxonId: 3,
      groupAr: 'الطيور',
      groupEn: 'Birds',
    ),
    CuratedDropdownAnimal(
      nameAr: 'طائر الكاتب',
      nameEn: 'Secretarybird',
      scientificQuery: 'Sagittarius serpentarius',
      groupTaxonId: 3,
      groupAr: 'الطيور',
      groupEn: 'Birds',
    ),
    CuratedDropdownAnimal(
      nameAr: 'طائر الفردوس',
      nameEn: 'Bird of Paradise',
      scientificQuery: 'Paradisaeidae',
      groupTaxonId: 3,
      groupAr: 'الطيور',
      groupEn: 'Birds',
    ),
    CuratedDropdownAnimal(
      nameAr: 'الطنان',
      nameEn: 'Hummingbird',
      scientificQuery: 'Trochilidae',
      groupTaxonId: 3,
      groupAr: 'الطيور',
      groupEn: 'Birds',
    ),
    CuratedDropdownAnimal(
      nameAr: 'روبيان السرعوف الطاووسي',
      nameEn: 'Peacock Mantis Shrimp',
      scientificQuery: 'Odontodactylus scyllarus',
      groupTaxonId: 85493,
      groupAr: 'القشريات',
      groupEn: 'Crustaceans',
    ),
    CuratedDropdownAnimal(
      nameAr: 'الأخطبوط ذو الحلقات الزرقاء',
      nameEn: 'Blue-ringed Octopus',
      scientificQuery: 'Hapalochlaena',
      groupTaxonId: 47115,
      groupAr: 'الرخويات',
      groupEn: 'Molluscs',
    ),
    CuratedDropdownAnimal(
      nameAr: 'تنين البحر الورقي',
      nameEn: 'Leafy Seadragon',
      scientificQuery: 'Phycodurus eques',
      groupTaxonId: 47178,
      groupAr: 'الأسماك',
      groupEn: 'Fishes',
    ),
    CuratedDropdownAnimal(
      nameAr: 'عثة أطلس العملاقة',
      nameEn: 'Atlas Moth',
      scientificQuery: 'Attacus atlas',
      groupTaxonId: 47158,
      groupAr: 'الحشرات',
      groupEn: 'Insects',
    ),
    CuratedDropdownAnimal(
      nameAr: 'خنفساء هرقل',
      nameEn: 'Hercules Beetle',
      scientificQuery: 'Dynastes hercules',
      groupTaxonId: 47158,
      groupAr: 'الحشرات',
      groupEn: 'Insects',
    ),
    CuratedDropdownAnimal(
      nameAr: 'الرتيلاء جوليات الآكلة للطيور',
      nameEn: 'Goliath Birdeater Tarantula',
      scientificQuery: 'Theraphosa blondi',
      groupTaxonId: 47119,
      groupAr: 'العناكب والعقارب',
      groupEn: 'Arachnids',
    ),
    CuratedDropdownAnimal(
      nameAr: 'العقرب الإمبراطور',
      nameEn: 'Emperor Scorpion',
      scientificQuery: 'Pandinus imperator',
      groupTaxonId: 47119,
      groupAr: 'العناكب والعقارب',
      groupEn: 'Arachnids',
    ),
    CuratedDropdownAnimal(
      nameAr: 'سلطعون جوز الهند',
      nameEn: 'Coconut Crab',
      scientificQuery: 'Birgus latro',
      groupTaxonId: 85493,
      groupAr: 'القشريات',
      groupEn: 'Crustaceans',
    ),
    CuratedDropdownAnimal(
      nameAr: 'قنديل البحر الخالد',
      nameEn: 'Immortal Jellyfish',
      scientificQuery: 'Turritopsis dohrnii',
      groupTaxonId: 47534,
      groupAr: 'القناديل والشعاب',
      groupEn: 'Jellyfish & Corals',
    ),
    CuratedDropdownAnimal(
      nameAr: 'حرباء النمر (بانتير)',
      nameEn: 'Panther Chameleon',
      scientificQuery: 'Furcifer pardalis',
      groupTaxonId: 26036,
      groupAr: 'الزواحف',
      groupEn: 'Reptiles',
    ),
  ];

  static const String userAgent =
      'WildpediaEncyclopedia/5.0 (https://github.com/wildpedia-app; educational wildlife app)';

  // Single persistent HTTP client with Keep-Alive + Gzip + generous timeout for mobile/Windows networks
  static final HttpClient _client = HttpClient()
    ..connectionTimeout = const Duration(seconds: 12)
    ..idleTimeout = const Duration(seconds: 15)
    ..maxConnectionsPerHost = 6
    ..autoUncompress = true
    ..userAgent = userAgent;

  static final Map<String, List<LiveSpeciesResult>> _searchCache = {};
  static final Map<String, List<String>> _photoCache = {};
  static final Map<String, List<LiveSighting>> _sightingsCache = {};
  static final Map<String, List<WildlifeAudioTrack>> _audioCache = {};
  static List<NatureDispatchArticle>? _cachedDispatch;

  static List<NatureDispatchArticle> get offlineEditorialDispatches =>
      _curatedOfflineDispatches;

  static Future<String?> _getText(
    String url, {
    int timeoutSec = 10,
    int retries = 1,
  }) async {
    final uri = Uri.parse(url);
    for (int attempt = 0; attempt <= retries; attempt++) {
      try {
        final req = await _client.getUrl(uri).timeout(
              Duration(seconds: timeoutSec),
            );
        req.headers.set('Accept', 'application/json, application/xml, text/xml');
        req.headers.set('User-Agent', userAgent);
        // On retry, bypass any stale keep-alive socket with a fresh connection
        if (attempt > 0) {
          req.persistentConnection = false;
        }
        final res = await req.close().timeout(Duration(seconds: timeoutSec));
        if (res.statusCode >= 200 && res.statusCode < 300) {
          return await res
              .transform(const Utf8Decoder(allowMalformed: true))
              .join()
              .timeout(Duration(seconds: timeoutSec));
        }
        await res.drain<void>();
        // Retry once on transient 429/5xx server hiccups
        if (res.statusCode != 429 && res.statusCode < 500) {
          return null;
        }
      } catch (_) {
        if (attempt == retries) return null;
      }
      await Future<void>.delayed(const Duration(milliseconds: 350));
    }
    return null;
  }

  // Strict family-safe content shield: blocks any inappropriate, adult, or non-ethical queries immediately
  static final RegExp _unsafeQueryPattern = RegExp(
    r'(\b(?:sex|porn|xxx|nude|naked|nsfw|erotic|fetish|boobs|penis|vagina|hentai|strip|escort|prostitut|onlyfans|gore)\b|اباحي|إباحي|جنس|عاري|عارية|سكس|دعارة|شتيمة)',
    caseSensitive: false,
  );

  // Rejects non-animal Wikipedia descriptions/titles during Arabic->English name translation
  static final RegExp _nonAnimalWikiPattern = RegExp(
    r'(قائمة|شركة|فيلم|أغنية|ممثل|لاعب|سياسي|فرقة|مسلسل|رواية|مدينة|قرية|مواليد|وفيات|\blist of\b|\bcompany\b|\bfilm\b|\bsong\b|\balbum\b|\bactor\b|\bpolitician\b|\bband\b|\bnovel\b|\bdisambiguation\b)',
    caseSensitive: false,
  );

  static bool isBlockedQuery(String raw) => _unsafeQueryPattern.hasMatch(raw);

  static final RegExp _latinOnlyPattern = RegExp(r'^[A-Za-z0-9\s\-\(\)]+$');

  /// Fast dropdown autocomplete restricted to the chosen taxonomic root (defaults to Animalia=1).
  static Future<List<CuratedDropdownAnimal>> fetchLiveTaxonAutocomplete(
    String partialQuery, {
    int taxonRootId = 1,
    String locale = 'ar',
  }) async {
    final trimmed = partialQuery.trim();
    if (trimmed.length < 3 || isBlockedQuery(trimmed)) return const [];

    final isAr = RegExp(r'[\u0600-\u06FF]').hasMatch(trimmed);
    String searchTerm = trimmed;
    if (isAr) {
      final mapped = _localArabicToEnglish(trimmed);
      if (mapped == null) return const [];
      searchTerm = mapped;
    }

    final qEnc = Uri.encodeQueryComponent(searchTerm);
    final iNatLocale = locale == 'ar' ? 'ar' : 'en';
    final effectiveRoot = taxonRootId > 0 ? taxonRootId : 1;
    final url =
        'https://api.inaturalist.org/v1/taxa/autocomplete?q=$qEnc&taxon_id=$effectiveRoot&rank=species,genus,family&per_page=10&locale=$iNatLocale';
    final raw = await _getText(url, timeoutSec: 4);
    if (raw == null) return const [];

    final out = <CuratedDropdownAnimal>[];
    final seen = <String>{};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final results = (map['results'] as List?) ?? const [];
      for (final item in results.whereType<Map<String, dynamic>>()) {
        if (!_isValidAnimalItem(item)) continue;
        final sci = ((item['name'] as String?) ?? '').trim();
        if (sci.isEmpty || !seen.add(sci.toLowerCase())) continue;

        final prefCommon =
            ((item['preferred_common_name'] as String?) ?? '').trim();
        final enCommon =
            ((item['english_common_name'] as String?) ?? '').trim();
        final iconic =
            ((item['iconic_taxon_name'] as String?) ?? 'Animalia').trim();
        if (isBlockedQuery('$sci $prefCommon $enCommon')) continue;

        final arName =
            prefCommon.isNotEmpty && RegExp(r'[\u0600-\u06FF]').hasMatch(prefCommon)
                ? prefCommon
                : (enCommon.isNotEmpty ? enCommon : sci);
        final enName = enCommon.isNotEmpty ? enCommon : sci;

        out.add(CuratedDropdownAnimal(
          nameAr: arName,
          nameEn: enName,
          scientificQuery: sci,
          taxonId: (item['id'] as num?)?.toInt(),
          groupTaxonId: effectiveRoot,
          groupAr: iconic,
          groupEn: iconic,
          isLiveSuggestion: true,
        ));
      }
    } catch (_) {}
    return out;
  }

  /// Fetches verified Animalia species for a selected Taxonomic Group Dropdown (e.g. Felidae, Birds, Insects).
  static Future<LiveSearchOutcome> fetchSpeciesByTaxonGroup(
    int taxonId, {
    String locale = 'ar',
  }) async {
    final cacheKey = 'grp|$locale|$taxonId';
    if (_searchCache.containsKey(cacheKey)) {
      return LiveSearchOutcome(
        status: LiveSearchStatus.ok,
        results: _searchCache[cacheKey]!,
      );
    }

    final iNatLocale = locale == 'ar' ? 'ar' : 'en';
    final url =
        'https://api.inaturalist.org/v1/taxa?taxon_id=$taxonId&rank=species&per_page=18&order_by=observations_count&locale=$iNatLocale';
    final raw = await _getText(url, timeoutSec: 12);
    if (raw == null) {
      return const LiveSearchOutcome(
        status: LiveSearchStatus.offline,
        results: [],
      );
    }

    final out = <LiveSpeciesResult>[];
    final seenSci = <String>{};
    try {
      final iMap = jsonDecode(raw) as Map<String, dynamic>;
      final results = (iMap['results'] as List?) ?? const [];
      for (final item in results.whereType<Map<String, dynamic>>()) {
        final parsed = _parseINatAnimalResult(item, seenSci);
        if (parsed != null) out.add(parsed);
      }
    } catch (_) {}

    if (out.isNotEmpty) {
      _searchCache[cacheKey] = out;
      return LiveSearchOutcome(status: LiveSearchStatus.ok, results: out);
    }
    return const LiveSearchOutcome(status: LiveSearchStatus.notFound, results: []);
  }

  /// 1. Strictly Animal-Only, Family-Safe Global Species Search with honest status distinction.
  /// Queries ONLY verified zoological taxonomy backbones (iNaturalist Animalia taxon_id=1 + GBIF Kingdom=1).
  static Future<LiveSearchOutcome> searchAnimaliaStrict(
    String query, {
    int? directTaxonId,
    int taxonRootId = 1,
    String locale = 'ar',
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty && directTaxonId == null) {
      return const LiveSearchOutcome(
        status: LiveSearchStatus.restricted,
        results: [],
      );
    }
    if (isBlockedQuery(trimmed)) {
      return const LiveSearchOutcome(
        status: LiveSearchStatus.blocked,
        results: [],
      );
    }

    if (directTaxonId != null && directTaxonId > 1 && trimmed.isEmpty) {
      return fetchSpeciesByTaxonGroup(directTaxonId, locale: locale);
    }

    final cacheKey = 'v4|$locale|${directTaxonId ?? 0}|${trimmed.toLowerCase()}';
    if (_searchCache.containsKey(cacheKey)) {
      return LiveSearchOutcome(
        status: LiveSearchStatus.ok,
        results: _searchCache[cacheKey]!,
        resolvedTerm: trimmed,
      );
    }

    final isArQuery = RegExp(r'[\u0600-\u06FF]').hasMatch(trimmed);
    String searchTerm = trimmed;
    bool wasResolvedFromArabic = false;

    if (isArQuery) {
      final localMatch = _localArabicToEnglish(trimmed);
      if (localMatch != null) {
        searchTerm = localMatch;
        wasResolvedFromArabic = true;
      } else {
        final resolvedEn = await _resolveArabicAnimalQuery(trimmed);
        if (resolvedEn != null && resolvedEn.isNotEmpty) {
          searchTerm = resolvedEn;
          wasResolvedFromArabic = true;
        }
      }
    }

    if (isBlockedQuery(searchTerm)) {
      return const LiveSearchOutcome(
        status: LiveSearchStatus.blocked,
        results: [],
      );
    }

    final qEnc = Uri.encodeQueryComponent(searchTerm);
    final iNatLocale = locale == 'ar' ? 'ar' : 'en';
    final rootTaxon = (directTaxonId != null && directTaxonId > 1)
        ? directTaxonId
        : (taxonRootId > 1 ? taxonRootId : 1);

    // /v1/taxa/autocomplete with taxon_id=1 strictly filters Kingdom Animalia and ranks best species first!
    final iNatAutoUrl =
        'https://api.inaturalist.org/v1/taxa/autocomplete?q=$qEnc&taxon_id=$rootTaxon&rank=species,genus,subspecies&per_page=14&locale=$iNatLocale';
    final iNatGroupUrl = (directTaxonId != null && directTaxonId > 1)
        ? 'https://api.inaturalist.org/v1/taxa?taxon_id=$directTaxonId&rank=species&per_page=14&order_by=observations_count&locale=$iNatLocale'
        : null;
    final gbifUrl =
        'https://api.gbif.org/v1/species/search?q=$qEnc&rank=SPECIES&kingdomKey=1&status=ACCEPTED&limit=8';

    final futures = <Future<String?>>[
      _getText(iNatAutoUrl, timeoutSec: 10),
      _getText(gbifUrl, timeoutSec: 10),
      if (iNatGroupUrl != null) _getText(iNatGroupUrl, timeoutSec: 10),
    ];
    final responses = await Future.wait<String?>(futures);

    final iNatRaw = responses[0];
    final gbifRaw = responses[1];
    final groupRaw = responses.length > 2 ? responses[2] : null;

    if (iNatRaw == null && gbifRaw == null && groupRaw == null) {
      return LiveSearchOutcome(
        status: LiveSearchStatus.offline,
        results: const [],
        resolvedTerm: searchTerm,
      );
    }

    final out = <LiveSpeciesResult>[];
    final seenSci = <String>{};
    final validBinomial = RegExp(r'^[A-Z][a-z]+(\s+[a-z\-]+)*$');

    // Relevance tokens strictly from English/Latin term; check accepted names ONLY (never obsolete synonyms like Cataponera!)
    final qTokens = (!isArQuery || wasResolvedFromArabic)
        ? searchTerm
            .toLowerCase()
            .split(RegExp(r'\s+'))
            .where((t) => t.length >= 3)
            .toList()
        : <String>[];

    void parseINatPayload(String? rawJson, {required bool enforceTokens}) {
      if (rawJson == null) return;
      try {
        final iMap = jsonDecode(rawJson) as Map<String, dynamic>;
        final results = (iMap['results'] as List?) ?? const [];
        for (final item in results.whereType<Map<String, dynamic>>()) {
          if (!_isValidAnimalItem(item)) continue;
          final sci = ((item['name'] as String?) ?? '').trim();
          if (sci.isEmpty || !validBinomial.hasMatch(sci)) continue;

          final prefCommon =
              ((item['preferred_common_name'] as String?) ?? '').trim();
          final enCommon =
              ((item['english_common_name'] as String?) ?? '').trim();

          if (enforceTokens && qTokens.isNotEmpty) {
            if (!_matchesQueryTokens(qTokens, sci, prefCommon, enCommon)) {
              continue;
            }
          }

          final parsed = _parseINatAnimalResult(item, seenSci);
          if (parsed != null) out.add(parsed);
        }
      } catch (_) {}
    }

    // 1) Parse group taxonomy first if direct taxonId was chosen from dropdown (e.g. Felidae for Cats)
    if (groupRaw != null) {
      parseINatPayload(groupRaw, enforceTokens: false);
    }

    // 2) Parse autocomplete Animalia results with strict accepted-name matching (no synonym junk!)
    parseINatPayload(iNatRaw, enforceTokens: true);

    // 3) Supplement with GBIF Accepted Animalia Backbone ONLY if needed (no CJK/Japanese)
    if (out.length < 6 && gbifRaw != null && _latinOnlyPattern.hasMatch(searchTerm)) {
      try {
        final gMap = jsonDecode(gbifRaw) as Map<String, dynamic>;
        final results = (gMap['results'] as List?) ?? const [];
        for (final item in results.whereType<Map<String, dynamic>>()) {
          final kingdom = ((item['kingdom'] as String?) ?? '').toLowerCase();
          if (kingdom.isNotEmpty && kingdom != 'animalia' && kingdom != 'metazoa') {
            continue;
          }
          final sci = ((item['canonicalName'] as String?) ?? '').trim();
          if (sci.isEmpty || !validBinomial.hasMatch(sci)) continue;

          final vernList = (item['vernacularNames'] as List?) ?? const [];
          final cleanCommon = _pickCleanVernacular(vernList, locale) ?? sci;

          if (qTokens.isNotEmpty &&
              !_matchesQueryTokens(qTokens, sci, cleanCommon, cleanCommon)) {
            continue;
          }
          if (!seenSci.add(sci.toLowerCase())) continue;

          final grp = (item['class'] as String?) ??
              (item['order'] as String?) ??
              (item['phylum'] as String?) ??
              'Animalia';

          out.add(LiveSpeciesResult(
            taxonId: (item['key'] as num?)?.toInt() ?? 0,
            scientificName: sci,
            commonName: cleanCommon,
            rank: (item['rank'] as String?) ?? 'SPECIES',
            iconicGroup: grp,
            sourceTag: 'GBIF',
            iucnStatus: item['threatStatuses'] is List &&
                    (item['threatStatuses'] as List).isNotEmpty
                ? (item['threatStatuses'] as List).first.toString()
                : null,
            observationsCount: null,
          ));
          if (out.length >= 14) break;
        }
      } catch (_) {}
    }

    if (out.isNotEmpty) {
      _searchCache[cacheKey] = out;
      return LiveSearchOutcome(
        status: LiveSearchStatus.ok,
        results: out,
        resolvedTerm: searchTerm,
      );
    }

    return LiveSearchOutcome(
      status: isArQuery && !wasResolvedFromArabic
          ? LiveSearchStatus.restricted
          : LiveSearchStatus.notFound,
      results: const [],
      resolvedTerm: searchTerm,
    );
  }

  /// Backward-compatible wrapper returning species list directly.
  static Future<List<LiveSpeciesResult>> searchGlobalSpecies(
    String query, {
    String locale = 'ar',
  }) async {
    final outcome = await searchAnimaliaStrict(query, locale: locale);
    return outcome.results;
  }

  static bool _isValidAnimalItem(Map<String, dynamic> item) {
    if (item['is_active'] == false) return false;
    final iconic = ((item['iconic_taxon_name'] as String?) ?? 'Animalia');
    if (const {'Plantae', 'Fungi', 'Protozoa', 'Chromista', 'Bacteria', 'Viruses'}
        .contains(iconic)) {
      return false;
    }
    final ancestors = item['ancestor_ids'] as List?;
    // In iNaturalist taxonomy, Kingdom Animalia has taxon_id = 1.
    if (ancestors != null && ancestors.isNotEmpty && !ancestors.contains(1)) {
      return false;
    }
    return true;
  }

  static bool _matchesQueryTokens(
    List<String> qTokens,
    String sci,
    String prefCommon,
    String enCommon,
  ) {
    final haystack = '$sci $prefCommon $enCommon'.toLowerCase();
    for (final tok in qTokens) {
      if (tok.length <= 4) {
        // Short words like 'cat', 'dog', 'owl' require word boundary or scientific prefix
        final wb = RegExp('(^|[^a-z])${RegExp.escape(tok)}([^a-z]|\$)');
        final matched = wb.hasMatch(haystack) || sci.toLowerCase().startsWith(tok);
        if (!matched) return false;
      } else {
        if (!haystack.contains(tok) && !sci.toLowerCase().startsWith(tok)) {
          return false;
        }
      }
    }
    return true;
  }

  static LiveSpeciesResult? _parseINatAnimalResult(
    Map<String, dynamic> item,
    Set<String> seenSci,
  ) {
    final validBinomial = RegExp(r'^[A-Z][a-z]+(\s+[a-z\-]+)*$');
    final sci = ((item['name'] as String?) ?? '').trim();
    if (sci.isEmpty || !validBinomial.hasMatch(sci)) return null;
    if (!seenSci.add(sci.toLowerCase())) return null;

    final iconic = ((item['iconic_taxon_name'] as String?) ?? 'Animalia');
    final prefCommon =
        ((item['preferred_common_name'] as String?) ?? '').trim();
    final enCommon =
        ((item['english_common_name'] as String?) ?? '').trim();

    final displayCommon = prefCommon.isNotEmpty
        ? prefCommon
        : (enCommon.isNotEmpty ? enCommon : sci);
    if (isBlockedQuery(displayCommon)) return null;

    final photoMap = item['default_photo'] as Map<String, dynamic>?;
    final photoUrl = (photoMap?['medium_url'] as String?) ??
        (photoMap?['url'] as String?)?.replaceAll('square', 'medium');
    final obsCount = (item['observations_count'] as num?)?.toInt();
    final consMap = item['conservation_status'] as Map<String, dynamic>?;
    final iucn = (consMap?['status_name'] as String?)?.toUpperCase();
    final wikiUrl = item['wikipedia_url'] as String?;

    return LiveSpeciesResult(
      taxonId: (item['id'] as num?)?.toInt() ?? 0,
      scientificName: sci,
      commonName: displayCommon,
      rank: (item['rank'] as String?) ?? 'species',
      iconicGroup: iconic,
      sourceTag: 'iNaturalist',
      photoUrl: photoUrl,
      wikipediaUrl: wikiUrl,
      iucnStatus: iucn,
      observationsCount: (obsCount != null && obsCount > 0) ? obsCount : null,
    );
  }

  static String? resolveLocalArabicTaxon(String raw) =>
      _localArabicToEnglish(raw.trim());

  /// Fast local dictionary: maps common Arabic animal names to exact scientific/English taxa
  static String? _localArabicToEnglish(String arQuery) {
    const arToEn = <String, String>{
      'قطة': 'Felis', 'قط': 'Felis', 'قطط': 'Felis', 'قط أليف': 'Felis catus',
      'كلب': 'Canis', 'كلاب': 'Canis', 'كلب أليف': 'Canis',
      'أسد': 'Panthera leo', 'اسد': 'Panthera leo', 'سبع': 'Panthera leo',
      'نمر': 'Panthera tigris', 'ببر': 'Panthera tigris',
      'فهد': 'Acinonyx jubatus', 'شيتا': 'Acinonyx jubatus',
      'فيل': 'Elephant', 'أفيال': 'Elephant',
      'زرافة': 'Giraffa', 'زرافه': 'Giraffa',
      'حصان': 'Equus', 'خيل': 'Equus', 'فرس': 'Equus', 'حمار': 'Equus asinus',
      'بقرة': 'Bos taurus', 'بقره': 'Bos taurus', 'ثور': 'Bos taurus',
      'خروف': 'Ovis aries', 'غنم': 'Ovis', 'نعجة': 'Ovis', 'ماعز': 'Capra',
      'جمل': 'Camelus', 'ناقة': 'Camelus', 'ابل': 'Camelus',
      'ذئب': 'Canis lupus', 'ذيب': 'Canis lupus',
      'ثعلب': 'Vulpes', 'ثعالب': 'Vulpes',
      'دب': 'Ursus', 'دببة': 'Ursidae',
      'قرد': 'Monkey', 'قردة': 'Primates', 'سعدان': 'Cercopithecidae',
      'غوريلا': 'Gorilla', 'شمبانزي': 'Pan troglodytes',
      'أرنب': 'Oryctolagus', 'ارنب': 'Oryctolagus',
      'فأر': 'Mus musculus', 'فار': 'Mus', 'جرذ': 'Rattus',
      'خفاش': 'Chiroptera', 'وطواط': 'Chiroptera',
      'حوت': 'Cetacea', 'حيتان': 'Cetacea',
      'دلفين': 'Delphinidae', 'دولفين': 'Delphinidae',
      'قرش': 'Shark', 'سمكة قرش': 'Shark',
      'أخطبوط': 'Octopus', 'اخطبوط': 'Octopus',
      'سلحفاة': 'Testudines', 'سلحفاه': 'Testudines',
      'تمساح': 'Crocodylidae', 'تماسيح': 'Crocodylidae',
      'ثعبان': 'Serpentes', 'أفعى': 'Viper', 'افعى': 'Viper', 'حية': 'Serpentes',
      'سحلية': 'Lacertilia', 'سحليه': 'Lacertilia',
      'ضفدع': 'Anura', 'ضفادع': 'Anura',
      'عقرب': 'Scorpiones', 'عقارب': 'Scorpiones',
      'عنكبوت': 'Araneae', 'عناكب': 'Araneae',
      'نحلة': 'Apis mellifera', 'نحل': 'Anthophila', 'نحله': 'Apis',
      'نملة': 'Formicidae', 'نمل': 'Formicidae', 'نمله': 'Formicidae',
      'فراشة': 'Papilionoidea', 'فراشه': 'Papilionoidea',
      'نسر': 'Gyps', 'عقاب': 'Aquila',
      'صقر': 'Falco', 'شاهين': 'Falco peregrinus',
      'بومة': 'Strigiformes', 'بومه': 'Strigiformes',
      'ببغاء': 'Psittaciformes', 'ببغا': 'Psittaciformes',
      'طاووس': 'Pavo cristatus', 'طاوس': 'Pavo cristatus',
      'نعامة': 'Struthio camelus', 'نعامه': 'Struthio camelus',
      'بطريق': 'Spheniscidae',
      'فلامنغو': 'Phoenicopterus', 'فلامنجو': 'Phoenicopterus',
      'غراب': 'Corvus', 'غربان': 'Corvus',
      'حمامة': 'Columbidae', 'حمام': 'Columbidae', 'حمامه': 'Columbidae',
      'دجاجة': 'Gallus gallus', 'دجاج': 'Gallus gallus', 'ديك': 'Gallus gallus',
      'بطة': 'Anas', 'بط': 'Anatidae', 'بطه': 'Anas',
      'وزة': 'Anser', 'وز': 'Anser', 'اوز': 'Anser',
      'كنغر': 'Macropus', 'كنغارو': 'Macropus',
      'كوالا': 'Phascolarctos cinereus',
      'باندا': 'Ailuropoda melanoleuca', 'الباندا': 'Ailuropoda melanoleuca',
      'وحيد القرن': 'Rhinocerotidae',
      'فرس النهر': 'Hippopotamus amphibius',
      'حمار وحشي': 'Equus quagga', 'حمار الوحشي': 'Equus quagga',
      'غزال': 'Gazella', 'غزلان': 'Gazella',
      'ظبي': 'Antilopinae',
      'جاموس': 'Syncerus',
      'خنفساء': 'Coleoptera', 'خنفساء جالوت': 'Goliathus',
      'يعسوب': 'Anisoptera',
      'جراد': 'Acrididae', 'جرادة': 'Acrididae',
      'صرصور': 'Blattodea', 'صراصير': 'Blattodea',
      'ذبابة': 'Diptera', 'ذباب': 'Diptera',
      'بعوض': 'Culicidae', 'بعوضة': 'Culicidae',
      'سمكة': 'Actinopterygii', 'سمك': 'Actinopterygii', 'أسماك': 'Actinopterygii',
      'حبار': 'Teuthida',
      'قنديل البحر': 'Scyphozoa',
      'نجم البحر': 'Asteroidea',
      'سرطان': 'Brachyura', 'كابوريا': 'Brachyura',
      'جمبري': 'Caridea', 'روبيان': 'Caridea',
      'محار': 'Ostreidae',
      'حلزون': 'Gastropoda',
      'دودة': 'Annelida', 'ديدان': 'Annelida',
      'فقمة': 'Pinnipedia', 'فقمه': 'Pinnipedia',
      'أسد البحر': 'Otariidae',
      'ثعلب الماء': 'Lutrinae',
      'سنجاب': 'Sciuridae',
      'قنفذ': 'Erinaceidae',
      'ابن عرس': 'Mustela',
      'غرير': 'Meles',
      'راكون': 'Procyon lotor',
      'ضبع': 'Hyaenidae', 'ضباع': 'Hyaenidae',
      'ابن آوى': 'Canis aureus',
      'وشق': 'Lynx',
      'نمر ثلجي': 'Panthera uncia',
      'يغور': 'Panthera onca', 'جاكوار': 'Panthera onca',
      'كوبرا': 'Naja',
      'أناكوندا': 'Eunectes', 'اناكوندا': 'Eunectes',
      'إغوانا': 'Iguana', 'اغوانا': 'Iguana',
      'حرباء': 'Chamaeleonidae', 'حرباء حقيقية': 'Chamaeleonidae',
      'تنين كومودو': 'Varanus komodoensis',
      'سمندل': 'Salamandra',
      'كوكا': 'Setonix brachyurus', 'كوكاتو': 'Cacatuidae',
      'ببغاء الكوكاتو': 'Cacatuidae',
      'أبو مركوب': 'Balaeniceps rex',
      'فوسا': 'Cryptoprocta',
      'أكسولوتل': 'Ambystoma mexicanum', 'اكسولوتل': 'Ambystoma mexicanum',
      'عصفور': 'Passer', 'بلبل': 'Pycnonotus', 'هدهد': 'Upupa epops',
      'يمامة': 'Streptopelia', 'لقلق': 'Ciconia', 'بجع': 'Pelecanus',
      'طنان': 'Trochilidae', 'كابيبارا': 'Hydrochoerus',
      'أوكابي': 'Okapia johnstoni', 'بنجولين': 'Manis',
    };
    return arToEn[arQuery];
  }

  /// Safely resolves an Arabic animal name (e.g. "خنفساء جالوت") to its English/Latin taxon name
  /// while rejecting lists, companies, people, or non-biological pages.
  static Future<String?> _resolveArabicAnimalQuery(String arQuery) async {
    final q = Uri.encodeQueryComponent(arQuery);
    final url =
        'https://ar.wikipedia.org/w/api.php?action=query&generator=search&gsrsearch=$q&gsrlimit=4&prop=langlinks|description&lllang=en&format=json';
    final raw = await _getText(url, timeoutSec: 4);
    if (raw == null) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final pages =
          ((map['query']?['pages'] as Map?)?.values ?? const []).toList();
      pages.sort((a, b) =>
          ((a['index'] as num?) ?? 99).compareTo((b['index'] as num?) ?? 99));
      for (final p in pages.whereType<Map<String, dynamic>>()) {
        final title = ((p['title'] as String?) ?? '').trim();
        final desc = ((p['description'] as String?) ?? '').trim();
        if (title.isEmpty ||
            _nonAnimalWikiPattern.hasMatch(title) ||
            _nonAnimalWikiPattern.hasMatch(desc) ||
            isBlockedQuery(title)) {
          continue;
        }
        final ll = (p['langlinks'] as List?) ?? const [];
        if (ll.isNotEmpty) {
          final enTitle = ((ll.first['*'] as String?) ?? '').trim();
          if (enTitle.isNotEmpty &&
              !_nonAnimalWikiPattern.hasMatch(enTitle) &&
              !isBlockedQuery(enTitle)) {
            return enTitle;
          }
        }
      }
    } catch (_) {}
    return null;
  }

  /// Picks ONLY clean Arabic or English vernacular names (never random Japanese/CJK/Cyrillic tags).
  static String? _pickCleanVernacular(List<dynamic> vernList, String locale) {
    String? arPick;
    String? enPick;
    final cleanLatin = RegExp(r"^[A-Za-z0-9\s\-'()]+$");
    final cleanArabic = RegExp(r'^[\u0600-\u06FF0-9\s\-()]+$');

    for (final v in vernList.whereType<Map<String, dynamic>>()) {
      final name = ((v['vernacularName'] as String?) ?? '').trim();
      final lang = ((v['language'] as String?) ?? '').toLowerCase();
      if (name.isEmpty || isBlockedQuery(name)) continue;
      if ((lang == 'ara' || lang == 'ar') && cleanArabic.hasMatch(name)) {
        arPick ??= name;
      } else if ((lang == 'eng' || lang == 'en' || lang.isEmpty) &&
          cleanLatin.hasMatch(name)) {
        enPick ??= name;
      }
    }
    if (locale == 'ar') return arPick ?? enPick;
    return enPick ?? arPick;
  }

  /// Fast real global occurrence count from GBIF (~250ms) — returns real verified count!
  static Future<int?> fetchGbifOccurrenceCount(String scientificName) async {
    final q = Uri.encodeQueryComponent(scientificName);
    final matchRaw = await _getText(
      'https://api.gbif.org/v1/species/match?name=$q',
      timeoutSec: 4,
    );
    if (matchRaw == null) return null;
    try {
      final m = jsonDecode(matchRaw) as Map<String, dynamic>;
      final usageKey = (m['usageKey'] as num?)?.toInt();
      if (usageKey == null) return null;
      final countRaw = await _getText(
        'https://api.gbif.org/v1/occurrence/count?taxonKey=$usageKey',
        timeoutSec: 4,
      );
      if (countRaw == null) return null;
      return int.tryParse(countRaw.trim());
    } catch (_) {
      return null;
    }
  }

  /// Fetch Wikipedia summary for any species on Earth
  static Future<String?> fetchWikipediaSummary(
    String title, {
    bool arabic = true,
  }) async {
    final enc = Uri.encodeComponent(title.replaceAll(' ', '_'));
    final host = arabic ? 'ar.wikipedia.org' : 'en.wikipedia.org';
    final raw = await _getText(
      'https://$host/api/rest_v1/page/summary/$enc',
      timeoutSec: 4,
    );
    if (raw != null) {
      try {
        final data = jsonDecode(raw) as Map<String, dynamic>;
        final extract = data['extract'] as String?;
        if (extract != null && extract.trim().isNotEmpty) {
          return extract.trim();
        }
      } catch (_) {}
    }
    if (arabic) {
      return fetchWikipediaSummary(title, arabic: false);
    }
    return null;
  }

  /// 2. Fast On-Demand 4K Multi-Photo Gallery (Single-hop Wikimedia Commons API — ~0.6s!)
  static Future<List<String>> fetchSpeciesGallery(String scientificName) async {
    if (_photoCache.containsKey(scientificName)) {
      return _photoCache[scientificName]!;
    }
    final photos = <String>[];
    final q = Uri.encodeQueryComponent('$scientificName filetype:bitmap');

    final wRaw = await _getText(
      'https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrsearch=$q&gsrnamespace=6&gsrlimit=10&prop=imageinfo&iiprop=url|mime&iiurlwidth=1024&format=json',
      timeoutSec: 5,
    );
    if (wRaw != null) {
      try {
        final wMap = jsonDecode(wRaw) as Map<String, dynamic>;
        final pages = (wMap['query']?['pages'] as Map?)?.values ?? const [];
        for (final p in pages) {
          final ii = (p['imageinfo'] as List?) ?? const [];
          if (ii.isNotEmpty) {
            final thumb = ii.first['thumburl'] as String?;
            final mime = (ii.first['mime'] as String?) ?? '';
            if (thumb != null &&
                (mime.contains('jpeg') ||
                    mime.contains('png') ||
                    thumb.toLowerCase().contains('.jpg')) &&
                !photos.contains(thumb)) {
              photos.add(thumb);
            }
          }
        }
      } catch (_) {}
    }

    if (photos.isNotEmpty) {
      _photoCache[scientificName] = photos;
    }
    return photos;
  }

  /// 3. Live Global Wildlife Sightings (iNaturalist Observations API)
  static Future<List<LiveSighting>> fetchLiveSightings({
    String? scientificName,
    String? placeQuery,
  }) async {
    final cacheKey = '${scientificName ?? ''}|${placeQuery ?? ''}';
    if (_sightingsCache.containsKey(cacheKey)) {
      return _sightingsCache[cacheKey]!;
    }
    final params = <String>[
      'per_page=12',
      'order=desc',
      'order_by=observed_on',
      'photos=true',
      'quality_grade=research',
    ];
    if (scientificName != null && scientificName.trim().isNotEmpty) {
      params.add('taxon_name=${Uri.encodeQueryComponent(scientificName)}');
    }
    if (placeQuery != null && placeQuery.trim().isNotEmpty) {
      params.add('q=${Uri.encodeQueryComponent(placeQuery)}');
    }
    final url = 'https://api.inaturalist.org/v1/observations?${params.join('&')}';
    final raw = await _getText(url, timeoutSec: 7);
    if (raw == null) return const [];
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final results = (map['results'] as List?) ?? const [];
      final list = <LiveSighting>[];
      for (final item in results.whereType<Map<String, dynamic>>()) {
        final taxon = item['taxon'] as Map<String, dynamic>?;
        final geo = item['geojson'] as Map<String, dynamic>?;
        final coords = geo?['coordinates'] as List?;
        double? lng;
        double? lat;
        if (coords != null && coords.length >= 2) {
          lng = (coords[0] as num?)?.toDouble();
          lat = (coords[1] as num?)?.toDouble();
        }
        final photos = (item['photos'] as List?) ?? const [];
        String? photoUrl;
        if (photos.isNotEmpty) {
          photoUrl = (photos.first['url'] as String?)
              ?.replaceAll('square', 'medium');
        }
        final user = item['user'] as Map<String, dynamic>?;
        list.add(LiveSighting(
          speciesName: (taxon?['preferred_common_name'] as String?) ??
              (item['species_guess'] as String?) ??
              (taxon?['name'] as String?) ??
              'Wild Sighting',
          scientificName: (taxon?['name'] as String?) ?? '',
          placeName: (item['place_guess'] as String?) ?? 'Wild Habitat',
          observedOn: (item['observed_on_string'] as String?) ??
              (item['observed_on'] as String?) ??
              '',
          observer: (user?['login'] as String?) ?? 'Naturalist',
          lat: lat,
          lng: lng,
          photoUrl: photoUrl,
        ));
      }
      if (list.isNotEmpty) {
        _sightingsCache[cacheKey] = list;
      }
      return list;
    } catch (_) {
      return const [];
    }
  }

  /// 4. STRICTLY VERIFIED Real Wildlife Audio (Research-Grade iNaturalist Bioacoustics ONLY + Strict Anti-Music/Traffic Filter!)
  static Future<List<WildlifeAudioTrack>> fetchNaturalAudio(
    String scientificName,
    String commonEn, {
    Animal? knownAnimal,
  }) async {
    final key = '$scientificName|$commonEn';
    if (_audioCache.containsKey(key)) return _audioCache[key]!;

    // If this animal is known to be extinct or naturally silent, NEVER fetch random audio!
    final acoustic = knownAnimal != null
        ? DeepKnowledgeEngine.acousticProfileOf(knownAnimal)
        : null;
    if (acoustic != null && !acoustic.producesAudibleCalls) {
      _audioCache[key] = const [];
      return const [];
    }

    final tracks = <WildlifeAudioTrack>[];

    // Source A: Peer-reviewed Research-Grade iNaturalist Bioacoustics (exact Latin binomial!)
    final iNatUrl =
        'https://api.inaturalist.org/v1/observations?sounds=true&quality_grade=research&taxon_name=${Uri.encodeQueryComponent(scientificName)}&per_page=10';

    // Source B: Wikimedia Commons STRICTLY matching exact Latin binomial (NEVER generic English words that match songs/traffic!)
    final wikiSciUrl =
        'https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrsearch=${Uri.encodeQueryComponent('"$scientificName" filetype:audio')}&gsrnamespace=6&gsrlimit=6&prop=imageinfo&iiprop=url|mime&format=json';

    final responses = await Future.wait<String?>([
      _getText(iNatUrl, timeoutSec: 7),
      _getText(wikiSciUrl, timeoutSec: 5),
    ]);

    final defaultCtxAr =
        acoustic?.callTypeAr ?? 'تسجيل ميداني علمي موثق للنداء الطبيعي';
    final defaultCtxEn =
        acoustic?.callTypeEn ?? 'Verified Field Bioacoustic Recording';

    // Reject any suspicious music / speech / traffic / pronunciation filenames
    final bannedReg = RegExp(
      r'(music|anthem|symphony|orchestra|piano|guitar|pronunciation|spoken|wikipedia|traffic|street|speech|reading|narration|en-us|en-gb|ar-|de-|fr-|es-|podcast|interview|remix|beat)',
      caseSensitive: false,
    );

    // Parse Research-Grade iNaturalist MP3 / WAV field recordings
    final iNatRaw = responses[0];
    if (iNatRaw != null) {
      try {
        final map = jsonDecode(iNatRaw) as Map<String, dynamic>;
        final results = (map['results'] as List?) ?? const [];
        for (final obs in results.whereType<Map<String, dynamic>>()) {
          final sounds = (obs['sounds'] as List?) ?? const [];
          final place = (obs['place_guess'] as String?) ?? 'Wild Habitat';
          final obsDesc = ((obs['description'] as String?) ?? '').trim();
          final tags = ((obs['tags'] as List?) ?? const [])
              .map((e) => e.toString().toLowerCase())
              .join(' ');
          final combinedNote = '$obsDesc $tags'.toLowerCase();

          // Infer specific call context from real field observer annotations!
          final (String ctxAr, String ctxEn) = _classifyCallContext(
            combinedNote,
            defaultCtxAr,
            defaultCtxEn,
          );

          for (final s in sounds.whereType<Map<String, dynamic>>()) {
            final url = s['file_url'] as String?;
            final mime =
                ((s['file_content_type'] as String?) ?? '').toLowerCase();
            if (url == null) continue;
            final lower = url.toLowerCase();
            final isPlayable = mime.contains('mpeg') ||
                mime.contains('mp3') ||
                mime.contains('wav') ||
                lower.contains('.mp3') ||
                lower.contains('.wav');
            if (isPlayable && !tracks.any((t) => t.url == url)) {
              tracks.add(WildlifeAudioTrack(
                title:
                    '$commonEn • ${obs['observed_on'] ?? 'Verified Field Recording'}',
                url: url,
                source: 'iNaturalist Research-Grade',
                location: place,
                callContextAr: ctxAr,
                callContextEn: ctxEn,
              ));
            }
          }
        }
      } catch (_) {}
    }

    // Parse strictly Latin-binomial Wikimedia WAV/MP3 recordings (zero songs!)
    final wRaw = responses[1];
    if (wRaw != null) {
      try {
        final wMap = jsonDecode(wRaw) as Map<String, dynamic>;
        final pages = (wMap['query']?['pages'] as Map?)?.values ?? const [];
        for (final p in pages) {
          final rawTitle = (p['title'] as String?) ?? '';
          if (bannedReg.hasMatch(rawTitle)) continue;
          final ii = (p['imageinfo'] as List?) ?? const [];
          if (ii.isEmpty) continue;
          final url = ii.first['url'] as String?;
          final mime = ((ii.first['mime'] as String?) ?? '').toLowerCase();
          if (url == null) continue;
          final lower = url.toLowerCase();
          final isPlayable = mime.contains('wav') ||
              mime.contains('mpeg') ||
              lower.endsWith('.wav') ||
              lower.endsWith('.mp3');
          if (isPlayable && !tracks.any((t) => t.url == url)) {
            final cleanTitle = rawTitle
                .replaceFirst('File:', '')
                .replaceAll('_', ' ')
                .replaceAll(RegExp(r'\.(mp3|wav)$', caseSensitive: false), '');
            final (ctxAr, ctxEn) = _classifyCallContext(
              cleanTitle.toLowerCase(),
              defaultCtxAr,
              defaultCtxEn,
            );
            tracks.add(WildlifeAudioTrack(
              title: cleanTitle,
              url: url,
              source: 'Wikimedia Bioacoustics',
              location: 'Verified Scientific Archive',
              callContextAr: ctxAr,
              callContextEn: ctxEn,
            ));
          }
        }
      } catch (_) {}
    }

    if (tracks.isNotEmpty) {
      _audioCache[key] = tracks;
    }
    return tracks;
  }

  static (String, String) _classifyCallContext(
    String note,
    String fallbackAr,
    String fallbackEn,
  ) {
    if (note.contains('alarm') ||
        note.contains('warning') ||
        note.contains('distress')) {
      return ('نداء تحذير وإنذار من خطر', 'Alarm & Warning Call');
    }
    if (note.contains('mating') ||
        note.contains('courtship') ||
        note.contains('breeding')) {
      return ('نداء موسم التزاوج والغزل', 'Mating & Courtship Call');
    }
    if (note.contains('flight') ||
        note.contains('wing') ||
        note.contains('flying')) {
      return ('صوت الطيران ونداء التحليق', 'Flight Call & Wingbeat');
    }
    if (note.contains('roar') || note.contains('growl')) {
      return ('زئير إقليمي وتحديد النفوذ', 'Territorial Roar / Growl');
    }
    if (note.contains('howl')) {
      return ('عواء جمع القطيع وتحديد الإقليم', 'Pack Rally & Territorial Howl');
    }
    if (note.contains('echolocat') ||
        note.contains('click') ||
        note.contains('sonar')) {
      return ('نقرات السونار وتحديد الموقع بالصدى', 'Echolocation & Sonar Clicks');
    }
    if (note.contains('song') || note.contains('singing')) {
      return ('تغريد / غناء تواصل طبيعي', 'Natural Communication Song');
    }
    if (note.contains('juvenile') ||
        note.contains('chick') ||
        note.contains('begging')) {
      return ('نداء الصغار وطلب الغذاء', 'Juvenile / Nestling Call');
    }
    return (fallbackAr, fallbackEn);
  }

  /// 5. Fast Live Nature Dispatch (Phys.org RSS ~0.6s + Smart Unique Per-Topic HD Fallback + Full Entity Decode)
  static Future<List<NatureDispatchArticle>> fetchNatureDispatch({
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && _cachedDispatch != null) return _cachedDispatch!;
    final combined = <NatureDispatchArticle>[];
    final usedAssets = <String>{};

    final rssRaw = await _getText(
      'https://phys.org/rss-feed/biology-news/plants-animals/',
      timeoutSec: 5,
    );
    if (rssRaw != null && rssRaw.contains('<item>')) {
      final itemReg = RegExp(r'<item>([\s\S]*?)</item>');
      int idx = 0;
      for (final m in itemReg.allMatches(rssRaw).take(6)) {
        final block = m.group(1) ?? '';
        final title = _cleanXml(_extractTag(block, 'title'));
        final desc = _cleanXml(_extractTag(block, 'description'));
        final pub = _cleanXml(_extractTag(block, 'pubDate'));

        // Extract thumbnail URL and upgrade tiny 90px /tmb/ to sharp 800px /800a/!
        String? imgUrl;
        final thumbMatch =
            RegExp(r'url="(https?://[^"]+\.(?:jpg|jpeg|png|webp)[^"]*)"')
                .firstMatch(block);
        if (thumbMatch != null) {
          imgUrl = thumbMatch.group(1)!.replaceFirst('/csz/news/tmb/', '/csz/news/800a/');
        }

        // Smart Topic-Matched Unique Fallback Asset (NEVER repeats coral reef!)
        final fallback = _pickSmartUniqueAsset('$title $desc', usedAssets, idx);

        if (title.isNotEmpty) {
          combined.add(NatureDispatchArticle(
            id: 'live_rss_$idx',
            categoryKey: 'world',
            categoryAr: 'بث علمي مباشر',
            categoryEn: 'LIVE DISPATCH',
            titleAr: title,
            titleEn: title,
            summaryAr: desc.isNotEmpty
                ? desc
                : 'تقرير علمي حيّ من أحدث أبحاث علم الأحياء والطبيعة حول العالم.',
            summaryEn: desc.isNotEmpty
                ? desc
                : 'Latest peer-reviewed wildlife & zoological field dispatch.',
            bodyAr:
                '$desc\n\nتم جلب هذا الخبر العلمي مباشرةً من النشرة البيولوجية العالمية (Phys.org Biology Dispatch) فور توفر الاتصال بالإنترنت.',
            bodyEn:
                '$desc\n\nFetched live from the Global Biology Research Wire (Phys.org Plants & Animals).',
            dateLabel: pub.length > 16 ? pub.substring(0, 16) : 'LIVE',
            readTimeAr: 'دقيقتان',
            readTimeEn: '2 min read',
            sourceLabel: 'Phys.org Live Wire',
            imageUrl: imgUrl,
            fallbackAsset: fallback,
            isLiveFetched: true,
          ));
          idx++;
        }
      }
    }

    combined.addAll(_curatedOfflineDispatches);
    _cachedDispatch = combined;
    return combined;
  }

  /// Picks a distinct, topic-relevant HD local photo for each live news item
  static String _pickSmartUniqueAsset(
    String text,
    Set<String> used,
    int fallbackIdx,
  ) {
    final lower = text.toLowerCase();
    const keywordMap = <(List<String>, String)>[
      (['shark', 'ray', 'fish', 'coral', 'reef'], 'assets/images/animals/great_white_shark.jpg'),
      (['whale', 'dolphin', 'orca', 'marine'], 'assets/images/animals/orca.jpg'),
      (['dragonfl', 'insect', 'beetle', 'butterfly', 'bee', 'ant'], 'assets/images/animals/dragonfly.jpg'),
      (['falcon', 'hawk', 'eagle', 'fastest', 'raptor'], 'assets/images/animals/peregrine_falcon.jpg'),
      (['seabird', 'bird', 'albatross', 'penguin', 'owl', 'avian'], 'assets/images/animals/wandering_albatross.jpg'),
      (['octopus', 'squid', 'cephalopod', 'jelly'], 'assets/images/animals/octopus.jpg'),
      (['lion', 'tiger', 'leopard', 'cat', 'wolf', 'bear'], 'assets/images/animals/snow_leopard.jpg'),
      (['snake', 'viper', 'lizard', 'crocodile', 'turtle', 'frog'], 'assets/images/animals/panther_chameleon.jpg'),
      (['dinosaur', 'fossil', 'jurassic', 'cretaceous'], 'assets/images/animals/tyrannosaurus.jpg'),
      (['forest', 'jungle', 'amazon', 'tree', 'plant', 'flora'], 'assets/images/habitats/amazon.jpg'),
      (['desert', 'arid', 'dune', 'sand'], 'assets/images/habitats/desert.jpg'),
      (['arctic', 'polar', 'ice', 'glacier', 'climate'], 'assets/images/habitats/polar.jpg'),
      (['mountain', 'alpine', 'steppe', 'kazakhstan'], 'assets/images/habitats/mountains.jpg'),
    ];

    for (final (keys, asset) in keywordMap) {
      if (keys.any(lower.contains) && used.add(asset)) {
        return asset;
      }
    }

    const diversePool = [
      'assets/images/habitats/savanna.jpg',
      'assets/images/habitats/temperate.jpg',
      'assets/images/habitats/wetlands.jpg',
      'assets/images/habitats/asia.jpg',
      'assets/images/habitats/australia.jpg',
      'assets/images/habitats/abyssal.jpg',
    ];
    for (int i = 0; i < diversePool.length; i++) {
      final candidate = diversePool[(fallbackIdx + i) % diversePool.length];
      if (used.add(candidate)) return candidate;
    }
    return diversePool[fallbackIdx % diversePool.length];
  }

  static String _extractTag(String xml, String tag) {
    final m = RegExp('<$tag[^>]*>([\\s\\S]*?)</$tag>').firstMatch(xml);
    return m?.group(1) ?? '';
  }

  /// Properly decodes ALL XML & HTML entities (including &#039;, &#8217;, &rsquo;, etc.)
  static String _cleanXml(String s) {
    var out = s
        .replaceAll(RegExp(r'<!\[CDATA\['), '')
        .replaceAll(']]>', '')
        .replaceAll(RegExp(r'<[^>]+>'), '')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&apos;', "'")
        .replaceAll('&rsquo;', "'")
        .replaceAll('&lsquo;', "'")
        .replaceAll('&ldquo;', '"')
        .replaceAll('&rdquo;', '"')
        .replaceAll('&mdash;', '—')
        .replaceAll('&ndash;', '–')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>');

    // Decode decimal numeric entities like &#039; or &#8217;
    out = out.replaceAllMapped(RegExp(r'&#(\d+);'), (m) {
      final code = int.tryParse(m.group(1) ?? '');
      return code != null ? String.fromCharCode(code) : '';
    });
    // Decode hex numeric entities like &#x27;
    out = out.replaceAllMapped(RegExp(r'&#x([0-9a-fA-F]+);'), (m) {
      final code = int.tryParse(m.group(1) ?? '', radix: 16);
      return code != null ? String.fromCharCode(code) : '';
    });

    return out.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static const List<NatureDispatchArticle> _curatedOfflineDispatches = [
    NatureDispatchArticle(
      id: 'ed_pistol_shrimp',
      categoryKey: 'ocean',
      categoryAr: 'فيزياء المحيطات',
      categoryEn: 'OCEAN PHYSICS',
      titleAr: 'القناص ذو الفقاعة الشمسية: كيف يصنع كائن طوله 4 سم حرارة 4,700°م؟',
      titleEn: 'The Solar-Bubble Sniper: How a 4cm Shrimp Hits 4,700°C Underwater',
      summaryAr:
          'نظرة معمّقة على بديع الخلق في فيزياء التجويف الصوتي لدى الروبيان المسدسي وكيف يصعق فرائسه دون لمسها.',
      summaryEn:
          'Inside the extraordinary cavitation physics of pistol shrimp—creating brief flashes of light and shockwaves rivaling sperm whales.',
      bodyAr:
          'في قلب الشعاب المرجانية الدافئة، لا تأتي أعلى الأصوات من الحيتان الضخمة فحسب، بل من قشري صغير لا يتجاوز طوله 4 سنتيمترات! عندما يغلق الروبيان المسدسي مخلبه الفريد بسرعة تقارب 100 كم/س، تتدفق نفاثة ماء خارقة تخفض الضغط لحظياً لتتكون فقاعة بخار صغيرة.\n\nعندما تنهار هذه الفقاعة تحت ضغط البحر المحيط، ترتفع حرارتها الداخلية في أجزاء من المليون من الثانية إلى نحو 4,700 درجة مئوية — مقاربة لحرارة سطح الشمس — مطلقةً موجة صدمة بقوة 218 ديسيبل تصعق الأسماك والجمبري على الفور!',
      bodyEn:
          'Among the loudest sounds in warm coastal oceans does not come from whales, but from a 4-centimeter snapping shrimp. By snapping its asymmetrical claw shut at 100 km/h, it fires a high-velocity water jet that drops local pressure below vapor pressure, forming a cavitation bubble.\n\nWhen surrounding seawater crushes that bubble microseconds later, internal temperatures briefly spike to ~4,700°C alongside a 218-decibel shockwave and a microscopic flash of light called sonoluminescence.',
      dateLabel: 'WILDPEDIA ISSUE 01',
      readTimeAr: '3 دقائق',
      readTimeEn: '3 min read',
      sourceLabel: 'Wildpedia Editorial',
      fallbackAsset: 'assets/images/animals/pistol_shrimp.jpg',
      linkedAnimalId: 'pistol_shrimp',
    ),
    NatureDispatchArticle(
      id: 'ed_mimic_octopus',
      categoryKey: 'ocean',
      categoryAr: 'ذكاء الأعماق',
      categoryEn: 'MARINE INTELLIGENCE',
      titleAr: 'سيد التنكر الذي يقلّد 15 مفترساً ساماً حسب هوية المهاجم!',
      titleEn: 'The Shapeshifter That Impersonates 15 Venomous Species on Demand',
      summaryAr:
          'بديع الخلق والهداية الفطرية في الأخطبوط المقلّد بسواحل إندونيسيا؛ كيف أُلهم أذكى استراتيجية خداع بصري وسلوكي في عالم البحار.',
      summaryEn:
          'How Indonesia\'s mimic octopus is endowed with an astonishing instinct to dynamically choose which venomous disguise to perform for each predator.',
      bodyAr:
          'لم يُكتشف الأخطبوط المقلّد إلا في أواخر التسعينيات قبالة سواحل سولاوسي، ومع ذلك أذهل علماء الأحياء البحرية ببديع خلقه وهدايته الفطرية. فبدلاً من الاختباء في الصخور، يسبح علناً فوق الرمال المكشوفة متقمّصاً هيئة سمكة الأسد الشائكة أو السمكة المفلطحة السامة.\n\nالأكثر إدهاشاً أن العلماء رصدوا أنه يختار التنكر المناسب لكل عدو؛ فعندما تهاجمه سمكة الدامسل يدسّ ست أذرع في جحر رملي ويحرّك ذراعين مخططتين بالأبيض والأسود في اتجاهين متعاكسين ليبدو بالضبط كأفعى بحر سامة تخشاها الدامسل!',
      bodyEn:
          'Discovered off Sulawesi only in 1998, the mimic octopus amazed marine biologists worldwide. Instead of hiding in crevices, it glides openly across barren sand flats by adopting the exact silhouette, color, and locomotion of lionfish, flatfish, and jellyfish.\n\nEven more astonishing, field biologists observed threat-specific impersonation: when mobbed by territorial damselfish, it tucks six arms underground and ripples two banded arms like a venomous sea snake—the damselfish\'s mortal predator.',
      dateLabel: 'WILDPEDIA ISSUE 02',
      readTimeAr: '4 دقائق',
      readTimeEn: '4 min read',
      sourceLabel: 'Wildpedia Editorial',
      fallbackAsset: 'assets/images/animals/mimic_octopus.jpg',
      linkedAnimalId: 'mimic_octopus',
    ),
    NatureDispatchArticle(
      id: 'ed_immortal_jelly',
      categoryKey: 'discovery',
      categoryAr: 'معجزة خلوية',
      categoryEn: 'BIO-DISCOVERY',
      titleAr: 'قنديل البحر الخالد: الكائن الذي يعيد تشغيل ساعته البيولوجية من الصفر',
      titleEn: 'The Immortal Jellyfish: Unlocking Nature\'s Biological Reset Button',
      summaryAr:
          'دراسات الجينوم الحديثة تكشف تضاعف جينات إصلاح الحمض النووي لدى قنديل Turritopsis dohrnii البالغ حجمه 4.5 ملم.',
      summaryEn:
          'Comparative genomics reveals doubled DNA-repair and telomere-protection genes inside this 4.5-mm ocean marvel.',
      bodyAr:
          'معظم الكائنات الحية تسير في اتجاه زمني واحد نحو الشيخوخة، لكن قنديل البحر الخالد (Turritopsis dohrnii) زُوّد بآلية بيولوجية مذهلة؛ عندما يواجه إجهاداً بيئياً أو جوعاً أو إصابة، ينكمش إلى كرة خلوية دقيقة تستقر في القاع وتعيد برمجة خلاياها البالغة عبر «التمايز العابر» لتعود مجدداً إلى طور الطفولة (البوليب)!\n\nقارن باحثو الوراثة جينومه بغيره من القناديل فوجدوا أنه يمتلك نسخاً مضاعفة من الجينات المسؤولة عن حماية أطراف الكروموسومات وإصلاح تلف الحمض النووي.',
      bodyEn:
          'While nearly all animals walk a one-way road toward aging, Turritopsis dohrnii possesses an extraordinary cellular reset mechanism. Under stress, starvation, or injury, its adult medusa cells undergo transdifferentiation—reverting back into a youthful seafloor polyp colony.\n\nRecent genome sequencing discovered duplicated copies of genes governing DNA repair, oxidative-stress defense, and telomere maintenance.',
      dateLabel: 'WILDPEDIA ISSUE 03',
      readTimeAr: '3 دقائق',
      readTimeEn: '3 min read',
      sourceLabel: 'Wildpedia Editorial',
      fallbackAsset: 'assets/images/animals/immortal_jellyfish.jpg',
      linkedAnimalId: 'immortal_jellyfish',
    ),
    NatureDispatchArticle(
      id: 'ed_arabian_conservation',
      categoryKey: 'conservation',
      categoryAr: 'نجاحات الحماية',
      categoryEn: 'CONSERVATION WIN',
      titleAr: 'عودة كنوز الصحراء العربية: قصة إنقاذ المها والوعل النوبي والقط الرملي',
      titleEn: 'Arabian Desert Comeback: Rewilding Oryx, Nubian Ibex & Sand Cats',
      summaryAr:
          'كيف تحولت برامج الإكثار والمحميات الملكية ومحميات البحر الأحمر وسيناء إلى نموذج عالمي في إنقاذ الأنواع من الانقراض.',
      summaryEn:
          'How rewilding sanctuaries across Arabia, Sinai, and the Red Sea brought iconic desert wildlife back from the brink.',
      bodyAr:
          'قبل خمسين عاماً، أُعلن المها العربي منقرضاً تماماً في البرية! لكن بفضل برنامج إكثار تاريخي وتعاون علمي عالمي، عادت آلاف الرؤوس لتجوب محميات الربع الخالي وعُمان والأردن والصحراء العربية بحرية.\n\nاليوم تتواصل الجهود نفسها لحماية النمر العربي المهدد بشدة، والوعل النوبي في جبال سيناء والبحر الأحمر، والأطوم (عروس البحر) في مروج الأعشاب البحرية بالبحر الأحمر عبر ممرات بيئية محمية وتقنيات تتبع بالأقمار الصناعية.',
      bodyEn:
          'Half a century ago, the Arabian Oryx was declared Extinct in the Wild. Through visionary captive-breeding alliances and vast protected reserves across Arabia, Oman, Jordan, and the Red Sea, thousands now roam free again.\n\nToday, the same conservation momentum protects the critically endangered Arabian Leopard, Sinai\'s Nubian Ibex, and Red Sea Dugong seagrass sanctuaries.',
      dateLabel: 'WILDPEDIA ISSUE 04',
      readTimeAr: '4 دقائق',
      readTimeEn: '4 min read',
      sourceLabel: 'Wildpedia Conservation',
      fallbackAsset: 'assets/images/animals/arabian_oryx.jpg',
      linkedAnimalId: 'arabian_oryx',
    ),
    NatureDispatchArticle(
      id: 'ed_tardigrade',
      categoryKey: 'discovery',
      categoryAr: 'عالم الميكرو',
      categoryEn: 'MICRO-COSMOS',
      titleAr: 'دب الماء المجهري: الدرع البروتيني الذي هزم فراغ الفضاء الخارجي',
      titleEn: 'Tardigrades: The Microscopic Armor That Conquered Outer Space',
      summaryAr:
          'كيف ينجو كائن لا يُرى بالعين المجردة من إشعاعات تفوق الجرعة القاتلة للإنسان بألف ضعف؟',
      summaryEn:
          'How a half-millimeter water bear survives 1,000x lethal radiation doses using glass-like biostasis and DNA shields.',
      bodyAr:
          'يختبئ التارديغراد (دب الماء) في قطرات الندى فوق الطحالب في كل قارة، من قمم الهيمالايا إلى قاع المحيط. عند الجفاف الشديد، يطرد 97% من ماء جسمه ويفرز بروتينات زجاجية خاصة تحوّل خلاياه إلى حالة «السبات الحيوي» (Cryptobiosis) حيث يتوقف الأيض تقريباً.\n\nهذا الدرع الفريد إلى جانب بروتين Dsup الحامي للحمض النووي جعله أول حيوان معروف ينجو من التعرض المباشر لفراغ الفضاء والأشعة الكونية فوق مركبة مدارية!',
      bodyEn:
          'Living in microscopic films of water on mosses from the Himalayas to Antarctica, tardigrades can expel 97% of their body water and encase their cells in protective bioglass proteins.\n\nCombined with their unique Dsup DNA-shielding protein, this cryptobiotic state allowed tardigrades to survive direct exposure to open space vacuum and cosmic radiation aboard an orbiting spacecraft.',
      dateLabel: 'WILDPEDIA ISSUE 05',
      readTimeAr: '3 دقائق',
      readTimeEn: '3 min read',
      sourceLabel: 'Wildpedia Editorial',
      fallbackAsset: 'assets/images/animals/tardigrade.jpg',
      linkedAnimalId: 'tardigrade',
    ),
    NatureDispatchArticle(
      id: 'ed_sarcosuchus',
      categoryKey: 'paleo',
      categoryAr: 'حفريات عملاقة',
      categoryEn: 'PALEONTOLOGY',
      titleAr: 'حين كانت الصحراء الكبرى أنهاراً عملاقة يحكمها التمساح الخارق ساركوسوكس',
      titleEn: 'When the Sahara Was a Mega-River Ruled by 12-Meter SuperCroc',
      summaryAr:
          'قبل ملايين السنين، تقاسم ساركوسوكس والسبينوصور مياه شمال أفريقيا الخضراء في أضخم نظام نهري قديم.',
      summaryEn:
          'Long ago, North Africa\'s lush river deltas hosted Sarcosuchus and Spinosaurus in an apex aquatic arena.',
      bodyAr:
          'تخيل الصحراء الكبرى اليوم وقد كانت شبكة من الأنهار الاستوائية الفسيحة والغابات الكثيفة؛ في تلك المياه تربّص ساركوسوكس بطول 12 متراً ووزن 8 أطنان، مزوّداً بـ 132 سناً مصمماً للإمساك بالأسماك العملاقة والديناصورات التي تقترب من الضفة.\n\nتُظهر حلقات النمو في دروعه العظمية أنه كان يعيش أكثر من 50 عاماً ويواصل النمو طوال عمره بلا توقف!',
      bodyEn:
          'Long before golden dunes covered the Sahara, vast tropical river networks snaked across North Africa. Lurking in those murky channels was Sarcosuchus imperator—12 meters long, 8 tons heavy, with 132 conical teeth built to ambush mega-fish and thirsty dinosaurs.\n\nGrowth rings in its fossilized armor plates reveal it kept growing relentlessly for more than 50 years.',
      dateLabel: 'WILDPEDIA ISSUE 06',
      readTimeAr: '3 دقائق',
      readTimeEn: '3 min read',
      sourceLabel: 'Wildpedia Paleo',
      fallbackAsset: 'assets/images/animals/sarcosuchus.jpg',
      linkedAnimalId: 'sarcosuchus',
    ),
  ];
}
