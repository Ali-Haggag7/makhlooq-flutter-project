import 'package:flutter/material.dart';

enum AppLang { ar, en }

extension AppLangX on AppLang {
  bool get isAr => this == AppLang.ar;
  Locale get locale =>
      this == AppLang.ar ? const Locale('ar') : const Locale('en');
  String tr(String ar, String en) => this == AppLang.ar ? ar : en;
}

enum AnimalCategory { mammal, bird, marine, reptile, insect }

extension AnimalCategoryX on AnimalCategory {
  String label(AppLang lang) => switch (this) {
        AnimalCategory.mammal => lang.tr('الثدييات', 'Mammals'),
        AnimalCategory.bird => lang.tr('الطيور والجوارح', 'Birds & Flyers'),
        AnimalCategory.marine =>
          lang.tr('الأحياء البحرية والنهرية', 'Marine & Aquatic'),
        AnimalCategory.reptile =>
          lang.tr('الزواحف والبرمائيات والديناصورات', 'Reptiles & Archosaurs'),
        AnimalCategory.insect =>
          lang.tr('الحشرات والمفصليات', 'Arthropods & Insects'),
      };

  String shortLabel(AppLang lang) => switch (this) {
        AnimalCategory.mammal => lang.tr('ثدييات', 'Mammals'),
        AnimalCategory.bird => lang.tr('طيور', 'Avian'),
        AnimalCategory.marine => lang.tr('بحري/مائي', 'Aquatic'),
        AnimalCategory.reptile => lang.tr('زواحف', 'Reptiles'),
        AnimalCategory.insect => lang.tr('مفصليات', 'Arthropods'),
      };

  String subtitle(AppLang lang) => switch (this) {
        AnimalCategory.mammal => lang.tr(
            'مفترسات عملاقة وكائنات ثديية من الغابات للصحاري والعصر الجليدي',
            'Apex predators, gentle giants & warm-blooded lineages'),
        AnimalCategory.bird => lang.tr(
            'سادة الفضاء الجوي من الصقور الخاطفة إلى الطيور المنقرضة',
            'Masters of the sky from supersonic falcons to flightless icons'),
        AnimalCategory.marine => lang.tr(
            'عمالقة المحيطات والخنادق السحيقة والبحار الجيولوجية القديمة',
            'Oceanic titans, abyssal dwellers & prehistoric sea monsters'),
        AnimalCategory.reptile => lang.tr(
            'الديناصورات والتماسيح والأفاعي والضفادع عبر ملايين السنين',
            'Dinosaurs, armored crocodilians, desert vipers & amphibians'),
        AnimalCategory.insect => lang.tr(
            'مهندسو الطبيعة ومفصليات العصور السحيقة بقوى تفوق حجمها',
            'Nature\'s micro-engineers, arachnids & ancient arthropods'),
      };

  String get emoji => switch (this) {
        AnimalCategory.mammal => '🦁',
        AnimalCategory.bird => '🦅',
        AnimalCategory.marine => '🐋',
        AnimalCategory.reptile => '🐊',
        AnimalCategory.insect => '🦋',
      };

  IconData get icon => switch (this) {
        AnimalCategory.mammal => Icons.pets_rounded,
        AnimalCategory.bird => Icons.air_rounded,
        AnimalCategory.marine => Icons.waves_rounded,
        AnimalCategory.reptile => Icons.shield_outlined,
        AnimalCategory.insect => Icons.bug_report_rounded,
      };

  List<Color> get gradient => switch (this) {
        AnimalCategory.mammal => const [Color(0xFF8C5319), Color(0xFFC89D54)],
        AnimalCategory.bird => const [Color(0xFF1F4E5F), Color(0xFF569DAA)],
        AnimalCategory.marine => const [Color(0xFF142F43), Color(0xFF3A7CA5)],
        AnimalCategory.reptile => const [Color(0xFF284B3C), Color(0xFF5E8C73)],
        AnimalCategory.insect => const [Color(0xFF5A3B5D), Color(0xFFA27B9B)],
      };
}

enum ConservationStatus { lc, nt, vu, en, cr, ex }

