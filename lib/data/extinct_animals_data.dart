import '../models/wildlife_models.dart';

/// 24 Legendary Extinct Creatures spanning 540 Million Years of Earth History,
/// each linked via `closestRelativeId` to a living animal in Wildpedia!
const List<Animal> kExtinctAnimals = [
  // ===================== 1. PALEOZOIC ERA (540 – 252 MYA) =====================
  Animal(
    id: 'anomalocaris',
    emoji: '🦐',
    nameAr: 'أنومالوكاريس (أول مفترس في التاريخ)',
    nameEn: 'Anomalocaris',
    scientific: 'Anomalocaris canadensis',
    category: AnimalCategory.insect,
    habitatId: 'ocean',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.paleozoic,
    periodAr: 'العصر الكمبري • قبل 508 ملايين سنة',
    periodEn: 'Cambrian Period • 508 MYA',
    closestRelativeId: 'mantis_shrimp',
    relationNoteAr:
        'ينتمي لشعبة المفصليات البحرية القديمة، ويشبه روبيان السرعوف الطاووسي في بديع العيون المركبة الفائقة والأذرع الخاطفة!',
    relationNoteEn:
        'An ancient marine arthropod sharing extraordinary compound optics and raptorial appendages with modern mantis shrimp.',
    extinctionCauseAr:
        'انقرض نتيجة انخفاض حاد في أكسجين البحار الكمبرية وتغير السلسلة الغذائية لصالح المفترسات الجديدة سريعة السباحة.',
    extinctionCauseEn:
        'Vanished during Cambrian marine anoxic pulses and competition from newer jawed swimmers.',
    dietAr: 'ثلاثيات الفصوص (الترايلوبايت) والكائنات الرخوة',
    dietEn: 'Trilobites & soft-bodied Cambrian fauna',
    lifespanAr: 'غير محدد (يُقدّر 3 – 5 سنوات)',
    lifespanEn: 'Est. 3 – 5 years',
    sizeAr: '60 – 100 سم (كان أضخم كائن في عصره!)',
    sizeEn: '0.6 – 1.0 m (Cambrian giant!)',
    weightAr: '3 – 5 كجم',
    weightEn: '3 – 5 kg',
    speedAr: '15 كم/س بالزعانف المتموجة',
    speedEn: '15 km/h undulating flaps',
    activityAr: 'أول مفترس بحري مبصر على وجه الأرض',
    activityEn: 'Earth\'s First Visual Apex Predator',
    descriptionAr:
        'أول مفترس مهيمن ظهر في بحار كوكب الأرض خلال "الانفجار الكمبري"! كان يسبح بشفرات جانبية متموجة ويمسك فرائسه بذراعين شوكيتين أماميتين وفم دائري غريب.',
    descriptionEn:
        'Earth\'s very first apex predator from the Cambrian seas, swimming on ribbon-like lateral flaps with spiked grasping arms.',
    factAr:
        'كانت كل عين من عينيه البارزتين تضم أكثر من 16,000 عدسة سداسية بلورية—مما منحها أبصاراً أكثر حدة من معظم حشرات اليوم قبل وجود أي كائن بري على اليابسة!',
    factEn:
        'Each stalked eye packed 16,000+ lenses—evolving ultra-sharp compound vision before a single plant or animal walked on land!',
    stats: AnimalStats(
      speed: 52,
      power: 62,
      stealth: 55,
      intelligence: 45,
      topSpeedKmh: 15,
      maxWeightKg: 5,
      avgLifespanYears: 4,
    ),
  ),
  Animal(
    id: 'dunkleosteus',
    emoji: '🐟',
    nameAr: 'دونكليوستيوس (السمكة المدرّعة القاطعة)',
    nameEn: 'Dunkleosteus',
    scientific: 'Dunkleosteus terrelli',
    category: AnimalCategory.marine,
    habitatId: 'ocean',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.paleozoic,
    periodAr: 'العصر الديفوني المتأخر • قبل 360 مليون سنة',
    periodEn: 'Late Devonian • 360 MYA',
    closestRelativeId: 'great_white_shark',
    relationNoteAr:
        'من أوائل الفقاريات الفكّية المدرعة؛ ورغم انقراض طائفته، ورث القرش الأبيض الكبير مكانته البيئية كسيد الفكوك القاطعة في المحيطات.',
    relationNoteEn:
        'An apex placoderm jawed vertebrate whose ecological throne in open seas was inherited by sharks like the Great White.',
    extinctionCauseAr:
        'حدث انقراض الديفوني المتأخر ("حدث هانجنبرغ") الذي تسبب في اختناق المحيطات السطحية ونقص حاد في الأكسجين المذاب.',
    extinctionCauseEn:
        'Wiped out during the Late Devonian Hangenberg oceanic anoxia crisis 359 MYA.',
    dietAr: 'القروش البدائية، الأسماك المدرعة الأخرى، الأمونيتات',
    dietEn: 'Early sharks, armored fish & ammonites',
    lifespanAr: 'يُقدّر 25 – 35 سنة',
    lifespanEn: 'Est. 25 – 35 years',
    sizeAr: '4.5 – 6 أمتار (ورأس مصفح بسمك 5 سم!)',
    sizeEn: '4.5 – 6.0 m',
    weightAr: '1,000 – 1,500 كجم',
    weightEn: '1,000 – 1,500 kg',
    speedAr: '35 كم/س، ويفتح فمه في 0.02 ثانية!',
    speedEn: '35 km/h (0.02s jaw snap!)',
    activityAr: 'مفترس قمة في "عصر الأسماك"',
    activityEn: 'Devonian Armored Apex',
    descriptionAr:
        'وحش البحار الديفونية المدرّع بصفائح عظمية ثقيلة تغطي رأسه وصدره كالغواصة الحربية. لم يكن يملك أسناناً حقيقية، بل نصلين عظميين يشحذان بعضهما كالمقصلة!',
    descriptionEn:
        'Armored submarine-like titan of Devonian seas wielding self-sharpening bone-blade jaws instead of teeth.',
    factAr:
        'كان يفتح فكّه في جزء من خمسين جزءاً من الثانية مولّداً قوة شفط مائية رهيبة تسحب الفريسة إلى داخل فمه قبل أن يقص دروعها العظمية نصفين!',
    factEn:
        'Snapping open in 20 milliseconds created vacuum suction pulling armored prey straight into guillotine-like bone blades!',
    stats: AnimalStats(
      speed: 58,
      power: 98,
      stealth: 45,
      intelligence: 50,
      topSpeedKmh: 35,
      maxWeightKg: 1500,
      avgLifespanYears: 30,
    ),
    recordBadgeAr: 'مقصلة البحار القديمة المدرعة',
    recordBadgeEn: 'Armored Guillotine Jaws',
  ),
  Animal(
    id: 'meganeura',
    emoji: '蜻',
    nameAr: 'ميغانيورا (اليعسوب العملاق بحجم الصقر)',
    nameEn: 'Meganeura (Giant Griffinfly)',
    scientific: 'Meganeura monyi',
    category: AnimalCategory.insect,
    habitatId: 'wetlands',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.paleozoic,
    periodAr: 'العصر الكربوني • قبل 300 مليون سنة',
    periodEn: 'Carboniferous Period • 300 MYA',
    closestRelativeId: 'dragonfly',
    relationNoteAr:
        'النظير العملاق لليعسوب الإمبراطور الحديث! يشتركان في تصميم الأجنحة الأربعة المستقلة لكن بحجم أكبر قديماً لارتفاع أكسجين الجو.',
    relationNoteEn:
        'Direct Paleozoic cousin of today\'s Emperor Dragonfly—sharing the exact four-wing flight blueprint on a giant scale.',
    extinctionCauseAr:
        'انخفاض نسبة الأكسجين في الغلاف الجوي من 35% في غابات الفحم الكربونية إلى 21% مع جفاف المستنقعات العملاقة.',
    extinctionCauseEn:
        'Declined when Earth\'s atmospheric oxygen dropped from ~35% down toward modern 21%, limiting giant tracheal insect breathing.',
    dietAr: 'الحشرات الطائرة والبرمائيات الصغيرة البدائية!',
    dietEn: 'Other giant insects & small early amphibians',
    lifespanAr: '1 – 3 سنوات',
    lifespanEn: '1 – 3 years',
    sizeAr: 'باع الجناحين 70 سم (بحجم صقر جارح!)',
    sizeEn: '70 cm wingspan (hawk-sized!)',
    weightAr: '150 – 200 جرام',
    weightEn: '0.15 – 0.2 kg',
    speedAr: '50 كم/س',
    speedEn: '50 km/h',
    activityAr: 'سيد سماء المستنقعات الفحمية قبل وجود الطيور',
    activityEn: 'Pre-Avian Sky Ruler',
    descriptionAr:
        'أضخم حشرة طائرة عرفتها سماء كوكب الأرض على الإطلاق! حلّقت فوق غابات السرخس العملاقة قبل ظهور الديناصورات والطيور بعشرات الملايين من السنين.',
    descriptionEn:
        'The largest flying insect in Earth\'s history, patrolling steamy Carboniferous coal swamps with a 70 cm wingspan.',
    factAr:
        'لأن الحشرات تتنفس عبر أنابيب دقيقة في جسمها بدون رئات، فإن ارتفاع أكسجين الأرض قديماً إلى 35% هو الذي سمح للحشرات ببلوغ أحجام العمالقة!',
    factEn:
        'Because insects breathe passively through body tubes rather than lungs, 35% atmospheric oxygen let Carboniferous bugs grow to hawk proportions!',
    stats: AnimalStats(
      speed: 82,
      power: 55,
      stealth: 50,
      intelligence: 65,
      topSpeedKmh: 50,
      maxWeightKg: 0.2,
      avgLifespanYears: 2,
    ),
    recordBadgeAr: 'أكبر حشرة طارت في التاريخ (70 سم)',
    recordBadgeEn: 'Largest Flying Insect Ever',
  ),
  Animal(
    id: 'dimetrodon',
    emoji: '🦎',
    nameAr: 'ديمترودون (ذو الشراع الشمسي)',
    nameEn: 'Dimetrodon',
    scientific: 'Dimetrodon grandis',
    category: AnimalCategory.mammal,
    habitatId: 'desert',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.paleozoic,
    periodAr: 'العصر البرمي المبكر • قبل 280 مليون سنة',
    periodEn: 'Early Permian • 280 MYA',
    closestRelativeId: 'platypus',
    relationNoteAr:
        'معلومة تصنيفية لافتة: ديمترودون ليس ديناصوراً بل يصنف ضمن «مندمجات القوس» (Synapsids) التي تشترك في خصائص هيكلية بالجمجمة مع الثدييات!',
    relationNoteEn:
        'Despite looking reptilian, Dimetrodon is classified among synapsids sharing distinct skull traits with modern mammals!',
    extinctionCauseAr:
        'تغيرات المناخ القاري الجاف في العصر البرمي الأوسط وتبدّل النظم البيئية القديمة.',
    extinctionCauseEn:
        'Replaced by more advanced warm-blooded therapsids before the Great Permian Dying.',
    dietAr: 'مفترس قمة (البرمائيات الكبيرة والزواحف البدائية)',
    dietEn: 'Apex carnivore (large amphibians & reptiles)',
    lifespanAr: 'يُقدّر 20 – 30 سنة',
    lifespanEn: 'Est. 20 – 30 years',
    sizeAr: '3.2 – 4.6 متر',
    sizeEn: '3.2 – 4.6 m',
    weightAr: '150 – 250 كجم',
    weightEn: '150 – 250 kg',
    speedAr: '24 كم/س',
    speedEn: '24 km/h',
    activityAr: 'نهاري يسخّن دمه بشراعه الظهري صباحاً',
    activityEn: 'Solar-Sail Apex Synapsid',
    descriptionAr:
        'يظنه الكثيرون ديناصوراً لكنه عاش وانقرض قبل ظهور أول ديناصور بـ 40 مليون سنة كاملة! يمتلك شراعاً عظمياً شاهقاً فوق ظهره غنياً بالأوعية الدموية.',
    descriptionEn:
        'Living 40 million years before the first dinosaur, this sail-backed stem-mammal ruled Permian floodplains.',
    factAr:
        'معنى اسمه "ذو نوعين من الأسنان" (قواطع وأنياب مميزة كالثدييات)، وكان شراعه الظهري يعمل كلوح طاقة شمسية يدفئ دمه صباحاً قبل فرائسه البطيئة!',
    factEn:
        'Its towering neural-spine sail acted like a biological solar panel, warming its blood hours faster than sluggish cold-blooded prey!',
    stats: AnimalStats(
      speed: 50,
      power: 85,
      stealth: 40,
      intelligence: 55,
      topSpeedKmh: 24,
      maxWeightKg: 250,
      avgLifespanYears: 25,
    ),
  ),

  // ===================== 2. MESOZOIC DINOSAUR ERA (252 – 66 MYA) =====================
  Animal(
    id: 'spinosaurus',
    emoji: '🦖',
    nameAr: 'سبينوصور المصري (عملاق الواحات البحرية)',
    nameEn: 'Spinosaurus aegyptiacus',
    scientific: 'Spinosaurus aegyptiacus',
    category: AnimalCategory.reptile,
    habitatId: 'desert',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.mesozoic,
    periodAr: 'العصر الطباشيري • قبل 95 مليون سنة (مصر وشمال أفريقيا)',
    periodEn: 'Cretaceous • 95 MYA (Bahariya Oasis, Egypt)',
    closestRelativeId: 'nile_crocodile',
    relationNoteAr:
        'ككائن برمائي عاش في أنهار مصر القديمة، يشترك في التكيف المائي والخطم الحسّاس للضغط مع تمساح النيل المعاصر!',
    relationNoteEn:
        'As an archosaurian river giant of ancient Egypt, its crocodile-like pressure-sensing snout parallels the Nile Crocodile and wading birds.',
    extinctionCauseAr:
        'ارتفاع مستوى سطح البحار وانحسار منظومة الأنهار والدلتا العذبة العملاقة التي كانت تغطي الصحراء الغربية في مصر وشمال أفريقيا قبل 93 مليون سنة.',
    extinctionCauseEn:
        'Rising Cenomanian–Turonian sea levels drowned the vast freshwater river deltas of North Africa ~93 MYA.',
    dietAr: 'أسماك المنشار العملاقة بطول السيارة والقروش النهرية القديمة',
    dietEn: 'Car-sized sawfish (Onchopristis), coelacanths & crocs',
    lifespanAr: 'يُقدّر 25 – 35 سنة',
    lifespanEn: 'Est. 25 – 35 years',
    sizeAr: '14 – 15 متراً (أطول ديناصور لاحم في التاريخ!)',
    sizeEn: '14 – 15 m (longest carnivorous dinosaur!)',
    weightAr: '6,500 – 7,500 كجم',
    weightEn: '6,500 – 7,500 kg',
    speedAr: '25 كم/س سباحة بفضل ذيله المجدافي',
    speedEn: '25 km/h paddle-tail swimmer',
    activityAr: 'الديناصور البرمائي الوحيد المعروف علمياً',
    activityEn: 'Semi-Aquatic Sail-Backed Titan',
    descriptionAr:
        'فخر الاكتشافات الجيولوجية في صحراء مصر الغربية (واحة البحرية)! أطول ديناصور آكل لحوم مشى أو سبح على وجه الأرض، بشراع ظهري بارتفاع مترين وذيل عريض كالمجداف.',
    descriptionEn:
        'Discovered in Egypt\'s Bahariya Oasis—the longest carnivorous dinosaur ever known, sporting a 2-meter dorsal sail and an aquatic paddle tail!',
    factAr:
        'أثبتت الاكتشافات الحديثة لعظام ذيله وعظامه الكثيفة كعظام البطريق وفرس النهر أن السبينوصور المصري كان يسبح ويغوص لصيد أسماك بطول 6 أمتار في أنهار مصر القديمة!',
    factEn:
        'Dense penguin-like bones and a newly discovered tadpole-like finned tail proved Spinosaurus actively swam ancient Egyptian rivers!',
    stats: AnimalStats(
      speed: 62,
      power: 99,
      stealth: 75,
      intelligence: 68,
      topSpeedKmh: 28,
      maxWeightKg: 7500,
      avgLifespanYears: 30,
    ),
    recordBadgeAr: 'أطول ديناصور لاحم (واحة البحرية - مصر)',
    recordBadgeEn: 'Longest Predator Dinosaur (15m)',
    isSpotlight: true,
  ),
  Animal(
    id: 'tyrannosaurus',
    emoji: '🦖',
    nameAr: 'تيرانوصور ريكس (ملك السحالي الطاغية)',
    nameEn: 'Tyrannosaurus rex',
    scientific: 'Tyrannosaurus rex',
    category: AnimalCategory.reptile,
    habitatId: 'temperate',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.mesozoic,
    periodAr: 'نهاية العصر الطباشيري • قبل 68–66 مليون سنة',
    periodEn: 'Late Cretaceous • 68–66 MYA',
    closestRelativeId: 'cassowary',
    relationNoteAr:
        'حلّل العلماء بروتين الكولاجين المستخرج من حفرية عظام T. rex وأثبتوا رسمياً أن أقرب الكائنات الحية إليه اليوم هي الطيور (مثل الشبنم والنعام والدجاج)!',
    relationNoteEn:
        'Fossilized collagen protein sequenced from T. rex femurs confirmed living birds (like cassowaries and ostriches) are its closest living kin!',
    extinctionCauseAr:
        'انقرض في الكارثة الكونية الكبرى عند ارتطام كويكب تشيكشولوب بشبه جزيرة يوكاتان قبل 66 مليون سنة، مما حجب ضوء الشمس وأنهى عصر الديناصورات غير الطائرة.',
    extinctionCauseEn:
        'Ended abruptly 66 million years ago when the Chicxulub asteroid impact plunged Earth into global impact winter.',
    dietAr: 'الديناصورات المدرعة والمقرنة العملاقة (كترايسيراتوبس)',
    dietEn: 'Triceratops, Edmontosaurus & armored dinosaurs',
    lifespanAr: '28 – 30 سنة (مثبت من حلقات نمو العظام)',
    lifespanEn: '28 – 30 years',
    sizeAr: '12.3 – 13 متراً طولاً (4 أمتار ارتفاعاً)',
    sizeEn: '12.3 – 13.0 m long',
    weightAr: '8,000 – 9,000 كجم',
    weightEn: '8,000 – 9,000 kg',
    speedAr: '27 كم/س',
    speedEn: '27 km/h',
    activityAr: 'مفترس قمة ببصر مجسّم أشد حدة من الصقر!',
    activityEn: 'Apex Bone-Crushing Theropod',
    descriptionAr:
        'أشهر مفترس بري في تاريخ الكوكب؛ جمجمة هائلة بطول متر ونصف مزودة بـ 60 سناً مخروطية سميكة بحجم الموزة مصممة لتفجير العظام الصلبة لا مجرد تقطيع اللحم.',
    descriptionEn:
        'The ultimate land predator in Earth\'s history, packing 60 banana-sized serrated teeth and binocular vision sharper than a hawk\'s.',
    factAr:
        'سجّل التيرانوصور أقوى عضّة لأي كائن بري في تاريخ الأرض على الإطلاق بقوة سحق تبلغ **6 أطنان (12,800 رطل)**—أي ما يعادل سقوط فيل كامل فوق سنّ واحدة!',
    factEn:
        'Delivered the strongest bite of any land animal ever—nearly 6 metric tons of force, capable of exploding solid Triceratops bone!',
    stats: AnimalStats(
      speed: 56,
      power: 100,
      stealth: 60,
      intelligence: 78,
      topSpeedKmh: 27,
      maxWeightKg: 9000,
      avgLifespanYears: 29,
    ),
    recordBadgeAr: 'أقوى عضّة لكائن بري في التاريخ (6 أطنان)',
    recordBadgeEn: 'Strongest Terrestrial Bite Ever',
    isSpotlight: true,
    superpower: SuperpowerKind.extremeTitan,
  ),
  Animal(
    id: 'velociraptor',
    emoji: '🦖',
    nameAr: 'فيلوسيرابتور (المفترس ذو الريش والمنجل)',
    nameEn: 'Velociraptor',
    scientific: 'Velociraptor mongoliensis',
    category: AnimalCategory.bird,
    habitatId: 'desert',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.mesozoic,
    periodAr: 'العصر الطباشيري المتأخر • قبل 75 مليون سنة (صحراء جوبي)',
    periodEn: 'Late Cretaceous • 75 MYA (Gobi Desert)',
    closestRelativeId: 'secretary_bird',
    relationNoteAr:
        'كان مكسواً بالريش الحقيقي ويحضن بيضه تماماً كالطيور الحديثة، ويشبه طائر الكاتب والجوارح في استخدام مخالبه الخلفية القاتلة لتثبيت الفريسة!',
    relationNoteEn:
        'Covered in true quill feathers and brooding nests like modern birds—mirroring raptors and secretarybirds in foot-pinning strikes.',
    extinctionCauseAr:
        'التغيرات البيئية في كثبان صحراء جوبي أواخر الطباشيري وصولاً لانقراض نهاية الحقبة الوسطى.',
    extinctionCauseEn:
        'Disappeared in Late Cretaceous Central Asian dune shifts prior to the end-Cretaceous boundary.',
    dietAr: 'الديناصورات الصغيرة (كبروتوسيراتوبس)، السحالي، الثدييات الأولى',
    dietEn: 'Protoceratops, desert lizards & early mammals',
    lifespanAr: '10 – 15 سنة',
    lifespanEn: '10 – 15 years',
    sizeAr: '2 متر طولاً (بارتفاع الديك الرومي الكبير!)',
    sizeEn: '2.0 m long (0.5 m hip height)',
    weightAr: '15 – 20 كجم',
    weightEn: '15 – 20 kg',
    speedAr: '40 – 60 كم/س',
    speedEn: '40 – 60 km/h',
    activityAr: 'صياد صحراوي رشيق مكسو بالريش',
    activityEn: 'Feathered Desert Dromaeosaur',
    descriptionAr:
        'على عكس أفلام السينما التي صوّرته ضخماً وأملس الجلد، أثبتت الحفريات أنه كان بحجم الذئب الصغير ومكسواً بالكامل بريش جميل كالصقر، مع مخلب منجلي معقوف في كل قدم!',
    descriptionEn:
        'Unlike scaly movie monsters, real Velociraptors were turkey-sized, fully feathered desert hunters armed with sickle-shaped toe claws!',
    factAr:
        'عُثر في منغوليا على أشهر حفرية في التاريخ ("الديناصوران المتقاتلان"): فيلوسيرابتور مغروس المخلبيْن في رقبة ديناصور بروتوسيراتوبس دفنتهما عاصفة رملية معاً أثناء القتال!',
    factEn:
        'The famous "Fighting Dinosaurs" fossil preserved a Velociraptor locked in mortal combat with a Protoceratops buried mid-battle by a sandstorm!',
    stats: AnimalStats(
      speed: 88,
      power: 68,
      stealth: 88,
      intelligence: 85,
      topSpeedKmh: 55,
      maxWeightKg: 20,
      avgLifespanYears: 13,
    ),
  ),
  Animal(
    id: 'triceratops',
    emoji: '🦕',
    nameAr: 'ترايسيراتوبس (العملاق ثلاثي القرون)',
    nameEn: 'Triceratops',
    scientific: 'Triceratops horridus',
    category: AnimalCategory.reptile,
    habitatId: 'savanna',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.mesozoic,
    periodAr: 'نهاية العصر الطباشيري • قبل 68–66 مليون سنة',
    periodEn: 'Late Cretaceous • 68–66 MYA',
    closestRelativeId: 'white_rhino',
    relationNoteAr:
        'يمثل وحيد القرن الأبيض اليوم نظيره الوظيفي والبيئي المطابق كعاشب ضخم مدرع بالقرون في السهول المفتوحة!',
    relationNoteEn:
        'An archosaurian relative of birds and crocs whose armored horned megaherbivore niche was convergently refilled by the White Rhinoceros.',
    extinctionCauseAr:
        'أحد آخر الديناصورات التي عاشت على الأرض حتى يوم اصطدام نيزك تشيكشولوب الذي أوقف نمو النباتات التي يستهلك منها مئات الكيلوجرامات يومياً.',
    extinctionCauseEn:
        'Walked Earth until the very day of the Chicxulub asteroid impact, starving when global photosynthesis collapsed.',
    dietAr: 'عاشب يقص الشجيرات القاسية والنخيل بمنقاره الببغائي',
    dietEn: 'Herbivore (palms, cycads & ferns)',
    lifespanAr: '25 – 30 سنة',
    lifespanEn: '25 – 30 years',
    sizeAr: '8 – 9 أمتار طولاً (جمجمته وحدها 2.5 متر!)',
    sizeEn: '8 – 9 m long (2.5 m skull!)',
    weightAr: '6,000 – 10,000 كجم',
    weightEn: '6,000 – 10,000 kg',
    speedAr: '32 كم/س اندفاعاً دفاعياً',
    speedEn: '32 km/h defensive charge',
    activityAr: 'دبابة عاشبة تتصدى لهجمات التي ريكس',
    activityEn: 'Three-Horned Armored Herbivore',
    descriptionAr:
        'الفارس المدرّع في نهاية عصر الديناصورات؛ يحمل درعاً عظمياً عريضاً يحمي عنقه وقرنين جبارين فوق عينيه يتجاوز طول الواحد منهما متراً كاملاً لمواجهة التيرانوصور.',
    descriptionEn:
        'Armored titan bearing meter-long brow horns and a solid bone neck frill—capable of surviving and healing from T. rex bite wounds.',
    factAr:
        'يمتلك ترايسيراتوبس واحدة من أضخم الجماجم لأي حيوان بري مشى على الأرض (تشكل ثلث طول جسمه!) وفي فمه بطارية طاحنة تضم حتى 800 سن متجددة!',
    factEn:
        'Its 2.5-meter skull—one-third of its entire body length—housed dental batteries of up to 800 constantly replacing shearing teeth!',
    stats: AnimalStats(
      speed: 52,
      power: 96,
      stealth: 18,
      intelligence: 58,
      topSpeedKmh: 32,
      maxWeightKg: 10000,
      avgLifespanYears: 28,
    ),
  ),
  Animal(
    id: 'brachiosaurus',
    emoji: '🦕',
    nameAr: 'براكيوصور (ناطحة السحاب الحية)',
    nameEn: 'Brachiosaurus',
    scientific: 'Brachiosaurus altithorax',
    category: AnimalCategory.reptile,
    habitatId: 'savanna',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.mesozoic,
    periodAr: 'العصر الجوراسي المتأخر • قبل 154 مليون سنة',
    periodEn: 'Late Jurassic • 154 MYA',
    closestRelativeId: 'giraffe',
    relationNoteAr:
        'زرافة العصر الجوراسي العملاقة! على عكس باقي الصربوديات، كانت ساقاه الأماميتان أطول من الخلفيتين تماماً مثل الزرافة ليقطف قمم الأشجار الشاهقة.',
    relationNoteEn:
        'Built like a colossal Jurassic giraffe with forelegs longer than hindlegs to browse high conifer crowns untouched by other herbivores.',
    extinctionCauseAr:
        'تبدّل مناخ ونباتات الغابات الصنوبرية العالية بنهاية العصر الجوراسي لصالح النباتات المزهرة المنخفضة.',
    extinctionCauseEn:
        'Faded at the end of the Jurassic as conifer forests shifted and new sauropod lineages emerged.',
    dietAr: 'عاشب عملاق (يبتلع 400 كجم من أوراق الصنوبر والجنكة يومياً!)',
    dietEn: 'High-canopy conifers, ginkgoes & tree ferns (400 kg/day)',
    lifespanAr: '70 – 80 سنة',
    lifespanEn: '70 – 80 years',
    sizeAr: '22 – 26 متراً طولاً (بارتفاع مبنى من 4 طوابق!)',
    sizeEn: '22 – 26 m long (13 m tall!)',
    weightAr: '35,000 – 50,000 كجم (50 طناً!)',
    weightEn: '35,000 – 50,000 kg',
    speedAr: '18 كم/س',
    speedEn: '18 km/h',
    activityAr: 'يرعى قمم الغابات على ارتفاع 13 متراً',
    activityEn: 'Four-Story Canopy Giant',
    descriptionAr:
        'عملاق العصر الجوراسي الوديع الذي ترتفع هامته إلى الطابق الرابع! رغم وزنه الذي يعادل 8 فيلة مجتمعة، كانت فقرات عنقه مجوفة مملوءة بأكياس هوائية كالطيور لتخفيف وزنه.',
    descriptionEn:
        'Towering 13 meters skyward, lightening its 9-meter neck through bird-like pneumatic air sacs hollowed into its vertebrae.',
    factAr:
        'لضخ الدم عكس الجاذبية عبر عنقه البالغ طوله 9 أمتار حتى دماغه، قدّر العلماء أن ضغط دم البراكيوصور كان يعادل 3 إلى 4 أضعاف ضغط دم الإنسان بقلب يزن 200 كجم!',
    factEn:
        'Pumping blood 9 meters straight uphill to its brain required a 200 kg heart generating blood pressure nearly 4x higher than a human\'s!',
    stats: AnimalStats(
      speed: 28,
      power: 98,
      stealth: 10,
      intelligence: 48,
      topSpeedKmh: 18,
      maxWeightKg: 50000,
      avgLifespanYears: 75,
    ),
  ),
  Animal(
    id: 'archaeopteryx',
    emoji: '🦅',
    nameAr: 'أركيوبتركس (الجناح العتيق وحلقة الوصل)',
    nameEn: 'Archaeopteryx',
    scientific: 'Archaeopteryx lithographica',
    category: AnimalCategory.bird,
    habitatId: 'asia',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.mesozoic,
    periodAr: 'العصر الجوراسي المتأخر • قبل 150 مليون سنة',
    periodEn: 'Late Jurassic • 150 MYA',
    closestRelativeId: 'peacock',
    relationNoteAr:
        'أشهر حفرية انتقالية في تاريخ العلم! يجمع بين أجنحة وريش الطيور الحديثة وبين أسنان ومخلب الأجنحة والذيل العظمي الطويل للديناصورات.',
    relationNoteEn:
        'Science\'s most famous transitional fossil—bridging feathered modern birds with toothed, clawed, bony-tailed theropod dinosaurs.',
    extinctionCauseAr:
        'حلّت محله سلالات طيور العصر الطباشيري الأكثر كفاءة في الطيران المسافاتي ذوات الذيل القصير والمنقار الخفيف.',
    extinctionCauseEn:
        'Outcompeted by lighter, beak-bearing Cretaceous birds with stronger flight keels.',
    dietAr: 'الحشرات، السحالي الصغيرة، اللافقاريات الساحلية',
    dietEn: 'Insects, small lizards & lagoon crustaceans',
    lifespanAr: '8 – 12 سنة',
    lifespanEn: '8 – 12 years',
    sizeAr: '50 سم (بحجم الغراب أو العقعق)',
    sizeEn: '50 cm (raven-sized)',
    weightAr: '0.8 – 1 كجم',
    weightEn: '0.8 – 1.0 kg',
    speedAr: '35 كم/س طيراناً متقطعاً بين الأشجار',
    speedEn: '35 km/h burst flight',
    activityAr: 'نهاري فوق الجزر الجوراسية الاستوائية',
    activityEn: 'First Feathered Flyer',
    descriptionAr:
        'حفرية الحجر الجيري الألماني الشهيرة التي غيّرت فهم البشرية لتاريخ الحياة؛ كائن مكسو بريش طيران حقيقي أسود اللون، لكن فمه مملوء بأسنان حادة وعلى جناحيه 3 مخالب للتسلق!',
    descriptionEn:
        'Preserved in exquisite Bavarian limestone with unmistakable flight feathers alongside sharp jaws and three climbing wing-claws.',
    factAr:
        'تمكّن العلماء باستخدام المجهر الإلكتروني من فحص الصبغات المتحجرة (الميلانوسومات) في ريشه بعد 150 مليون سنة، واكتشفوا أن ريش جناحيه كان أسود غير لامع لتقوية الريش أثناء الطيران!',
    factEn:
        'Microscopic fossil melanosomes revealed its wing feathers were matte black—a pigment chemistry that physically strengthens feathers for flight!',
    stats: AnimalStats(
      speed: 62,
      power: 35,
      stealth: 68,
      intelligence: 72,
      topSpeedKmh: 35,
      maxWeightKg: 1.0,
      avgLifespanYears: 10,
    ),
  ),
  Animal(
    id: 'quetzalcoatlus',
    emoji: '🦅',
    nameAr: 'كويتزالكواتلس (الزاحف الطائر بحجم مقاتلة)',
    nameEn: 'Quetzalcoatlus',
    scientific: 'Quetzalcoatlus northropi',
    category: AnimalCategory.bird,
    habitatId: 'mountains',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.mesozoic,
    periodAr: 'نهاية العصر الطباشيري • قبل 67 مليون سنة',
    periodEn: 'Late Cretaceous • 67 MYA',
    closestRelativeId: 'andean_condor',
    relationNoteAr:
        'من التيروصورات (أبناء عمومة الديناصورات والطيور)، ويشغل كوندور الأنديز والقطرس اليوم مكانته في التحليق القاري بالتيارات الصاعدة.',
    relationNoteEn:
        'An archosaurian pterosaur whose thermal-soaring giant wingspan lifestyle is echoed today by the Andean Condor and Albatross.',
    extinctionCauseAr:
        'دمار الغلاف الجوي والغابات بعد اصطدام نيزك تشيكشولوب قبل 66 مليون سنة، إذ كانت الكائنات العملاقة أول المتضررين من انقطاع الغذاء.',
    extinctionCauseEn:
        'Perished in the end-Cretaceous Chicxulub impact event 66 MYA alongside all pterosaurs.',
    dietAr: 'صغار الديناصورات والزواحف والأسماك يلتقطها بمنقاره الرمحي',
    dietEn: 'Juvenile dinosaurs, small vertebrates & fish',
    lifespanAr: 'يُقدّر 25 – 35 سنة',
    lifespanEn: 'Est. 25 – 35 years',
    sizeAr: 'باع الجناحين 10 – 11 متراً (وقوفاً بارتفاع الزرافة 5.5 م!)',
    sizeEn: '10 – 11 m wingspan (giraffe-tall standing!)',
    weightAr: '200 – 250 كجم',
    weightEn: '200 – 250 kg',
    speedAr: '125 كم/س لمدى 10,000 كم!',
    speedEn: '125 km/h intercontinental soaring',
    activityAr: 'أضخم كائن حلّق في سماء الأرض عبر كل العصور',
    activityEn: 'Largest Flying Creature Ever',
    descriptionAr:
        'أعجوبة الطيران الحيوي القصوى! عندما يطوي جناحيه البالغ عرضهما عرض طائرة حربية ويمشي على أربع على الأرض، يكون بارتفاع الزرافة البالغة ومنقاره وحده بطول إنسان!',
    descriptionEn:
        'The largest flying animal of all time—standing as tall as a giraffe on the ground before vaulting skyward on 11-meter wings!',
    factAr:
        'لم يكن يركض للإقلاع كالطائرة، بل كان ينطلق قافزاً في الهواء بارتفاع مترين ونصف دفعة واحدة اعتماداً على ذراعيه الأماميتين الجبارتين قبل فتح جناحيه!',
    factEn:
        'To take off, it pole-vaulted 2.5 meters straight into the air using its muscular forelimbs before unfurling its 11-meter wings!',
    stats: AnimalStats(
      speed: 92,
      power: 88,
      stealth: 40,
      intelligence: 70,
      topSpeedKmh: 125,
      maxWeightKg: 250,
      avgLifespanYears: 30,
    ),
    recordBadgeAr: 'أضخم كائن طار في تاريخ الأرض (11 متراً)',
    recordBadgeEn: 'Largest Flyer in History (11m)',
  ),
  Animal(
    id: 'mosasaurus',
    emoji: '🐊',
    nameAr: 'موساسورس (إمبراطور بحار الطباشيري)',
    nameEn: 'Mosasaurus',
    scientific: 'Mosasaurus hoffmannii',
    category: AnimalCategory.marine,
    habitatId: 'ocean',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.mesozoic,
    periodAr: 'نهاية العصر الطباشيري • قبل 70–66 مليون سنة',
    periodEn: 'Late Cretaceous • 70–66 MYA',
    closestRelativeId: 'komodo_dragon',
    relationNoteAr:
        'حقيقة علمية مذهلة: موساسورس لم يكن ديناصوراً بل سحلية حرشفية عملاقة تكيفت مع البحر، وأقرب أقربائه الأحياء اليوم هم تنين كومودو والورل الصحراوي والأفاعي!',
    relationNoteEn:
        'Not a dinosaur at all, Mosasaurus was a giant marine squamate lizard—its closest living relatives today are monitor lizards (Komodo dragon) and snakes!',
    extinctionCauseAr:
        'انهيار العوالق البحرية والشبكة الغذائية المحيطية عقب حجب ضوء الشمس بعد اصطدام كويكب تشيكشولوب قبل 66 مليون سنة.',
    extinctionCauseEn:
        'Starved when marine plankton ecosystems collapsed immediately after the 66 MYA asteroid impact.',
    dietAr: 'القروش، السلاحف البحرية العملاقة، الأمونيتات، الزواحف البحرية',
    dietEn: 'Sharks, giant sea turtles, plesiosaurs & ammonites',
    lifespanAr: 'يُقدّر 35 – 45 سنة',
    lifespanEn: 'Est. 35 – 45 years',
    sizeAr: '13 – 17 متراً',
    sizeEn: '13 – 17 m',
    weightAr: '10,000 – 15,000 كجم',
    weightEn: '10,000 – 15,000 kg',
    speedAr: '48 كم/س بذيله الهلالي كالقرش',
    speedEn: '48 km/h shark-tail propulsion',
    activityAr: 'المفترس الأعلى لمحيطات نهاية عصر الديناصورات',
    activityEn: 'Cretaceous Ocean Sovereign',
    descriptionAr:
        'الحاكم المطلق لمحيطات العصر الطباشيري المتأخر (وعُثر على حفريات أقربائه في جبل المقطم وصحاري مصر أيضاً!). كان يلد صغاره أحياء في عرض المحيط المفتوح.',
    descriptionEn:
        'Supreme ruler of Late Cretaceous oceans—bearing live young at sea and propelling its 15-ton body with a shark-like tail fluke.',
    factAr:
        'تماماً مثل الأفاعي الحديثة، كان موساسورس يمتلك صفّاً إضافياً ثانياً من الأسنان المعقوفة في سقف حلقه لمنع الفريسة الزلقة من الإفلات نهائياً عند البلع!',
    factEn:
        'Just like snakes, Mosasaurus possessed a terrifying second inner set of hooked teeth on the roof of its mouth to ratchet prey down its throat!',
    stats: AnimalStats(
      speed: 78,
      power: 99,
      stealth: 70,
      intelligence: 72,
      topSpeedKmh: 48,
      maxWeightKg: 15000,
      avgLifespanYears: 40,
    ),
  ),

  // ===================== 3. CENOZOIC & ICE AGE TITANS (66 MYA – 10,000 YA) =====================
  Animal(
    id: 'megalodon',
    emoji: '🦈',
    nameAr: 'الميغالودون (القرش الأعظم في التاريخ)',
    nameEn: 'Megalodon',
    scientific: 'Otodus megalodon',
    category: AnimalCategory.marine,
    habitatId: 'ocean',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.cenozoic,
    periodAr: 'الميوسيني والبليوسيني • قبل 23 – 3.6 مليون سنة',
    periodEn: 'Miocene–Pliocene • 23 – 3.6 MYA',
    closestRelativeId: 'great_white_shark',
    relationNoteAr:
        'أقرب نظير وقريب حي له في محيطاتنا اليوم هو القرش الأبيض الكبير وقرش الماكو؛ وقد ساهم ظهور القرش الأبيض والأوركا الرشيقة في منافسته على الفرائس!',
    relationNoteEn:
        'Shares the Lamniformes shark order with today\'s Great White and Mako sharks, reigning as an apex oceanic predator!',
    extinctionCauseAr:
        'تبريد المحيطات العالمية قبل 3.6 مليون سنة وهجرة الحيتان للمياه القطبية الباردة التي لم يتحملها الميغالودون، مع منافسة الأوركا والقرش الأبيض.',
    extinctionCauseEn:
        'Global ocean cooling ~3.6 MYA shifted whale prey into freezing polar seas beyond Megalodon\'s thermal range, alongside Orca competition.',
    dietAr: 'الحيتان البالينية والحيتان المسننة والفقمات العملاقة!',
    dietEn: 'Baleen whales, sperm whales & giant seals',
    lifespanAr: '80 – 100 سنة',
    lifespanEn: '80 – 100 years',
    sizeAr: '15 – 20 متراً (فكّه يتسع لوقوف إنسانين بداخله!)',
    sizeEn: '15 – 20 m (2.7 m wide jaws!)',
    weightAr: '45,000 – 60,000 كجم (60 طناً!)',
    weightEn: '45,000 – 60,000 kg',
    speedAr: '35 – 50 كم/س',
    speedEn: '35 – 50 km/h',
    activityAr: 'صياد الحيتان في المحيطات الدافئة عبر العالم',
    activityEn: 'Whale-Hunting Ocean Colossus',
    descriptionAr:
        'أضخم سمكة مفترسة وأقوى فكّ على كوكب الأرض في كل العصور! معنى اسمه "السنّ العملاقة"؛ حيث يصل طول السن الواحدة إلى 18 سم بحجم كف يد الإنسان المفتوحة.',
    descriptionEn:
        'Largest predatory shark that ever lived, armed with 276 serrated hand-sized teeth across 5 rows and jaws wide enough to swallow a small car.',
    factAr:
        'قدّر العلماء قوة عضّة الميغالودون بنحو **18 طناً (180,000 نيوتن)**—وهي أقوى عضّة لأي مخلوق عاش على كوكب الأرض عبر كل العصور (أقوى بـ 3 مرات من التي ريكس)!',
    factEn:
        'Delivering ~180,000 Newtons (18 tons!) of force, Megalodon possessed the single most powerful bite of ANY creature in Earth\'s 4.5-billion-year history!',
    stats: AnimalStats(
      speed: 74,
      power: 100,
      stealth: 75,
      intelligence: 78,
      topSpeedKmh: 45,
      maxWeightKg: 60000,
      avgLifespanYears: 90,
    ),
    recordBadgeAr: 'أقوى عضّة في تاريخ كوكب الأرض (18 طناً)',
    recordBadgeEn: 'Strongest Bite in Earth History',
    isSpotlight: true,
    superpower: SuperpowerKind.extremeTitan,
  ),
  Animal(
    id: 'titanoboa',
    emoji: '🐍',
    nameAr: 'تيتانوبوا (أفعى الأمازون العملاقة بطول حافلة)',
    nameEn: 'Titanoboa',
    scientific: 'Titanoboa cerrejonensis',
    category: AnimalCategory.reptile,
    habitatId: 'amazon',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.cenozoic,
    periodAr: 'الباليوسيني • قبل 60 مليون سنة (أمريكا الجنوبية)',
    periodEn: 'Paleocene • 60 MYA (Colombia)',
    closestRelativeId: 'green_anaconda',
    relationNoteAr:
        'تنتمي مباشرةً لنفس فصيلة الأفاعي العاصرة (`Boidae`) التي تضم الأناكوندا الخضراء اليوم، وتعيش بنفس الأسلوب البرمائي في مستنقعات أمريكا الجنوبية!',
    relationNoteEn:
        'Direct giant Paleocene relative of today\'s Green Anaconda within the boa family—hunting crocodile-relatives in tropical river swamps.',
    extinctionCauseAr:
        'انخفاض درجات الحرارة الاستوائية تدريجياً بعد الذروة الحرارية الباليوسينية؛ فالأفاعي ذوات الدم البارد تحتاج حرارة عالية جداً للحفاظ على هذا الحجم الأسطوري.',
    extinctionCauseEn:
        'Global cooling reduced tropical temperatures below the ~32°C metabolic minimum needed for a cold-blooded snake of 13-meter size.',
    dietAr: 'التماسيح العملاقة القديمة والأسماك الرئوية والسلاحف الضخمة',
    dietEn: 'Giant Paleocene crocodilians, lungfish & turtles',
    lifespanAr: 'يُقدّر 20 – 25 سنة',
    lifespanEn: 'Est. 20 – 25 years',
    sizeAr: '12.8 – 14 متراً (وسُمك جذعها يبلغ متراً كاملاً!)',
    sizeEn: '12.8 – 14.0 m long (1 m thick!)',
    weightAr: '1,100 – 1,250 كجم (أكثر من طن!)',
    weightEn: '1,100 – 1,250 kg',
    speedAr: '20 كم/س في الماء',
    speedEn: '20 km/h aquatic strike',
    activityAr: 'الوريث الأول للعرش بعد انقراض الديناصورات بـ 6 ملايين سنة',
    activityEn: 'Post-Dinosaur Rainforest Titan',
    descriptionAr:
        'أطول وأضخم وأثقل أفعى زحفت أو سبحت على وجه الكوكب في كل العصور! عُثر على حفرياتها في مناجم سيريجون بكولومبيا في أقدم غابة استوائية مطيرة معروفة.',
    descriptionEn:
        'The largest snake ever to exist—longer than a school bus and weighing over a ton in steamy post-dinosaur South American swamps.',
    factAr:
        'كانت قوة عصر عضلات تيتانوبوا تعادل تحمّل وزن جسر بروكلين المعدني فوق فريستها (400 رطل لكل بوصة مربعة)، وكانت غير سامة تماماً كالأناكوندا!',
    factEn:
        'Non-venomous like modern boas, its constriction squeezed prey with 400 PSI—equivalent to lying beneath 1.5 times the weight of the Brooklyn Bridge!',
    stats: AnimalStats(
      speed: 48,
      power: 99,
      stealth: 90,
      intelligence: 60,
      topSpeedKmh: 20,
      maxWeightKg: 1250,
      avgLifespanYears: 22,
    ),
    recordBadgeAr: 'أضخم أفعى في تاريخ الأرض (14 متراً)',
    recordBadgeEn: 'Largest Snake in History',
  ),
  Animal(
    id: 'woolly_mammoth',
    emoji: '🦣',
    nameAr: 'الماموث الصوفي (عملاق العصر الجليدي)',
    nameEn: 'Woolly Mammoth',
    scientific: 'Mammuthus primigenius',
    category: AnimalCategory.mammal,
    habitatId: 'polar',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.cenozoic,
    periodAr: 'العصر الجليدي • انقرض آخر قطيع قبل 4,000 سنة فقط!',
    periodEn: 'Ice Age • Last survived until 2000 BCE!',
    closestRelativeId: 'asian_elephant',
    relationNoteAr:
        'يتطابق الحمض النووي للماموث الصوفي بنسبة **99.6%** مع الفيل الآسيوي الحي اليوم—فهما أقرب لبعضهما جينياً حتى من قرابة الفيل الآسيوي بالفيل الأفريقي!',
    relationNoteEn:
        'Shares 99.6% of its DNA with the living Asian Elephant—making them closer cousins than Asian and African elephants are to each other!',
    extinctionCauseAr:
        'الاحترار السريع بنهاية العصر الجليدي الذي حوّل سهول التندرا العشبية إلى غابات ومستنقعات، مترافقاً مع صيد البشر القدامى، ثم التوالد الداخلي في آخر جزيرة منعزلة.',
    extinctionCauseEn:
        'Post-glacial climate warming shrank mammoth steppes alongside human hunting; the final isolated Wrangel Island herd perished ~4,000 years ago.',
    dietAr: 'عاشب (أعشاب السهوب الجليدية والأزهار القطبية والطحالب)',
    dietEn: 'Steppe grasses, sedges, tundra wildflowers',
    lifespanAr: '60 – 70 سنة',
    lifespanEn: '60 – 70 years',
    sizeAr: '3.0 – 3.7 متر ارتفاعاً (+ أنياب ملتوية بطول 4.2 متر!)',
    sizeEn: '3.0 – 3.7 m tall (4.2 m curved tusks)',
    weightAr: '5,500 – 8,000 كجم',
    weightEn: '5,500 – 8,000 kg',
    speedAr: '35 كم/س',
    speedEn: '35 km/h',
    activityAr: 'قطعان عائلية أمومية عبر سهول سيبيريا وأمريكا الشمالية',
    activityEn: 'Ice Age Steppe Matriarchy',
    descriptionAr:
        'رمز العصر الجليدي الخالد بمعطف صوفي كثيف يصل طول شعره إلى متر كامل، وأذنين صغيرتين لتجنب قضمة الصقيع، وأنياب حلزونية هائلة تجرف الثلج للوصول للعشب.',
    descriptionEn:
        'Icon of the Pleistocene Ice Age wrapped in meter-long shaggy fur, frost-proof tiny ears, and sweeping 4-meter snow-plowing tusks.',
    factAr:
        'مذهل: عندما كان المصريون القدماء يبنون أهرامات الجيزة العظيمة قبل 4,500 سنة، كان آخر قطيع حي من الماموث الصوفي لا يزال يمشي ويتنفس على جزيرة رانجل في المحيط المتجمد الشمالي!',
    factEn:
        'Mind-blowing timeline: Woolly mammoths were STILL alive on Siberia\'s Wrangel Island centuries AFTER the Great Pyramids of Giza were built in Egypt!',
    stats: AnimalStats(
      speed: 42,
      power: 98,
      stealth: 20,
      intelligence: 95,
      topSpeedKmh: 35,
      maxWeightKg: 8000,
      avgLifespanYears: 65,
    ),
    isSpotlight: true,
  ),
  Animal(
    id: 'smilodon',
    emoji: '🐅',
    nameAr: 'سميلودون (النمر سيفّي الأنياب)',
    nameEn: 'Smilodon (Saber-toothed Cat)',
    scientific: 'Smilodon populator',
    category: AnimalCategory.mammal,
    habitatId: 'savanna',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.cenozoic,
    periodAr: 'البلايستوسيني • انقرض قبل 10,000 سنة',
    periodEn: 'Pleistocene • Until 10,000 YA',
    closestRelativeId: 'lion',
    relationNoteAr:
        'ينتمي لفصيلة السنوريات (`Felidae`) كفرع شقيق للقطط الكبرى الحديثة كالأسد والنمر، وتشير جراحاته الملتئمة في الحفريات إلى أنه عاش في زمرات متعاونة كالأسود!',
    relationNoteEn:
        'A sister branch within Felidae alongside modern big cats; healed fossil bones suggest cooperative pride care much like African Lions!',
    extinctionCauseAr:
        'اختفاء العواشب العملاقة بطيئة الحركة (كالماموث والكسلان العملاق والبيسون القديم) مع تغير المناخ بنهاية العصر الجليدي؛ فأنيابه السيفية لم تكن مناسبة لصيد الغزلان السريعة الصغيرة.',
    extinctionCauseEn:
        'Vanished when Ice Age megafauna prey disappeared—its specialized 28 cm saber canines were poorly suited to catching small, fast deer.',
    dietAr: 'العواشب العملاقة في العصر الجليدي (البيسون، الجمال القديمة، الكسلان الأرضي)',
    dietEn: 'Ice Age bison, giant ground sloths & horses',
    lifespanAr: '12 – 15 سنة',
    lifespanEn: '12 – 15 years',
    sizeAr: '2.2 – 2.6 متر (ببنية عضلية كالدب!)',
    sizeEn: '2.2 – 2.6 m (bear-like muscular build)',
    weightAr: '250 – 400 كجم (أثقل بكثير من الأسد الحديث!)',
    weightEn: '250 – 400 kg',
    speedAr: '50 كم/س انقضاضاً من كمين',
    speedEn: '50 km/h ambush',
    activityAr: 'صياد كمائن يصارع الفريسة بذراعيه الجبارتين',
    activityEn: 'Saber-Fanged Ambush Grappler',
    descriptionAr:
        'أقوى قط مفترس في تاريخ الأمريكتين؛ لم يكن يطارد لمسافات طويلة بل يمتلك ذراعين أماميتين بقوة الدب لتثبيت الفريسة العملاقة قبل توجيه ضربة دقيقة بأنيابه البالغ طولها 28 سم!',
    descriptionEn:
        'Built like a muscular wrestler rather than a sprinter, pinning Ice Age giants with bear-strength forelimbs and 28 cm serrated saber canines.',
    factAr:
        'لحماية أنيابه الطويلة من الانكسار ضد العظام، كان فكّ سميلودون ينفتح بزاوية مذهلة تصل إلى **120 درجة** (مقابل 65 درجة فقط عند الأسد الحديث)!',
    factEn:
        'To clear its 28 cm fangs, Smilodon could unhinge its jaws to a jaw-dropping 120-degree gape—nearly twice as wide as a modern lion!',
    stats: AnimalStats(
      speed: 65,
      power: 98,
      stealth: 85,
      intelligence: 84,
      topSpeedKmh: 50,
      maxWeightKg: 400,
      avgLifespanYears: 14,
    ),
  ),
  Animal(
    id: 'megatherium',
    emoji: '🦥',
    nameAr: 'ميغاثيريوم (الكسلان الأرضي بحجم الفيل!)',
    nameEn: 'Megatherium (Giant Ground Sloth)',
    scientific: 'Megatherium americanum',
    category: AnimalCategory.mammal,
    habitatId: 'amazon',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.cenozoic,
    periodAr: 'العصر الجليدي • انقرض قبل 10,000 سنة',
    periodEn: 'Pleistocene • Until 10,000 YA',
    closestRelativeId: 'sloth',
    relationNoteAr:
        'تخيل أن حيوان الكسلان الصغير اللطيف البالغ وزنه 5 كجم والمعلق في أشجار الأمازون اليوم هو القريب المباشر لهذا العملاق الذي كان يزن 4 أطنان!',
    relationNoteEn:
        'Today\'s tiny 5 kg tree sloth hanging in the Amazon is the direct surviving cousin of this 4-ton elephant-sized titan!',
    extinctionCauseAr:
        'تغير الغطاء النباتي بنهاية العصر الجليدي ووصول الصيادين الأوائل بالرماح الحجرية إلى سهول أمريكا الجنوبية، حيث وجدت آثار ذبح بشرية على عظامه.',
    extinctionCauseEn:
        'Combination of Late Pleistocene savanna shifts and arrival of human hunters in South America (cut marks preserved on fossils).',
    dietAr: 'عاشب يقف على قائمتيه الخلفيتين ليقطف الأشجار العالية',
    dietEn: 'Tall trees, yucca, agaves & branches',
    lifespanAr: '35 – 45 سنة',
    lifespanEn: '35 – 45 years',
    sizeAr: '6 أمتار طولاً (يرتفع 4 أمتار عند الوقوف على قدميه!)',
    sizeEn: '6.0 m long (4 m standing upright!)',
    weightAr: '3,500 – 4,000 كجم (4 أطنان!)',
    weightEn: '3,500 – 4,000 kg',
    speedAr: '15 كم/س',
    speedEn: '15 km/h',
    activityAr: 'عاشب مدرّع تحت جلده بآلاف الحصوات العظمية!',
    activityEn: 'Bipedal Browsing Giant',
    descriptionAr:
        'واحد من أضخم الثدييات البرية في التاريخ؛ كان يسير على حواف أقدامه بسبب مخالبه العملاقة التي يصل طولها إلى 40 سم، ويقف منتصباً على ذيله وساقيه كبرج ضخم لشد الأشجار!',
    descriptionEn:
        'Elephant-sized ground sloth rearing 4 meters upright on its tripod tail to pull down tree branches with 40 cm claws.',
    factAr:
        'تحت جلده الكثيف كانت توجد "سترة مضادة للأنياب" طبيعية مكونة من آلاف العُقيدات العظمية الصغيرة (Osteoderms) جعلت افتراسه شبه مستحيل حتى على النمر سيفي الأنياب!',
    factEn:
        'Embedded inside its thick hide lay a natural chainmail vest of thousands of bony pebbles that deflected saber-tooth fangs!',
    stats: AnimalStats(
      speed: 25,
      power: 96,
      stealth: 15,
      intelligence: 60,
      topSpeedKmh: 15,
      maxWeightKg: 4000,
      avgLifespanYears: 40,
    ),
  ),
  Animal(
    id: 'titanis',
    emoji: '🐦',
    nameAr: 'تيتانيس (طائر الرعب المفترس)',
    nameEn: 'Titanis (Terror Bird)',
    scientific: 'Titanis walleri',
    category: AnimalCategory.bird,
    habitatId: 'savanna',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.cenozoic,
    periodAr: 'البليوسيني والبلايستوسيني المبكر • قبل 5 – 2 مليون سنة',
    periodEn: 'Pliocene • 5 – 2 MYA',
    closestRelativeId: 'secretary_bird',
    relationNoteAr:
        'أقرب قريب حي لطيور الرعب هو طائر السيريما في أمريكا الجنوبية، ويشبهه طائر الكاتب الأفريقي والنعامة في الركض السريع والافتراس الأرضي بالركل والمنقار!',
    relationNoteEn:
        'Closely related to South American seriemas and ecologically mirrored by African Secretarybirds and Cassowaries.',
    extinctionCauseAr:
        'تغير المناخ واتصال القارتين الأمريكيتين مما عرّضه لمنافسة شرسة مع القطط السيفية والذئاب الرهيبة على نفس الفرائس والأعشاش الأرضية.',
    extinctionCauseEn:
        'Climate shifts and fierce competition with saber-toothed cats and dire wolves after North and South America connected.',
    dietAr: 'آكل لحوم مفترس (الخيول القديمة الصغيرة واللاما والقوارض العملاقة)',
    dietEn: 'Early horses, llamas & armadillo kin',
    lifespanAr: '20 – 30 سنة',
    lifespanEn: '20 – 30 years',
    sizeAr: '2.2 – 2.5 متر ارتفاعاً',
    sizeEn: '2.2 – 2.5 m tall',
    weightAr: '150 كجم',
    weightEn: '150 kg',
    speedAr: '65 كم/س عدواً!',
    speedEn: '65 km/h sprint',
    activityAr: 'وريث الديناصورات اللاحمة الذي حكم أمريكا الجنوبية لملايين السنين',
    activityEn: 'Axe-Billed Apex Runner',
    descriptionAr:
        'بعد انقراض الديناصورات، تولّت هذه الطيور التي لا تطير عرش الافتراس الأعلى في أمريكا الجنوبية لملايين السنين؛ برأس بحجم رأس الحصان ومنقار معقوف كالفأس الحربية!',
    descriptionEn:
        'Flightless apex predator standing 2.5 meters tall with a horse-sized skull and an axe-like hooked beak driven downward like a pickaxe.',
    factAr:
        'عندما اتصلت أمريكا الجنوبية بالشمالية عبر برزخ بنما، كان تيتانيس المفترس الجنوبي العملاق الوحيد الذي هاجر شمالاً وغزا سهول فلوريدا وتكساس بنجاح!',
    factEn:
        'When the Americas connected, Titanis was the ONLY giant South American apex predator to march north and conquer Florida and Texas!',
    stats: AnimalStats(
      speed: 82,
      power: 88,
      stealth: 50,
      intelligence: 72,
      topSpeedKmh: 65,
      maxWeightKg: 150,
      avgLifespanYears: 25,
    ),
  ),
  Animal(
    id: 'irish_elk',
    emoji: '🦌',
    nameAr: 'الأيّل الأيرلندي العملاق (ميغالوسيروس)',
    nameEn: 'Irish Elk (Megaloceros)',
    scientific: 'Megaloceros giganteus',
    category: AnimalCategory.mammal,
    habitatId: 'temperate',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.cenozoic,
    periodAr: 'العصر الجليدي • انقرض قبل 7,700 سنة في سيبيريا',
    periodEn: 'Ice Age • Until 7,700 YA',
    closestRelativeId: 'moose',
    relationNoteAr:
        'ينتمي لعائلة الأيليات الحديثة كالموظ والأيّل الأسمر الأوروبي، حاملاً أعرض قرون عظمية نمت على رأس أي كائن ثديي في التاريخ!',
    relationNoteEn:
        'Cousin of modern Moose and Fallow Deer, growing the widest antlers of any deer species in history.',
    extinctionCauseAr:
        'تقلص المروج المفتوحة الغنية بالكالسيوم والفوسفور بنهاية العصر الجليدي ونمو الغابات الكثيفة، مما صعّب عليه إعادة إنبات قرونه البالغ وزنها 40 كجم كل عام!',
    extinctionCauseEn:
        'Shrinking mineral-rich grasslands after the Ice Age made regrowing 40 kg of solid bone antlers every single spring unsustainable.',
    dietAr: 'أعشاب السهول الغنية بالمعادن والصفصاف',
    dietEn: 'Mineral-rich grasses & willow shoots',
    lifespanAr: '15 – 20 سنة',
    lifespanEn: '15 – 20 years',
    sizeAr: '2.1 متر عند الكتف (+ قرون بعرض **3.65 متر**!)',
    sizeEn: '2.1 m tall (3.65 m antler span!)',
    weightAr: '550 – 700 كجم',
    weightEn: '550 – 700 kg',
    speedAr: '55 كم/س',
    speedEn: '55 km/h',
    activityAr: 'ملك السهول الأوروبية والسيبيرية في رسوم الكهوف القديمة',
    activityEn: 'Crown Monarch of Ice Age Plains',
    descriptionAr:
        'أفخم الأيائل التي مشت على الأرض؛ كانت قرونه العريضة تمتد من الطرف للطرف لمسافة 3.65 متر (أعرض من سيارة!) ويسقطها ويعيد إنباتها بالكامل في غضون أشهر قليلة كل سنة!',
    descriptionEn:
        'Crowned with 3.65-meter antlers weighing 40 kg—shed and regrown from scratch every single year in a feat of biological bone growth.',
    factAr:
        'على عكس اسمه الشائع لم يكن مقصوراً على أيرلندا، بل امتد من المحيط الأطلسي إلى سيبيريا، ولكن مستنقعات الخُثّ الأيرلندية حفظت مئات الهياكل الكاملة له بحالة مذهلة!',
    factEn:
        'Roaming from Ireland to Siberia, Ireland\'s oxygen-free peat bogs preserved hundreds of complete skeletons in museum-grade condition!',
    stats: AnimalStats(
      speed: 70,
      power: 86,
      stealth: 30,
      intelligence: 68,
      topSpeedKmh: 55,
      maxWeightKg: 700,
      avgLifespanYears: 18,
    ),
  ),

  // ===================== 4. MODERN HUMAN-ERA EXTINCTIONS (LAST 500 YEARS) =====================
  Animal(
    id: 'dodo',
    emoji: '🦤',
    nameAr: 'طائر الدودو (أيقونة الانقراض الحديث)',
    nameEn: 'Dodo',
    scientific: 'Raphus cucullatus',
    category: AnimalCategory.bird,
    habitatId: 'asia',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.recentExtinct,
    periodAr: 'انقرض حوالي عام **1681 م** (جزيرة موريشيوس - المحيط الهندي)',
    periodEn: 'Extinct ~1681 CE (Mauritius Island)',
    closestRelativeId: 'kakapo',
    relationNoteAr:
        'ينتمي علمياً لفصيلة الحمام واليمام (قريبه الأقرب هو حمام نيكوبار)، ويتشارك مصير الطيور الجزرية عديمة الطيران مع ببغاء الكاكابو النيوزيلندي الذي أنقذه العلماء بأعجوبة!',
    relationNoteEn:
        'Actually a giant flightless pigeon cousin to the Nicobar pigeon—sharing the fragile island vulnerability of New Zealand\'s Kākāpō.',
    extinctionCauseAr:
        'عاش ملايين السنين في جزيرة معزولة بلا أي مفترسات فلم يكن يخاف البشر، فانقرض خلال أقل من 90 سنة من وصول السفن بسبب الصيد وإدخال الفئران والخنازير التي التهمت بيضه الأرضي!',
    extinctionCauseEn:
        'Evolving without predators made it completely fearless—wiped out within 90 years of human arrival by sailors and introduced rats/pigs eating its single ground egg.',
    dietAr: 'الفواكه المتساقطة، البذور الصلبة، الجوز، الجذور',
    dietEn: 'Fallen island fruits, seeds, nuts & bulbs',
    lifespanAr: '20 – 30 سنة',
    lifespanEn: '20 – 30 years',
    sizeAr: '1 متر ارتفاعاً',
    sizeEn: '1.0 m tall',
    weightAr: '13 – 18 كجم',
    weightEn: '13 – 18 kg',
    speedAr: '24 كم/س جرياً في الغابة',
    speedEn: '24 km/h forest runner',
    activityAr: 'طائر أرضي مسالم وذكي (على عكس السمعة الظالمة!)',
    activityEn: 'Fearless Island Forest Bird',
    descriptionAr:
        'الكائن الذي أيقظ البشرية لأول مرة على حقيقة أن الإنسان قادر على محو نوع كامل من الوجود إلى الأبد! لم يكن غبياً أو سميناً كما رسمته اللوحات المبالغ فيها، بل طائراً غابياً قوي الساقين.',
    descriptionEn:
        'The tragic symbol that first taught humanity that human actions can erase an entire species forever—in reality an agile, large-brained forest bird.',
    factAr:
        'أثبت فحص الأشعة المقطعية لجمجمة الدودو أن حجم دماغه كان كبيراً تماماً مثل الحمام الذكي وببصلة شمية ضخمة، وإنما شجاعته وعدم خوفه الفطري في جزيرته الآمنة هما ما أوديا بحياته!',
    factEn:
        'CT scans of Dodo skulls proved it was smart with a keen sense of smell—its tragic "flaw" was simply having zero fear on a predator-free paradise island!',
    stats: AnimalStats(
      speed: 35,
      power: 35,
      stealth: 20,
      intelligence: 68,
      topSpeedKmh: 24,
      maxWeightKg: 18,
      avgLifespanYears: 25,
    ),
  ),
  Animal(
    id: 'thylacine',
    emoji: '🐕',
    nameAr: 'النمر التسماني الجرابي (ثايلاسين)',
    nameEn: 'Thylacine (Tasmanian Tiger)',
    scientific: 'Thylacinus cynocephalus',
    category: AnimalCategory.mammal,
    habitatId: 'australia',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.recentExtinct,
    periodAr: 'مات آخر فرد منه ("بنجامين") في **7 سبتمبر 1936 م**!',
    periodEn: 'Extinct Sept 7, 1936 (Hobart Zoo, Tasmania)',
    closestRelativeId: 'tasmanian_devil',
    relationNoteAr:
        'أقرب نظير حيّ له اليوم تصنيفياً هو شيطان تسمانيا الجرابي! ورغم شكله الشبيه بالذئب وخطوط ظهره كالنمر، كان يحمل صغاره داخل جراب بطني كالكنغر في بديع خلق مذهل!',
    relationNoteEn:
        'Closest living taxonomic match is the Tasmanian Devil—resembling a striped wolf while raising young in a protective marsupial pouch!',
    extinctionCauseAr:
        'مأساة بشرية مؤلمة: رصدت السلطات الاستعمارية مكافآت مالية لقتله بحجة افتراس الأغنام (وهو اتهام بالغت فيه المزارع)، فقُتل الآلاف منه ولم يصدر قانون حمايته إلا قبل موت آخر فرد بـ 59 يوماً فقط!',
    extinctionCauseEn:
        'Hunted to oblivion under government sheep-bounty programs; tragic legal protection was finally passed just 59 days before the last survivor died alone in 1936.',
    dietAr: 'الولب الصغير، الطيور الأرضية، القوارض الجرابية',
    dietEn: 'Wallabies, small marsupials & ground birds',
    lifespanAr: '8 – 12 سنة',
    lifespanEn: '8 – 12 years',
    sizeAr: '1.5 – 1.8 متر شاملة الذيل الصلب',
    sizeEn: '1.5 – 1.8 m with stiff tail',
    weightAr: '20 – 30 كجم',
    weightEn: '20 – 30 kg',
    speedAr: '40 كم/س',
    speedEn: '40 km/h',
    activityAr: 'ليلي وشفقّي خجول لم يهاجم البشر قط',
    activityEn: 'Nocturnal Pouched Apex Hunter',
    descriptionAr:
        'أكبر جرابي لاحم في العصر الحديث؛ جمع بين جسم الكلب، وخطوط النمر السوداء على الظهر، وذيل الكنغر الصلب، وجراب بطني لدى كلٍّ من الإناث والذكور!',
    descriptionEn:
        'Hauntingly filmed in black-and-white newsreels before its 1936 extinction—a shy marsupial wolf striped across its lower back.',
    factAr:
        'تحتفي أستراليا يوم **7 سبتمبر** من كل عام بـ "اليوم الوطني للأنواع المهددة بالانقراض" إحياءً لذكرى الليلة الباردة عام 1936 التي مات فيها آخر نمر تسماني على وجه الأرض!',
    factEn:
        'Australia commemorates National Threatened Species Day every September 7th—the exact date the last known Thylacine died in 1936!',
    stats: AnimalStats(
      speed: 62,
      power: 70,
      stealth: 78,
      intelligence: 76,
      topSpeedKmh: 40,
      maxWeightKg: 30,
      avgLifespanYears: 10,
    ),
    isSpotlight: true,
  ),
  Animal(
    id: 'stellers_sea_cow',
    emoji: '🦭',
    nameAr: 'بقر بحر ستيلر العملاق',
    nameEn: 'Steller\'s Sea Cow',
    scientific: 'Hydrodamalis gigas',
    category: AnimalCategory.marine,
    habitatId: 'polar',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.recentExtinct,
    periodAr: 'اكتُشف 1741 م وانقرض **1768 م** (خلال 27 سنة فقط!)',
    periodEn: 'Extinct 1768 CE (27 years after discovery!)',
    closestRelativeId: 'walrus',
    relationNoteAr:
        'ينتمي لرتبة الخيلانيات (أطوم البحر وخروف البحر)، وشارك حيوان الفظ وقضاعة البحر مياه بحر بيرينغ المتجمدة معتمداً على غابات عشب البحر.',
    relationNoteEn:
        'A colossal polar sirenian cousin to modern dugongs and manatees that shared Bering Sea kelp forests with Sea Otters and Walruses.',
    extinctionCauseAr:
        'أسرع انقراض ثديي بحري موثق بعد اكتشافه العلمي (27 عاماً فقط!)؛ بسبب صيد تجار الفراء المفرط له وللقضاعات البحرية التي كانت تحمي غابات عشب البحر من قنافذ البحر!',
    extinctionCauseEn:
        'Wiped out in just 27 years after Europeans found it—hunted relentlessly while fur-hunters also killed sea otters, causing sea urchins to devour its kelp food!',
    dietAr: 'عاشب مسالم (غابات عشب البحر الكيلب في المياه الباردة)',
    dietEn: 'Subarctic kelp forests & marine algae',
    lifespanAr: '50 – 80 سنة',
    lifespanEn: '50 – 80 years',
    sizeAr: '8 – 9 أمتار (أكبر من الحوت القاتل الأوركا!)',
    sizeEn: '8 – 9 m long',
    weightAr: '8,000 – 10,000 كجم (10 أطنان!)',
    weightEn: '8,000 – 10,000 kg',
    speedAr: '12 كم/س يطفو بهدوء عند السطح',
    speedEn: '12 km/h buoyant browser',
    activityAr: 'عائلات مخلصة تحاول إنقاذ المصاب من أفرادها!',
    activityEn: 'Devoted Monogamous Kelp Giant',
    descriptionAr:
        'عملاق بحري وديع مسالم بطول 9 أمتار وجلد سميك كقشرة شجر البلوط يحميه من صخور الجليد، لم يكن يستطيع الغوص بالكامل لفرط طفوه فكان يرعى بهدوء عند السطح.',
    descriptionEn:
        'Gentle 10-ton giant of the Bering Sea with bark-thick skin—so buoyant it floated peacefully along rocky kelp shores.',
    factAr:
        'سجّل عالم الطبيعة جورج ستيلر بمشاعر حزينة أن هذه الكائنات كانت شديدة الوفاء لدرجة أنه إذا أُصيب أحدها، تجمّع باقي القطيع حوله محاولين سحب الحراب عنه وإنقاذه بدل الهرب!',
    factEn:
        'Naturalist Georg Steller recorded that their family bonds were so loyal the entire herd would gather around an injured mate trying to rescue it rather than flee!',
    stats: AnimalStats(
      speed: 20,
      power: 75,
      stealth: 15,
      intelligence: 78,
      topSpeedKmh: 12,
      maxWeightKg: 10000,
      avgLifespanYears: 65,
    ),
  ),
  Animal(
    id: 'passenger_pigeon',
    emoji: '🕊️',
    nameAr: 'حمامة الركّاب المهاجرة (المليارات التي اختفت)',
    nameEn: 'Passenger Pigeon',
    scientific: 'Ectopistes migratorius',
    category: AnimalCategory.bird,
    habitatId: 'temperate',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.recentExtinct,
    periodAr: 'ماتت آخر حمامة ("مارثا") في **1 سبتمبر 1914 م**',
    periodEn: 'Extinct Sept 1, 1914 ("Martha")',
    closestRelativeId: 'arctic_tern',
    relationNoteAr:
        'تذكّرنا أسراب الطيور المهاجرة اليوم كالخرشنة القطبية بأن وفرة العدد وحدها لا تحمي أي كائن إذا دُمّرت غابات تعشيشه وتعرّض للصيد التجاري الصناعي!',
    relationNoteEn:
        'Serves as the ultimate warning for modern migratory birds: going from 5 billion birds to zero in a single human lifetime.',
    extinctionCauseAr:
        'الصيد التجاري الصناعي بالبنادق والشباك بعد مدّ السكك الحديدية والتلغراف، وقطع غابات البلوط والزان الكبرى، مع كونها لا تتكاثر بنجاح إلا ضمن مستعمرات ضخمة.',
    extinctionCauseEn:
        'Industrial telegraph-guided commercial netting/shooting and clearing of eastern oak-beech forests collapsed its massive colonial breeding threshold.',
    dietAr: 'ثمار البلوط والزان والكستناء والتوت البري',
    dietEn: 'Acorns, beechnuts, chestnuts & berries',
    lifespanAr: '15 سنة',
    lifespanEn: '15 years',
    sizeAr: '39 – 41 سم',
    sizeEn: '39 – 41 cm',
    weightAr: '300 جرام',
    weightEn: '0.3 kg',
    speedAr: '100 كم/س طيراناً جماعياً خاطفاً!',
    speedEn: '100 km/h flock flight!',
    activityAr: 'كانت أسرابها تحجب نور الشمس لثلاثة أيام متواصلة!',
    activityEn: 'Billion-Bird Sky Phenomenon',
    descriptionAr:
        'أكثر الطيور عدداً على وجه الكرة الأرضية في القرن التاسع عشر بما يتراوح بين **3 إلى 5 مليارات طائر**! ومع ذلك انتقلت من المليارات إلى الصفر المطلق خلال 50 عاماً فقط!',
    descriptionEn:
        'Once the most abundant bird on Planet Earth—numbering up to 5 billion individuals whose flocks darkened the noon sky for days on end.',
    factAr:
        'وثّق علماء الطبيعة عام 1866 سرباً واحداً في سماء كندا بلغ عرضه كيلومترين وطوله 500 كيلومتر واستغرق مروره فوق نقطة واحدة 14 ساعة متواصلة!',
    factEn:
        'In 1866, one single flock over Ontario measured 1.5 km wide and 500 km long—taking 14 straight hours to pass overhead!',
    stats: AnimalStats(
      speed: 88,
      power: 22,
      stealth: 30,
      intelligence: 65,
      topSpeedKmh: 100,
      maxWeightKg: 0.34,
      avgLifespanYears: 15,
    ),
  ),
  Animal(
    id: 'quagga',
    emoji: '🦓',
    nameAr: 'حمار الكواغا الأفريقي (نصف الوحشي ونصف الحصان!)',
    nameEn: 'Quagga',
    scientific: 'Equus quagga quagga',
    category: AnimalCategory.mammal,
    habitatId: 'savanna',
    conservation: ConservationStatus.ex,
    era: GeologicalEra.recentExtinct,
    periodAr: 'انقرض في **12 أغسطس 1883 م** (جنوب أفريقيا)',
    periodEn: 'Extinct Aug 12, 1883 (South Africa)',
    closestRelativeId: 'zebra',
    relationNoteAr:
        'أول حيوان منقرض في العالم يُستخرج حمضه النووي بنجاح عام 1984، وتبيّن أنه سلالة جنوبية من الحمار الوحشي السهلي (`Plains Zebra`) وليس نوعاً منفصلاً!',
    relationNoteEn:
        'The very first extinct animal ever to have its DNA sequenced (1984)—revealing it was a subspecies of the living Plains Zebra!',
    extinctionCauseAr:
        'الصيد المكثف من المستوطنين لجلوده الفريدة ومنافسته لماشية المزارع على مراعي سهول الكارو في جنوب أفريقيا.',
    extinctionCauseEn:
        'Hunted to extinction across South Africa\'s Karoo plains for hides and grazing land competition.',
    dietAr: 'أعشاب وشجيرات السهول الجنوبية',
    dietEn: 'Karoo grasses & low shrubs',
    lifespanAr: '20 – 25 سنة',
    lifespanEn: '20 – 25 years',
    sizeAr: '2.5 متر طولاً',
    sizeEn: '2.5 m long',
    weightAr: '250 – 320 كجم',
    weightEn: '250 – 320 kg',
    speedAr: '64 كم/س',
    speedEn: '64 km/h',
    activityAr: 'نهاري في قطعان مشتركة مع النعام والظباء',
    activityEn: 'Half-Striped Savanna Runner',
    descriptionAr:
        'كائن ساحر يبدو نصفه الأمامي كحمار وحشي مخطط بالأبيض والأسود، ثم تتلاشى الخطوط تدريجياً في منتصف الجسد ليصبح نصفه الخلفي بنيّاً ذهبياً كالحصان العربي الأصيل!',
    descriptionEn:
        'Strikingly patterned zebra striped boldly on its head and neck while fading seamlessly into warm chestnut horse-brown hindquarters.',
    factAr:
        'بفضل تقارب جيناته مع الحمار الوحشي السهلي، أطلق العلماء في جنوب أفريقيا "مشروع الكواغا" عبر الانتقاء الطبيعي لجمهور الحمير الوحشية ذات الخطوط المخففة لاستعادة مظهره البيئي!',
    factEn:
        'Because its genes still survive scattered inside living Plains Zebras, South Africa\'s Quagga Project selectively bred zebras bearing its exact half-striped coat!',
    stats: AnimalStats(
      speed: 72,
      power: 62,
      stealth: 60,
      intelligence: 70,
      topSpeedKmh: 64,
      maxWeightKg: 320,
      avgLifespanYears: 22,
    ),
  ),
];

