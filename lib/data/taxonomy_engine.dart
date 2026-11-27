import '../models/wildlife_models.dart';
import 'wildlife_repository.dart';

class TaxonomyProfile {
  final String kingdomAr;
  final String kingdomEn;
  final String phylumAr;
  final String phylumEn;
  final String classAr;
  final String classEn;
  final String familyAr;
  final String familyEn;
  final String reproductionAr;
  final String reproductionEn;
  final String socialAr;
  final String socialEn;
  final String sensesAr;
  final String sensesEn;
  final double lengthMeters;

  const TaxonomyProfile({
    required this.kingdomAr,
    required this.kingdomEn,
    required this.phylumAr,
    required this.phylumEn,
    required this.classAr,
    required this.classEn,
    required this.familyAr,
    required this.familyEn,
    required this.reproductionAr,
    required this.reproductionEn,
    required this.socialAr,
    required this.socialEn,
    required this.sensesAr,
    required this.sensesEn,
    required this.lengthMeters,
  });
}

class TaxonomyEngine {
  TaxonomyEngine._();

  static const Map<String, double> _exactLengthsMeters = {
    'blue_whale': 28.0,
    'brachiosaurus': 25.0,
    'megalodon': 18.0,
    'mosasaurus': 15.5,
    'spinosaurus': 15.0,
    'whale_shark': 15.0,
    'titanoboa': 13.5,
    'giant_squid': 13.0,
    'tyrannosaurus': 12.6,
    'omuras_whale': 11.0,
    'quetzalcoatlus': 10.8,
    'stellers_sea_cow': 8.8,
    'triceratops': 8.5,
    'orca': 8.0,
    'green_anaconda': 7.2,
    'manta_ray': 6.2,
    'megatherium': 6.0,
    'dunkleosteus': 5.8,
    'saltwater_crocodile': 5.8,
    'gharial': 5.5,
    'great_white_shark': 5.4,
    'giraffe': 5.3,
    'king_cobra': 4.8,
    'nile_crocodile': 4.8,
    'narwhal': 4.8,
    'octopus': 4.2,
    'dimetrodon': 4.0,
    'hippopotamus': 4.0,
    'woolly_mammoth': 3.7,
    'irish_elk': 3.65,
    'elephant': 3.8,
    'white_rhino': 3.8,
    'black_mamba': 3.6,
    'wandering_albatross': 3.5,
    'leopard_seal': 3.3,
    'andean_condor': 3.2,
    'asian_elephant': 3.1,
    'walrus': 3.1,
    'bengal_tiger': 2.9,
    'komodo_dragon': 2.8,
    'smilodon': 2.5,
    'titanis': 2.4,
    'quagga': 2.4,
    'okapi': 2.3,
    'leatherback_turtle': 2.1,
    'velociraptor': 2.0,
    'coelacanth': 1.85,
    'thylacine': 1.7,
    'saola': 1.5,
    'tapanuli_orangutan': 1.4,
    'pangolin': 1.0,
    'dodo': 1.0,
    'anomalocaris': 0.95,
    'walking_shark': 0.90,
    'meganeura': 0.70,
    'kakapo': 0.62,
    'tuatara': 0.60,
    'horseshoe_crab': 0.55,
    'archaeopteryx': 0.50,
    'passenger_pigeon': 0.40,
    'emperor_petrel': 0.38,
    'olinguito': 0.36,
    'axolotl': 0.26,
    'dumbo_octopus': 0.25,
    'anglerfish': 0.22,
    'nautilus': 0.22,
    'barreleye_fish': 0.15,
    'yeti_crab': 0.15,
    'pinocchio_frog': 0.04,
    'glass_frog': 0.028,
    'salazar_viper': 0.55,
    'ostrich': 2.5,
    'polar_bear': 2.5,
    'lion': 2.3,
    'grizzly_bear': 2.3,
    'camel': 2.2,
    'golden_eagle': 2.2,
    'pink_dolphin': 2.2,
    'bald_eagle': 2.1,
    'harpy_eagle': 2.1,
    'moose': 2.1,
    'zebra': 2.3,
    'snow_leopard': 2.0,
    'reindeer': 2.0,
    'arabian_leopard': 1.8,
    'jaguar': 1.7,
    'kangaroo': 1.7,
    'gray_wolf': 1.7,
    'cassowary': 1.7,
    'arctic_wolf': 1.6,
    'river_otter': 1.6,
    'peacock': 1.8,
    'giant_panda': 1.6,
    'egyptian_vulture': 1.6,
    'snowy_owl': 1.5,
    'orangutan': 1.4,
    'cheetah': 1.4,
    'spotted_hyena': 1.4,
    'secretary_bird': 1.4,
    'flamingo': 1.4,
    'shoebill': 1.4,
    'desert_monitor': 1.3,
    'sea_turtle': 1.3,
    'alpine_ibex': 1.4,
    'capybara': 1.25,
    'sea_otter': 1.2,
    'great_hornbill': 1.2,
    'emperor_penguin': 1.15,
    'arabian_oryx': 1.15,
    'peregrine_falcon': 1.05,
    'beaver': 1.0,
    'african_tigerfish': 0.95,
    'scarlet_macaw': 0.85,
    'koi_fish': 0.78,
    'koala': 0.75,
    'sockeye_salmon': 0.72,
    'tasmanian_devil': 0.70,
    'spiny_tailed_lizard': 0.65,
    'horned_viper': 0.65,
    'howler_monkey': 0.65,
    'brown_trout': 0.62,
    'toucan': 0.60,
    'red_panda': 0.60,
    'arctic_fox': 0.58,
    'sloth': 0.56,
    'sand_cat': 0.50,
    'jellyfish': 0.50,
    'panther_chameleon': 0.46,
    'platypus': 0.46,
    'kookaburra': 0.43,
    'fennec_fox': 0.36,
    'arctic_tern': 0.35,
    'leafy_seadragon': 0.33,
    'meerkat': 0.30,
    'piranha': 0.30,
    'goliath_birdeater': 0.29,
    'atlas_moth': 0.28,
    'greek_tortoise': 0.26,
    'seahorse': 0.23,
    'woodpecker': 0.23,
    'fire_salamander': 0.20,
    'thorny_devil': 0.18,
    'blue_morpho': 0.17,
    'mantis_shrimp': 0.16,
    'camel_spider': 0.13,
    'clownfish': 0.10,
    'monarch_butterfly': 0.10,
    'scorpion': 0.10,
    'dragonfly': 0.09,
    'betta_fish': 0.07,
    'red_eyed_tree_frog': 0.065,
    'orchid_mantis': 0.065,
    'wood_frog': 0.06,
    'desert_pupfish': 0.06,
    'poison_frog': 0.045,
    'dung_beetle': 0.03,
    'arctic_bumblebee': 0.022,
    'honey_bee': 0.014,
    'weaver_ant': 0.009,
    'peacock_spider': 0.005,
    // v5.0 Expansion exact measurements (meters)
    'argentinosaurus': 36.0,
    'sarcosuchus': 11.5,
    'therizinosaurus': 9.5,
    'liopleurodon': 8.0,
    'helicoprion': 7.0,
    'beluga_whale': 4.8,
    'goblin_shark': 3.6,
    'dugong': 2.9,
    'moray_eel': 2.7,
    'electric_eel': 2.3,
    'bobbit_worm': 2.5,
    'gulper_eel': 1.4,
    'arabian_wolf': 1.1,
    'caracal': 0.98,
    'nubian_ibex': 1.15,
    'honey_badger': 0.85,
    'sacred_ibis': 0.78,
    'hagfish': 0.65,
    'mimic_octopus': 0.60,
    'pufferfish': 0.45,
    'cuttlefish': 0.38,
    'stonefish': 0.35,
    'box_jellyfish': 0.30,
    'portuguese_man_o_war': 0.30,
    'vampire_squid': 0.30,
    'sea_cucumber': 0.30,
    'archerfish': 0.25,
    'emperor_scorpion': 0.20,
    'hercules_beetle': 0.16,
    'blue_ringed_octopus': 0.15,
    'cone_snail': 0.13,
    'pistol_shrimp': 0.045,
    'sea_angel': 0.04,
    'trapdoor_spider': 0.04,
    'blue_dragon': 0.035,
    'bullet_ant': 0.028,
    'jewel_wasp': 0.022,
    'bombardier_beetle': 0.018,
    'immortal_jellyfish': 0.0045,
    'tardigrade': 0.0005,
  };