extension ConservationStatusX on ConservationStatus {
  String get code => switch (this) {
        ConservationStatus.lc => 'LC',
        ConservationStatus.nt => 'NT',
        ConservationStatus.vu => 'VU',
        ConservationStatus.en => 'EN',
        ConservationStatus.cr => 'CR',
        ConservationStatus.ex => 'EX',
      };

  String label(AppLang lang) => switch (this) {
        ConservationStatus.lc => lang.tr('آمن (غير مهدد)', 'Least Concern'),
        ConservationStatus.nt => lang.tr('قريب من التهديد', 'Near Threatened'),
        ConservationStatus.vu => lang.tr('معرض للانقراض', 'Vulnerable'),
        ConservationStatus.en => lang.tr('مهدد بالانقراض', 'Endangered'),
        ConservationStatus.cr =>
          lang.tr('مهدد بالانقراض بشدة', 'Critically Endangered'),
        ConservationStatus.ex => lang.tr('منقرض تماماً', 'Extinct'),
      };

  String threatExplanation(AppLang lang) => switch (this) {
        ConservationStatus.lc => lang.tr(
            'أعداده مستقرة حالياً في الطبيعة، لكن استمرار حماية بيئته الفطرية ضروري لمنع أي تدهور مستقبلي.',
            'Populations remain stable today, yet ongoing habitat stewardship prevents future decline.'),
        ConservationStatus.nt => lang.tr(
            'يقترب تدريجياً من دائرة الخطر نتيجة تقلص الموائل الطبيعية والضغط المناخي المتسارع.',
            'Approaching threatened thresholds due to habitat fragmentation and climate shifts.'),
        ConservationStatus.vu => lang.tr(
            'يواجه خطراً مرتفعاً للانقراض في البرية بسبب فقدان الموطن أو الصيد غير المستدام.',
            'Faces high risk of extinction in the wild due to habitat loss and exploitation.'),
        ConservationStatus.en => lang.tr(
            'أعداده المتبقية قليلة ومهددة بشدة، ويخضع لبرامج إكثار ومحميات دولية صارمة.',
            'Wild populations are dangerously low and rely on active sanctuary protection.'),
        ConservationStatus.cr => lang.tr(
            'على حافة الانقراض الفعلي في البرية! كل فرد متبقٍّ يمثل خط الدفاع الأخير لبقاء النوع.',
            'On the absolute brink of extinction—every surviving individual is priceless.'),
        ConservationStatus.ex => lang.tr(
            'طُويت صفحته من كتاب الحياة الحية على الأرض، وبقيت حفرياته وسجله العلمي شاهداً وعبرة.',
            'No living individuals remain on Earth—preserved only through fossils, specimens, and DNA.'),
      };

  Color get color => switch (this) {
        ConservationStatus.lc => const Color(0xFF4F8A6F),
        ConservationStatus.nt => const Color(0xFF7FA650),
        ConservationStatus.vu => const Color(0xFFC89D54),
        ConservationStatus.en => const Color(0xFFD96B43),
        ConservationStatus.cr => const Color(0xFFC0392B),
        ConservationStatus.ex => const Color(0xFF8E4A62),
      };
}

enum GeologicalEra { paleozoic, mesozoic, cenozoic, recentExtinct }

extension GeologicalEraX on GeologicalEra {
  String title(AppLang lang) => switch (this) {
        GeologicalEra.paleozoic =>
          lang.tr('حقبة الحياة القديمة (الباليوزوي)', 'Paleozoic Dawn'),
        GeologicalEra.mesozoic =>
          lang.tr('عصر الديناصورات (الميسوزوي)', 'Mesozoic Dinosaur Era'),
        GeologicalEra.cenozoic =>
          lang.tr('عمالقة ما بعد الديناصورات والعصر الجليدي', 'Cenozoic & Ice Age'),
        GeologicalEra.recentExtinct =>
          lang.tr('المنقرضون في العصر البشري الحديث', 'Modern Human-Era Losses'),
      };

