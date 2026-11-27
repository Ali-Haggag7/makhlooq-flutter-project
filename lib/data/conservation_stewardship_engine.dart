import '../models/wildlife_models.dart';

class StewardshipGuide {
  final String rootCauseTitleAr;
  final String rootCauseTitleEn;
  final String rootCauseBodyAr;
  final String rootCauseBodyEn;
  final String globalEffortsAr;
  final String globalEffortsEn;
  final List<String> userActionsAr;
  final List<String> userActionsEn;

  const StewardshipGuide({
    required this.rootCauseTitleAr,
    required this.rootCauseTitleEn,
    required this.rootCauseBodyAr,
    required this.rootCauseBodyEn,
    required this.globalEffortsAr,
    required this.globalEffortsEn,
    required this.userActionsAr,
    required this.userActionsEn,
  });
}

class ConservationStewardshipEngine {
  ConservationStewardshipEngine._();

  static StewardshipGuide guideFor(Animal a) {
    // 1. Extinct creatures: exact cause of extinction + lesson + protecting living kin
    if (a.isExtinct) {
      final causeAr =
          a.extinctionCauseAr ??
          switch (a.era) {
            GeologicalEra.paleozoic =>
              'انقراض العصر البرمي الترياسي الأعظم الناتج عن ثورات بركانية هائلة غيّرت كيمياء المحيطات ونسبة الأكسجين في الغلاف الجوي.',
            GeologicalEra.mesozoic =>
              'اصطدام كويكب تشيكشولوب بعرض 10 كم قبل 66 مليون سنة وما تبعه من شتاء تصادمي حجب الشمس وأوقف السلاسل الغذائية الضخمة.',
            GeologicalEra.cenozoic =>
              'التقلبات المناخية الحادة بنهاية العصر الجليدي وانحسار السهول الباردة أو برودة المحيطات مع بداية ضغط الصيد البشري المبكر.',
            GeologicalEra.recentExtinct || null =>
              'الصيد الجائر المباشر وتدمير البيئات الجزرية المعزولة وإدخال مفترسات غازية خلال القرون الخمسة الأخيرة.',
          };
      final causeEn =
          a.extinctionCauseEn ??
          switch (a.era) {
            GeologicalEra.paleozoic =>
              'Triggered by catastrophic Permian volcanic shifts altering global ocean chemistry and oxygen levels.',
            GeologicalEra.mesozoic =>
              'Ended by the 10-km Chicxulub asteroid impact 66 MYA and the ensuing impact winter.',
            GeologicalEra.cenozoic =>
              'Driven by rapid post-Ice Age warming, prey shifts, and early human hunting pressure.',
            GeologicalEra.recentExtinct || null =>
              'Caused directly by unregulated human overhunting, habitat clearing, and introduced predators.',
          };

      final lessonAr = a.era == GeologicalEra.recentExtinct
          ? 'تثبت قصة هذا الكائن أن نوعاً فريداً من بديع خلق الله يمكن أن يختفي خلال عقود قليلة فقط إذا غابت الحماية القانونية والوعي البيئي.'
          : 'تُظهر حفريات هذا العملاق أن التخصص المفرط والضخامة يصبحان نقطة ضعف قاتلة عندما يتغير المناخ ومصادر الغذاء بسرعة تفوق قدرة التكيف.';
      final lessonEn = a.era == GeologicalEra.recentExtinct
          ? 'Proves that a unique creation can vanish within decades without strict sanctuary laws and human stewardship.'
          : 'Demonstrates how apex specialization becomes fragile when global climate and food webs shift abruptly.';

      return StewardshipGuide(
        rootCauseTitleAr: 'لماذا انقرض هذا الكائن؟ (التحليل العلمي)',
        rootCauseTitleEn: 'Why Did It Go Extinct? (Root Cause)',
        rootCauseBodyAr: causeAr,
        rootCauseBodyEn: causeEn,
        globalEffortsAr: lessonAr,
        globalEffortsEn: lessonEn,
        userActionsAr: const [
          'استكشف نظيره الحي اليوم تصنيفياً وتعرّف على وضعه البيئي الحالي.',
          'ادعم المحميات الطبيعية ومنع تجارة الكائنات النادرة حتى لا يتكرر مصير الدودو والنمر التسماني.',
          'شارك قصته العلمية لنشر الوعي بأن الانقراض قرار لا رجعة فيه إلى الأبد.',
        ],
        userActionsEn: const [
          'Explore its closest living taxonomic match and check its conservation status.',
          'Support wildlife sanctuaries so modern endangered species avoid the Dodo\'s fate.',
          'Share conservation awareness—extinction is irreversible.',
        ],
      );
    }

    // 2. Living & Newly Discovered Species: tailored by habitat & class!
    String threatAr;
    String threatEn;
    String effortsAr;
    String effortsEn;
    List<String> actionsAr;
    List<String> actionsEn;

    switch (a.habitatId) {
      case 'ocean':
      case 'abyssal':
        threatAr =
            'يواجه مخاطر التلوث البلاستيكي البحري، وشباك الصيد الشبحية المنسّية، وارتفاع حرارة وحموضة المحيطات التي تسبب ابيضاض الشعاب المرجانية والضوضاء الملاحية.';
        threatEn =
            'Threatened by marine plastic pollution, ghost fishing nets, ocean warming/acidification, coral bleaching, and ship sonar noise.';
        effortsAr =
            'إعلان المحميات البحرية الدولية في أعالي البحار، حظر صيد الأنواع المهددة، واستزراع الشعاب المرجانية المقاومة للحرارة.';
        effortsEn =
            'Expanding High-Seas Marine Protected Areas (MPAs), banning finning/bycatch nets, and restoring resilient coral nurseries.';
        actionsAr = const [
          'قلّل استخدام الأكياس والزجاجات البلاستيكية أحادية الاستخدام التي ينتهي المطاف بملايين الأطنان منها في بطون السلاحف والحيتان.',
          'اختر المأكولات البحرية من مصادر صيد موسمية مستدامة وتجنب شراء تذكارات المرجان والأصداف البرية.',
          'لا تترك أي مخلفات على الشواطئ وشارك في مبادرات تنظيف السواحل والشعاب.',
        ];
        actionsEn = const [
          'Cut single-use plastics that entangle sea turtles, whales, and seabirds.',
          'Choose sustainably sourced seafood and never buy wild coral or shell souvenirs.',
          'Keep coastlines litter-free and use reef-safe sunscreens when swimming.',
        ];
      case 'amazon':
      case 'asia':
        threatAr =
            'تقطيع الغابات الاستوائية وتحويلها لمزارع أحادية (كزيت النخيل والأخشاب)، مما يعزل المجموعات الجينية، إضافةً إلى التجارة غير المشروعة بالحيوانات النادرة.';
        threatEn =
            'Deforestation and agricultural fragmentation isolating breeding populations, compounded by illegal exotic pet and wildlife trafficking.';
        effortsAr =
            'إنشاء "ممرات الحياة البرية الخضراء" لربط الغابات المعزولة، وتفعيل دوريات الحماية بالأقمار الصناعية واتفاقية CITES الدولية.';
        effortsEn =
            'Building forested wildlife corridors connecting fragmented reserves, satellite anti-poaching patrols, and CITES enforcement.';
        actionsAr = const [
          'ارفض تماماً شراء أو تربية الحيوانات والطيور البرية المجلوبة من الطبيعة (كالببغاوات البرية والقرود والزواحف النادرة).',
          'اختر المنتجات الورقية والغذائية الحاصلة على شهادات استدامة لا تدمّر الغابات المطيرة.',
          'لا تتفاعل أو تشارك مقاطع الفيديو التي تستغل الحيوانات البرية في ظروف غير فطرية.',
        ];
        actionsEn = const [
          'Never buy wild-caught exotic pets, feathers, scales, or wildlife curios.',
          'Choose deforestation-free certified wood, paper, and food products.',
          'Avoid engaging with social media content that exploits captive wild primates or cats.',
        ];
      case 'desert':
        threatAr =
            'الصيد الجائر في الأودية المفتوحة، الرعي المفرط الذي يزيل الغطاء النباتي الصحراوي الدقيق، والقيادة العشوائية بالمركبات فوق جحور الزواحف والقطط الرملية.';
        threatEn =
            'Unregulated hunting in open wadis, overgrazing of fragile desert flora, and off-road vehicles crushing burrows and nesting grounds.';
        effortsAr =
            'برامج الإكثار وإعادة التوطين الرائدة في محميات الجزيرة العربية ومصر وشمال أفريقيا (مثل مبادرات حماية النمر العربي والمها العربي والضب).';
        effortsEn =
            'Landmark captive-breeding and desert sanctuary reintroduction programs across Arabia and North Africa.';
        actionsAr = const [
          'عند التخييم أو السفاري في الصحراء، التزم بالمسارات المحددة ولا تقُد فوق الشجيرات أو جحور الكائنات الليلية.',
          'امتنع عن صيد الزواحف والطيور المقيمة والمهاجرة في مواسم التكاثر والعبور.',
          'اترك الصحراء نظيفة تماماً؛ فالمخلفات البلاستيكية قاتلة للجمال والمها والطيور الجارحة.',
        ];
        actionsEn = const [
          'Stick to marked desert tracks during camping—never drive over desert shrubs or burrows.',
          'Respect seasonal wildlife protection laws and migratory bird flyways.',
          'Pack out 100% of desert camp waste; plastics prove fatal to camels, oryx, and vultures.',
        ];
      case 'polar':
        threatAr =
            'الذوبان المتسارع للجليد البحري القطبي بسبب الاحتباس الحراري، مما يقلص مواسم الصيد والتكاثر، إلى جانب تلوث البحار القطبية وخطوط الملاحة الجديدة.';
        threatEn =
            'Rapid sea-ice loss from global warming shortening hunting and breeding seasons, alongside shipping disturbance.';
        effortsAr =
            'معاهدة القارة القطبية الجنوبية الدولية ومناطق الحماية القطبية ومراقبة القطعان عبر الأقمار الصناعية.';
        effortsEn =
            'International polar treaties, ice-pack sanctuaries, and satellite population monitoring.';
        actionsAr = const [
          'رشّد استهلاك الكهرباء والوقود؛ فكل خفض في الانبعاثات الكربونية يساهم مباشرة في إبطاء ذوبان الجليد القطبي.',
          'ادعم التحول للطاقة النظيفة والتشجير الحضري لامتصاص الكربون.',
          'انشر المعرفة العلمية الصحيحة حول تأثير تغير المناخ على النظم البيئية القطبية.',
        ];
        actionsEn = const [
          'Conserve household energy and fuel to help curb greenhouse emissions.',
          'Support urban tree-planting and clean energy initiatives.',
          'Champion science-backed climate and polar conservation literacy.',
        ];
      default:
        threatAr = a.category == AnimalCategory.insect
            ? 'الاستخدام المفرط للمبيدات الكيميائية الحشرية، وفقدان المروج الزهرية البرية، والتلوث الضوئي الليلي الذي يضلّل الحشرات المهاجرة.'
            : 'التوسع العمراني على حساب الموائل الطبيعية، حرائق الغابات، وتلوث مصادر المياه العذبة والأراضي الرطبة.';
        threatEn = a.category == AnimalCategory.insect
            ? 'Widespread pesticide overuse, loss of wildflower meadows, and artificial night-light pollution.'
            : 'Urban sprawl fragmenting migration routes, wildfires, and freshwater wetland degradation.';
        effortsAr =
            'توسيع شبكات المتنزهات الوطنية، استعادة الأراضي الرطبة وضفاف الأنهار، وتقنين المبيدات لحماية الملقحات.';
        effortsEn =
            'Expanding national park networks, restoring river wetlands, and establishing pollinator-safe zones.';
        actionsAr = const [
          'ازرع نباتات وأزهاراً محلية في شرفتك أو حديقتك وتجنب المبيدات الضارة لدعم النحل والفراشات والطيور.',
          'حافظ على نظافة مياه النيل والترع والبحيرات وترشيد استهلاك المياه العذبة.',
          'أطفئ الإضاءة الخارجية غير الضرورية ليلاً لحماية الطيور المهاجرة والحشرات الليلية.',
        ];
        actionsEn = const [
          'Plant native flowers on balconies or gardens and avoid toxic pesticides.',
          'Conserve freshwater and help keep rivers, lakes, and wetlands clean.',
          'Dim unnecessary outdoor lights at night during bird and butterfly migrations.',
        ];
    }

    return StewardshipGuide(
      rootCauseTitleAr: 'أبرز التهديدات البيئية التي تواجهه',
      rootCauseTitleEn: 'Primary Ecological Threats',
      rootCauseBodyAr: threatAr,
      rootCauseBodyEn: threatEn,
      globalEffortsAr: effortsAr,
      globalEffortsEn: effortsEn,
      userActionsAr: actionsAr,
      userActionsEn: actionsEn,
    );
  }
}