  static TaxonomyProfile profileOf(Animal a) {
    final len = _exactLengthsMeters[a.id] ?? 1.0;

    // Determine exact Phylum & Class
    String phylumAr = 'الحبليات (الفقاريات)';
    String phylumEn = 'Chordata (Vertebrates)';
    String classAr = 'الثدييات (Mammalia)';
    String classEn = 'Mammalia (Mammals)';
    String familyAr = 'فصيلة الفقاريات المتخصصة';
    String familyEn = 'Specialized Vertebrate Family';
    String reproAr = 'ولادة حية ورعاية أمومية مخلصة للصغار بالرضاعة الطبيعية';
    String reproEn = 'Live birth with devoted maternal nursing and care';

    // Marine Mammals vs Sharks vs Octopus vs Jellyfish vs Bony Fish
    if (const {
      'blue_whale',
      'orca',
      'pink_dolphin',
      'narwhal',
      'walrus',
      'leopard_seal',
      'dugong',
      'beluga_whale',
      'omuras_whale',
      'stellers_sea_cow',
    }.contains(a.id)) {
      classAr = 'الثدييات البحرية (Mammalia)';
      classEn = 'Marine Mammalia';
      familyAr = (a.id == 'blue_whale' || a.id == 'omuras_whale')
          ? 'الهراكلة (حيتان البالين)'
          : (a.id == 'dugong' || a.id == 'stellers_sea_cow'
                ? 'الخيلانيات البحرية (Sirenia)'
                : (a.id == 'walrus' || a.id == 'leopard_seal'
                      ? 'الزعنفيات (الفقميات والفظ)'
                      : 'الحيتان المسننة والدلافين'));
      familyEn = (a.id == 'blue_whale' || a.id == 'omuras_whale')
          ? 'Balaenopteridae (Rorquals)'
          : (a.id == 'dugong' || a.id == 'stellers_sea_cow'
                ? 'Dugongidae (Sirenians)'
                : (a.id == 'walrus' || a.id == 'leopard_seal'
                      ? 'Pinnipedia (Seals & Walrus)'
                      : 'Odontoceti (Toothed Whales)'));
      reproAr =
          'ثديي بحري يتنفس الهواء ويلد صغيراً مكتملاً تحت الماء ويرضعه حليباً غنياً بالدهون';
      reproEn = 'Air-breathing marine mammal birthing live calves underwater';
    } else if (a.id == 'tardigrade') {
      phylumAr = 'بطيئات الخطو المجهرية (Tardigrada)';
      phylumEn = 'Tardigrada (Water Bears)';
      classAr = 'بطيئات الخطو الحقيقية (Eutardigrada)';
      classEn = 'Eutardigrada';
      familyAr = 'دببة الماء المقاومة للظروف القصوى';
      familyEn = 'Hypsibiidae (Polyextremophiles)';
      reproAr =
          'تضع بيضاً مجهرياً داخل قشرتها المنسلخة أو تتكاثر عذرياً وتدخل في سبات جاف مقاوم للفضاء';
      reproEn =
          'Lays microscopic eggs and enters glass-like cryptobiosis to survive extreme environments';
    } else if (a.id == 'bobbit_worm') {
      phylumAr = 'الحلقيات البحرية (Annelida)';
      phylumEn = 'Annelida (Segmented Worms)';
      classAr = 'عديدات الأشواك (Polychaeta)';
      classEn = 'Polychaeta (Bristle Worms)';
      familyAr = 'اليونيسيات القاعية الكامنة';
      familyEn = 'Eunicidae';
      reproAr =
          'تكاثر مائي مبكر يطلق أمشاجاً في عمود الماء مع نمو حلقات جسدية طوال الحياة';
      reproEn =
          'Broadcast marine spawning with continuous lifelong segment growth';
    } else if (a.id == 'sea_cucumber') {
      phylumAr = 'شوكيات الجلد (Echinodermata)';
      phylumEn = 'Echinodermata (Echinoderms)';
      classAr = 'خيارات البحر (Holothuroidea)';
      classEn = 'Holothuroidea (Sea Cucumbers)';
      familyAr = 'الهولوثوريات المرجانية';
      familyEn = 'Holothuriidae';
      reproAr =
          'تكاثر بحري بالبيض المائي مع قدرة مذهلة على التجدد الكامل للأعضاء الداخلية';
      reproEn =
          'Broadcast spawning paired with extraordinary internal organ regeneration';
    } else if (const {
      'octopus',
      'mimic_octopus',
      'blue_ringed_octopus',
      'dumbo_octopus',
      'cuttlefish',
      'vampire_squid',
      'giant_squid',
      'nautilus',
    }.contains(a.id)) {
      phylumAr = 'الرخويات (Mollusca)';
      phylumEn = 'Mollusca (Mollusks)';
      classAr = 'رأسيات الأرجل (Cephalopoda)';
      classEn = 'Cephalopoda (Cephalopods)';
      familyAr = 'الأخطبوطيات والحبّارات الذكية';
      familyEn = 'Cephalopoda (Octopuses, Squid & Cuttlefish)';
      reproAr =
          'تضع الأنثى عناقيد بيض لؤلؤية وتحرسها بإخلاص وتهويها بالماء النقي حتى تفقس';
      reproEn =
          'Lays pearl-like egg clusters in sheltered dens, aerating and guarding them tirelessly';
    } else if (const {
      'cone_snail',
      'blue_dragon',
      'sea_angel',
    }.contains(a.id)) {
      phylumAr = 'الرخويات (Mollusca)';
      phylumEn = 'Mollusca (Mollusks)';
      classAr = 'بطنيات الأرجل البحرية (Gastropoda)';
      classEn = 'Gastropoda (Marine Snails & Slugs)';
      familyAr = 'الحلزونات السامة والبزاقات المحيطية';
      familyEn = 'Conidae / Glaucidae / Clionidae';
      reproAr =
          'تضع شرائط بيض بحرية تفقس إلى يرقات عالقة تسبح مع تيارات المحيط';
      reproEn =
          'Deposits marine egg ribbons hatching into free-swimming veliger larvae';
    } else if (const {
      'jellyfish',
      'box_jellyfish',
      'portuguese_man_o_war',
      'immortal_jellyfish',
    }.contains(a.id)) {
      phylumAr = 'اللاسعات (Cnidaria)';
      phylumEn = 'Cnidaria (Cnidarians)';
      classAr = a.id == 'box_jellyfish'
          ? 'القناديل المكعبة (Cubozoa)'
          : (a.id == 'immortal_jellyfish' || a.id == 'portuguese_man_o_war'
                ? 'الهيدريات المحيطية (Hydrozoa)'
                : 'الفنجانيات الهلامية (Scyphozoa)');
      classEn = a.id == 'box_jellyfish'
          ? 'Cubozoa (Box Jellyfish)'
          : (a.id == 'immortal_jellyfish' || a.id == 'portuguese_man_o_war'
                ? 'Hydrozoa (Hydrozoans)'
                : 'Scyphozoa (True Jellyfish)');
      familyAr = 'اللاسعات المحيطية المتقدمة';
      familyEn = 'Pelagic Cnidaria';
      reproAr =
          'دورة حياة مزدوجة تجمع بين الطور الجالس (البوليب) والطور المظلي السابح الحر';
      reproEn =
          'Alternating life cycle shifting between seafloor polyps and swimming medusae';
    } else if (const {
      'great_white_shark',
      'whale_shark',
      'manta_ray',
      'goblin_shark',
      'walking_shark',
      'megalodon',
      'helicoprion',
    }.contains(a.id)) {
      classAr = 'الأسماك الغضروفية (Chondrichthyes)';
      classEn = 'Chondrichthyes (Cartilaginous Fish)';
      familyAr = a.id == 'manta_ray'
          ? 'الشفنينيات المحيطية'
          : 'القروش العملاقة';
      familyEn = a.id == 'manta_ray'
          ? 'Mobulidae (Manta Rays)'
          : 'Lamniformes / Orectolobiformes';
      reproAr =
          'بيوض ولود؛ يفقس الصغار داخل رحم الأم ويولدون مستقلين قادرين على السباحة فوراً';
      reproEn =
          'Ovoviviparous—pups hatch internally and emerge fully independent';
    } else if (a.category == AnimalCategory.marine) {
      classAr = 'الأسماك العظمية شعاعية الزعانف (Actinopterygii)';
      classEn = 'Actinopterygii (Ray-finned Fish)';
      familyAr = 'الأسماك العظمية المرجانية والنهرية';
      familyEn = 'Teleostei (Bony Fishes)';
      reproAr =
          'تكاثر بالبيض المائي مع طقوس حراسة أعشاش أو هجرة نهرية موسمية مذهلة';
      reproEn =
          'Oviparous spawning with specialized nest-guarding or upstream migration';
    } else if (a.category == AnimalCategory.bird) {
      classAr = 'الطيور (Aves)';
      classEn = 'Aves (Birds)';
      familyAr = a.scientific.startsWith('Falco')
          ? 'الصقريات (Falconidae)'
          : (a.stats.power >= 75
                ? 'الجوارح والنسور (Accipitriformes)'
                : 'الطيور المتخصصة');
      familyEn = a.scientific.startsWith('Falco')
          ? 'Falconidae (Falcons)'
          : (a.stats.power >= 75
                ? 'Raptors & Soaring Birds'
                : 'Specialized Avian Family');
      reproAr =
          'وضع بيض ذي قشرة كلسية صلبة مع حضانة حرارية ورعاية مشتركة للفراخ في الأعشاش';
      reproEn = 'Hard-shelled eggs incubated with dedicated parental feeding';
    } else if (a.category == AnimalCategory.reptile) {
      final isAmphibian = const {
        'poison_frog',
        'wood_frog',
        'fire_salamander',
        'red_eyed_tree_frog',
      }.contains(a.id);
      if (isAmphibian) {
        classAr = 'البرمائيات (Amphibia)';
        classEn = 'Amphibia (Amphibians)';
        familyAr = a.id == 'fire_salamander'
            ? 'السلمندريات (Salamandridae)'
            : 'الضفادع الشجرية والسامة (Anura)';
        familyEn = a.id == 'fire_salamander'
            ? 'Salamandridae'
            : 'Anura (Frogs)';
        reproAr =
            'تحوّل كامل يبدأ من البيض الهلامي إلى الشرغوف المائي بالخياشيم ثم البالغ بالرئتين';
        reproEn =
            'Metamorphosis from aquatic gill-breathing tadpoles to lunged adults';
      } else {
        classAr = 'الزواحف الحرشفية والمدرعة (Reptilia)';
        classEn = 'Reptilia (Reptiles)';
        familyAr = a.id.contains('crocodile')
            ? 'التمساحيات (Crocodylidae)'
            : (a.id.contains('turtle') || a.id.contains('tortoise')
                  ? 'السلحفيات (Testudines)'
                  : 'الحرشفيات (الأفاعي والسحالي)');
        familyEn = a.id.contains('crocodile')
            ? 'Crocodylidae'
            : (a.id.contains('turtle') || a.id.contains('tortoise')
                  ? 'Testudines (Turtles & Tortoises)'
                  : 'Squamata (Lizards & Snakes)');
        reproAr =
            'بيض أمنيوسي جلدي أو كلسي يُدفن بعناية في الرمال الدافئة أو الأعشاش النباتية';
        reproEn =
            'Leathery amniotic eggs warmed by solar sand or decaying leaf mounds';
      }
    } else if (a.category == AnimalCategory.insect) {
      phylumAr = 'مفصليات الأرجل (Arthropoda)';
      phylumEn = 'Arthropoda (Arthropods)';
      final isArachnid = const {
        'scorpion',
        'emperor_scorpion',
        'goliath_birdeater',
        'camel_spider',
        'peacock_spider',
        'trapdoor_spider',
      }.contains(a.id);
      if (isArachnid) {
        classAr = 'العنكبيات (Arachnida)';
        classEn = 'Arachnida (Arachnids)';
        familyAr = 'المفصليات ثمانية الأرجل (العقارب والعناكب)';
        familyEn = 'Scorpiones / Araneae / Solifugae';
        reproAr =
            'رعاية أمومية دقيقة حيث تحمل العقارب والعناكب صغارها فوق ظهرها حتى أول انسلاخ';
        reproEn =
            'Specialized brood care—mothers often carry hatchlings safely on their backs';
      } else if (a.id == 'mantis_shrimp' || a.id == 'pistol_shrimp' || a.id == 'yeti_crab') {
        classAr = 'القشريات العليا (Malacostraca)';
        classEn = 'Malacostraca (Crustaceans)';
        familyAr = 'القشريات المرجانية والأعماقية المتخصصة';
        familyEn = 'Stomatopoda / Alpheidae / Kiwaidae';
        reproAr =
            'تكاثر بحري في أزواج متعاونة تحرس عناقيد البيض داخل جحور المرجان أو الفتحات الحرارية';
        reproEn =
            'Monogamous marine pairs tending oxygenated egg clusters inside burrows';
      } else {
        classAr = 'الحشرات سداسية الأرجل (Insecta)';
        classEn = 'Insecta (Insects)';
        familyAr = 'رتب الحشرات المجنحة والاجتماعية';
        familyEn = 'Pterygota (Winged & Social Insects)';
        reproAr =
            'تحوّل بيولوجي مذهل (بيضة ← يرقة ← عذراء/شرنقة ← حشرة بالغة مكتملة)';
        reproEn =
            'Metamorphic life cycle transforming larvae into specialized winged adults';
      }
    } else {
      // Terrestrial Mammals细분
      if (a.id == 'platypus') {
        familyAr = 'أحاديات المسلك البيوضة (Ornithorhynchidae)';
        familyEn = 'Monotremata (Egg-laying Mammals)';
        reproAr =
            'ثديي فريد يضع البيض كالزواحف ثم يُرضع صغاره الحليب بعد الفقس!';
        reproEn =
            'Monotreme—lays leathery eggs in riverbank burrows then nurses hatchlings!';
      } else if (const {
        'kangaroo',
        'koala',
        'tasmanian_devil',
      }.contains(a.id)) {
        familyAr = 'الثدييات الجرابية الأسترالية (Marsupialia)';
        familyEn = 'Marsupialia (Pouched Mammals)';
        reproAr =
            'يولد الصغير بحجم حبة الفول ويزحف إلى جراب الأم الدافئ ليكتمل نموه لشهور';
        reproEn =
            'Tiny joey climbs into the mother\'s protective pouch to complete development';
      } else if (a.scientific.startsWith('Panthera') ||
          a.id == 'cheetah' ||
          a.id == 'sand_cat') {
        familyAr = 'السنوريات / القطط البرية (Felidae)';
        familyEn = 'Felidae (Wild Cats)';
      } else if (a.scientific.startsWith('Canis') ||
          a.scientific.startsWith('Vulpes')) {
        familyAr = 'الكلبيات (Canidae)';
        familyEn = 'Canidae (Wolves & Foxes)';
      } else if (a.scientific.startsWith('Ursus') || a.id == 'giant_panda') {
        familyAr = 'الدببة (Ursidae)';
        familyEn = 'Ursidae (Bears)';
      } else if (a.id.contains('elephant')) {
        familyAr = 'الفيليات الخرطومية (Elephantidae)';
        familyEn = 'Elephantidae (Elephants)';
      }
    }

    final role = WildlifeRepository.trophicRoleOf(a);
    final socialAr = a.stats.intelligence >= 88
        ? 'روابط اجتماعية ومعرفية عالية مع تواصل صوتي وبصري دقيق وتعلم سلوكي بين الأجيال'
        : (role == TrophicRole.apex
              ? 'يسيطر على منطقة نفوذ جغرافية واسعة بعلامات إقليمية واضحة لتجنب الصراعات غير الضرورية'
              : 'يتكيف بمرونة عالية مع دورات الفصول وتوفر الغذاء لحماية الصغار من الأخطار');
    final socialEn = a.stats.intelligence >= 88
        ? 'High cognitive complexity with multi-generational learning and rich vocal/visual signaling'
        : (role == TrophicRole.apex
              ? 'Commands a broad home range using scent, acoustic, or visual territory markers'
              : 'Synchronizes foraging and shelter routines tightly with seasonal habitat rhythms');

    final sp = WildlifeRepository.effectiveSuperpower(a);
    final sensesAr = switch (sp) {
      SuperpowerKind.electroSense =>
        'مزود بمستقبلات حسية فائقة الدقة ترصد الذبذبات الكهربائية أو الموجات الصوتية المرتدة في محيطه',
      SuperpowerKind.bioGlow =>
        'يتفاعل مع الطيف الضوئي والأشعة فوق البنفسجية بتكيفات بصرية أو ضوئية استثنائية',
      SuperpowerKind.camouflage =>
        'يعتمد على تكامل مذهل بين البصر الحاد وبنية الجلد أو الفراء للاندماج التام مع الخلفية',
      SuperpowerKind.venomShield =>
        'يجمع بين استشعار كيميائي دقيق ومنظومة دفاع أو افتراس حيوية عالية الفعالية',
      SuperpowerKind.cosmicNav =>
        'يمتلك بوصلة حيوية تستشعر المجال المغناطيسي للأرض وزوايا الشمس والنجوم عبر القارات',
      SuperpowerKind.extremeTitan =>
        'منظومة عصبية عضلية فائقة الاستجابة تمنحه تسارعاً أو قوة ميكانيكية قياسية',
      null =>
        'حواس شمّ وبصر وسمع متناغمة بدقة مع متطلبات بيئته الطبيعية ليلاً ونهاراً',
    };
    final sensesEn = switch (sp) {
      SuperpowerKind.electroSense =>
        'Ultra-sensitive bio-receptors detecting electric fields, pressure waves, or sonar echoes',
      SuperpowerKind.bioGlow =>
        'Specialized UV/light interaction for signaling, night vision, or deep-water luminescence',
      SuperpowerKind.camouflage =>
        'Seamless neuro-visual integration matching ambient colors, patterns, and textures',
      SuperpowerKind.venomShield =>
        'Keen chemoreception paired with potent biochemical defense or osteoderm armor',
      SuperpowerKind.cosmicNav =>
        'Internal geomagnetic and celestial compass guiding pinpoint long-range navigation',
      SuperpowerKind.extremeTitan =>
        'Explosive neuromuscular recruitment delivering record speed or crushing force',
      null =>
        'Finely tuned sight, hearing, and olfaction calibrated to its native biome',
    };

    return TaxonomyProfile(
      kingdomAr: 'المملكة الحيوانية (Animalia)',
      kingdomEn: 'Animalia (Animal Kingdom)',
      phylumAr: phylumAr,
      phylumEn: phylumEn,
      classAr: classAr,
      classEn: classEn,
      familyAr: familyAr,
      familyEn: familyEn,
      reproductionAr: reproAr,
      reproductionEn: reproEn,
      socialAr: socialAr,
      socialEn: socialEn,
      sensesAr: sensesAr,
      sensesEn: sensesEn,
      lengthMeters: len,
    );
  }
}