  String spanLabel(AppLang lang) => switch (this) {
        GeologicalEra.paleozoic =>
          lang.tr('540 – 252 مليون سنة مضت', '540 – 252 MYA'),
        GeologicalEra.mesozoic =>
          lang.tr('252 – 66 مليون سنة مضت', '252 – 66 MYA'),
        GeologicalEra.cenozoic =>
          lang.tr('66 مليون – 10,000 سنة مضت', '66 MYA – 10,000 YA'),
        GeologicalEra.recentExtinct =>
          lang.tr('آخر 500 عام (1500 – 1950 م)', 'Last 500 Years'),
      };

  String atmosphereInfo(AppLang lang) => switch (this) {
        GeologicalEra.paleozoic => lang.tr(
            'أكسجين وصل إلى 35% أنجب مفصليات عملاقة وأول الأسماك الفكية المدرعة',
            'Up to 35% oxygen fueled hawk-sized insects and armored jawed fishes'),
        GeologicalEra.mesozoic => lang.tr(
            'قارات دافئة متصدعة حكمتها الديناصورات العملاقة والزواحف البحرية والطائرة',
            'Rifting warm continents ruled by giant dinosaurs, pterosaurs & mosasaurs'),
        GeologicalEra.cenozoic => lang.tr(
            'صعود الثدييات والطيور العملاقة وأسماك القرش العظمى بعد انقراض الكويكب',
            'Rise of megafauna mammals, terror birds & Megalodon after the asteroid'),
        GeologicalEra.recentExtinct => lang.tr(
            'كائنات عاشت معنا في التاريخ المكتوب لكنها اختفت بسبب الصيد وتدمير الجزر',
            'Species witnessed by modern humanity—lost to overhunting & invasive threats'),
      };

  Color get stratumColor => switch (this) {
        GeologicalEra.paleozoic => const Color(0xFF3E5C76),
        GeologicalEra.mesozoic => const Color(0xFF9A5B25),
        GeologicalEra.cenozoic => const Color(0xFF4A7C89),
        GeologicalEra.recentExtinct => const Color(0xFF8E4A62),
      };
}

enum DiscoveryCategory { modern21st, livingFossil, abyssalCryptid }

extension DiscoveryCategoryX on DiscoveryCategory {
  String label(AppLang lang) => switch (this) {
        DiscoveryCategory.modern21st =>
          lang.tr('اكتشاف علمي حديث', 'Recent Scientific Discovery'),
        DiscoveryCategory.livingFossil =>
          lang.tr('حفرية حية معاصرة للديناصورات', 'Ancient Living Fossil'),
        DiscoveryCategory.abyssalCryptid =>
          lang.tr('كائن الخنادق السحيقة المظلمة', 'Abyssal Deep-Sea Marvel'),
      };

  Color get color => switch (this) {
        DiscoveryCategory.modern21st => const Color(0xFFC89D54),
        DiscoveryCategory.livingFossil => const Color(0xFF4F8A6F),
        DiscoveryCategory.abyssalCryptid => const Color(0xFF4A7C9D),
      };
}

enum SuperpowerKind {
  electroSense,
  bioGlow,
  camouflage,
  venomShield,
  cosmicNav,
  extremeTitan,
}

extension SuperpowerKindX on SuperpowerKind {
  String title(AppLang lang) => switch (this) {
        SuperpowerKind.electroSense =>
          lang.tr('الحاسة السادسة والرادار الحيوي', 'Sixth Sense & Bio-Sonar'),
        SuperpowerKind.bioGlow =>
          lang.tr('التوهج الحيوي والأشعة UV', 'Bioluminescence & UV'),
        SuperpowerKind.camouflage =>
          lang.tr('التنكر الخارق والتمويه النشط', 'Master Camouflage'),
        SuperpowerKind.venomShield =>
          lang.tr('الترسانة الكيميائية والدروع', 'Biochemical & Armor'),
        SuperpowerKind.cosmicNav =>
          lang.tr('الملاحة الفلكية والمغناطيسية', 'Geomagnetic Navigation'),
        SuperpowerKind.extremeTitan =>
          lang.tr('القوة الميكانيكية والسرعة الخارقة', 'Extreme Force & Speed'),
      };

  String subtitle(AppLang lang) => switch (this) {
        SuperpowerKind.electroSense => lang.tr(
            'رصد المجالات الكهربائية لنبضات القلب أو الرؤية بالصدى في الظلام المطلق',
            'Detecting heartbeat electric fields or mapping worlds through sonar'),
        SuperpowerKind.bioGlow => lang.tr(
            'توليد ضوء حيوي بارد في الأعماق المظلمة أو التفاعل مع طيف UV',
            'Generating cold light in deep trenches or seeing ultraviolet trails'),
        SuperpowerKind.camouflage => lang.tr(
            'محاكاة الأزهار والطحالب والثلوج وتغيير البلورات الجلدية لحظياً',
            'Shape-shifting to mimic orchids, kelp, bark, or polar snow'),
        SuperpowerKind.venomShield => lang.tr(
            'سموم عصبية دقيقة، مناعة ضد اللدغات، ودروع عظمية وحرشفية',
            'Neurotoxins, venom immunity, and osteoderm or keratinous scales'),
        SuperpowerKind.cosmicNav => lang.tr(
            'بوصلات مغناطيسية داخلية وملاحة بالنجوم عبر القارات والمحيطات',
            'Internal magnetic compasses and star-guided transoceanic routes'),
        SuperpowerKind.extremeTitan => lang.tr(
            'أقوى العضّات واللكمات وأعلى سرعات الانقضاض في تاريخ الحياة',
            'Record-shattering bite forces, cavitation strikes & stoops'),
      };

  String get emoji => switch (this) {
        SuperpowerKind.electroSense => '📡',
        SuperpowerKind.bioGlow => '✨',
        SuperpowerKind.camouflage => '🎭',
        SuperpowerKind.venomShield => '🛡️',
        SuperpowerKind.cosmicNav => '🧭',
        SuperpowerKind.extremeTitan => '⚡',
      };

  List<Color> get colors => switch (this) {
        SuperpowerKind.electroSense => const [
            Color(0xFF1D4E68),
            Color(0xFF569DAA)
          ],
        SuperpowerKind.bioGlow => const [Color(0xFF4A306D), Color(0xFFA167A5)],
        SuperpowerKind.camouflage => const [
            Color(0xFF284B3C),
            Color(0xFF6B9E83)
          ],
        SuperpowerKind.venomShield => const [
            Color(0xFF8C3B2B),
            Color(0xFFD96B43)
          ],
        SuperpowerKind.cosmicNav => const [
            Color(0xFF33415C),
            Color(0xFF7D8597)
          ],
        SuperpowerKind.extremeTitan => const [
            Color(0xFF8F621B),
            Color(0xFFC89D54)
          ],
      };
}

class Habitat {
  final String id;
  final String emoji;
  final String nameAr;
  final String nameEn;
  final String regionAr;
  final String regionEn;
  final String climateAr;
  final String climateEn;
  final String descriptionAr;
  final String descriptionEn;
  final List<Color> colors;
  final double mapX;
  final double mapY;
  final String areaStatAr;
  final String areaStatEn;
  final String tempRange;
  final String coordinates;

  const Habitat({
    required this.id,
    required this.emoji,
    required this.nameAr,
    required this.nameEn,
    required this.regionAr,
    required this.regionEn,
    required this.climateAr,
    required this.climateEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.colors,
    this.mapX = 0.5,
    this.mapY = 0.5,
    this.areaStatAr = '',
    this.areaStatEn = '',
    this.tempRange = '',
    this.coordinates = '',
  });

  String get imageAsset => 'assets/images/habitats/$id.jpg';
  String name(AppLang lang) => lang.tr(nameAr, nameEn);
  String region(AppLang lang) => lang.tr(regionAr, regionEn);
  String climate(AppLang lang) => lang.tr(climateAr, climateEn);
  String description(AppLang lang) => lang.tr(descriptionAr, descriptionEn);
  String areaStat(AppLang lang) => lang.tr(areaStatAr, areaStatEn);
}

class AnimalStats {
  final int speed; // 0-100
  final int power; // 0-100
  final int stealth; // 0-100
  final int intelligence; // 0-100
  final double topSpeedKmh;
  final double maxWeightKg;
  final int avgLifespanYears;

  const AnimalStats({
    required this.speed,
    required this.power,
    required this.stealth,
    required this.intelligence,
    required this.topSpeedKmh,
    required this.maxWeightKg,
    required this.avgLifespanYears,
  });

  int get overallScore =>
      ((speed + power + stealth + intelligence) / 4).round();
}

class Animal {
  final String id;
  final String emoji;
  final String nameAr;
  final String nameEn;
  final String scientific;
  final AnimalCategory category;
  final String habitatId;
  final ConservationStatus conservation;
  final String dietAr;
  final String dietEn;
  final String lifespanAr;
  final String lifespanEn;
  final String sizeAr;
  final String sizeEn;
  final String weightAr;
  final String weightEn;
  final String speedAr;
  final String speedEn;
  final String activityAr;
  final String activityEn;
  final String descriptionAr;
  final String descriptionEn;
  final String factAr;
  final String factEn;
  final AnimalStats stats;
  final String? recordBadgeAr;
  final String? recordBadgeEn;
  final bool isSpotlight;
  final SuperpowerKind? superpower;

  // v4.0 Paleontology, Modern Discovery & Extinction Analysis Extensions
  final GeologicalEra? era;
  final String? periodAr;
  final String? periodEn;
  final String? closestRelativeId;
  final String? relationNoteAr;
  final String? relationNoteEn;
  final String? extinctionCauseAr;
  final String? extinctionCauseEn;
  final DiscoveryCategory? discoveryBadge;
  final int? discoveryYear;

  const Animal({
    required this.id,
    required this.emoji,
    required this.nameAr,
    required this.nameEn,
    required this.scientific,
    required this.category,
    required this.habitatId,
    required this.conservation,
    required this.dietAr,
    required this.dietEn,
    required this.lifespanAr,
    required this.lifespanEn,
    required this.sizeAr,
    required this.sizeEn,
    required this.weightAr,
    required this.weightEn,
    required this.speedAr,
    required this.speedEn,
    required this.activityAr,
    required this.activityEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.factAr,
    required this.factEn,
    required this.stats,
    this.recordBadgeAr,
    this.recordBadgeEn,
    this.isSpotlight = false,
    this.superpower,
    this.era,
    this.periodAr,
    this.periodEn,
    this.closestRelativeId,
    this.relationNoteAr,
    this.relationNoteEn,
    this.extinctionCauseAr,
    this.extinctionCauseEn,
    this.discoveryBadge,
    this.discoveryYear,
  });

  bool get isExtinct => era != null || conservation == ConservationStatus.ex;

  String get imageAsset => 'assets/images/animals/$id.jpg';
  String name(AppLang lang) => lang.tr(nameAr, nameEn);
  String secondaryName(AppLang lang) => lang.tr(nameEn, nameAr);
  String diet(AppLang lang) => lang.tr(dietAr, dietEn);
  String lifespan(AppLang lang) => lang.tr(lifespanAr, lifespanEn);
  String size(AppLang lang) => lang.tr(sizeAr, sizeEn);
  String weight(AppLang lang) => lang.tr(weightAr, weightEn);
  String speed(AppLang lang) => lang.tr(speedAr, speedEn);
  String activity(AppLang lang) => lang.tr(activityAr, activityEn);
  String description(AppLang lang) => lang.tr(descriptionAr, descriptionEn);
  String fact(AppLang lang) => lang.tr(factAr, factEn);
  String? period(AppLang lang) =>
      periodAr == null ? null : lang.tr(periodAr!, periodEn ?? periodAr!);
  String? relationNote(AppLang lang) => relationNoteAr == null
      ? null
      : lang.tr(relationNoteAr!, relationNoteEn ?? relationNoteAr!);
  String? extinctionCause(AppLang lang) => extinctionCauseAr == null
      ? null
      : lang.tr(extinctionCauseAr!, extinctionCauseEn ?? extinctionCauseAr!);
  String? recordBadge(AppLang lang) => recordBadgeAr == null
      ? null
      : lang.tr(recordBadgeAr!, recordBadgeEn ?? recordBadgeAr!);
}
