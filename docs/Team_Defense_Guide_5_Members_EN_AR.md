# Team Defense & Presentation Guide (5 Members)
# دليل المناقشة وتوزيع الأدوار للفريق (5 أعضاء) — مشروع «مَخلوق»

> **الهدف من الملف ده:** إن كل عضو في التيم (حتى لو مش تخصصه Flutter) يدخل قدام د. سارة فاهم دوره بالظبط، عارف الملفات اللي تخصه، وعارف يرد على أي سؤال بثقة في أقل من 30 ثانية!

---

## 1. The 4-Minute Pitch & Live Demo Script | سيناريو العرض قدام د. سارة (4 دقائق)

### Opening Pitch (Member 1 — 45 Seconds)
- **EN:** *"Good morning Dr. Sara. Our project is **Makhlooq**, a bilingual (Arabic/English), offline-first wildlife encyclopedia built with Flutter for both Android and Windows from a single codebase. We solved three common problems in educational wildlife apps: poor Arabic RTL support, crashing without internet, and unsafe/unfiltered online search results."*
- **AR:** *«صباح الخير يا دكتورة سارة. مشروعنا اسمه **مَخلوق**، وهو موسوعة تفاعلية للحياة البرية باللغتين العربية والإنجليزية مبنية بـ Flutter وتشتغل على Android وWindows من نفس الكود. حلينا فيه 3 مشاكل أساسية: ضعف دعم العربي والـ RTL، التوقف الكامل بدون إنترنت، وعشوائية البحث الأونلاين اللي ممكن يطلع نتائج غير علمية أو غير ملائمة.»*

### Live Demo Flow (3 Minutes — Ordered for Maximum Impact)
1. **Splash + Theme + Language (Member 1):** Open the app → tap Splash → toggle Arabic/English (`RTL ↔ LTR`) and Dark Basalt / Light Parchment theme live.
2. **Explore & Atlas (Member 2 & 3):** Scroll Spotlight carousel → open a Taxonomic Division → switch to **Atlas** tab → open one Biome (e.g., Red Sea or Savanna).
3. **Animal Detail & World Map (Member 4):** Open an animal (e.g., Great White Shark or Lion) → show the 2 clean detail tabs (Dossier & 5-Axis Radar Chart, Conservation Stewardship & Field Notes) → switch to **World Map** & **IUCN Red List**.
4. **Favorites + Local Field Notes + Restricted Online API (Member 5):** Save a favorite + write a personal Field Note → show **Passport/Favorites** tab → open **Live Planet Explorer** → select **Sharks & Rays** in Dropdown 1 and show how Dropdown 2 & Quick Chips dynamically filter to sharks only, proving REST API + JSON + Family-Safe Restriction!

---

## 2. Exact Role Split for the 5 Team Members | توزيع الأدوار بالملفات (5 أعضاء)

### 👤 Member 1: Architecture, UI Shell, Theming & Localization
**الهيكل العام، التجاوب، الثيم، ودعم العربي والإنجليزي**
- **Owned Files / الملفات الخاصة بك:**
  - `lib/main.dart`
  - `lib/theme/app_theme.dart`
  - `lib/screens/splash_screen.dart`
  - `lib/screens/home_shell.dart`
- **What to Explain (EN & AR):**
  - **EN:** Explain how `MaterialApp` binds `locale` (`ar`/`en`) with `flutter_localizations` for automatic RTL/LTR mirroring, and how `AppTheme.buildTheme` switches between two full color palettes (`obsidianBasalt` dark & `archivalParchment` light) using the bundled `Cairo` font. Explain how `HomeShell` uses `MediaQuery.sizeOf(context).width >= 900` to switch seamlessly between a mobile floating Bottom Navigation Bar and a desktop `NavigationRail` + `IndexedStack` (which keeps tab scroll positions alive!).
  - **AR:** اشرح إن `main.dart` بيربط اللغة بـ `flutter_localizations` فيقلب التطبيق كله `RTL` تلقائياً، وإن `AppTheme` بيبدل بين ثيمين كاملين بخط `Cairo`. وفي `HomeShell` بنقيس عرض الشاشة (`>= 900px`): لو موبايل نعرض شريط سفلي، ولو لابتوب نعرض شريط جانبي مع `IndexedStack` عشان ما يعيدش بناء الشاشات لما تتنقل بين التبويبات.

---

### 👤 Member 2: Data Modeling, Offline Repository & Taxonomy Engine
**نماذج البيانات، قاعدة البيانات الأوفلاين (200 كائن)، ومحرك التصنيف**
- **Owned Files / الملفات الخاصة بك:**
  - `lib/models/wildlife_models.dart`
  - `lib/data/wildlife_repository.dart`
  - `lib/data/habitats_data.dart`
  - `lib/data/taxonomy_engine.dart`
  - `lib/data/animals_part1.dart` .. `animals_v5_expansion.dart`
- **What to Explain (EN & AR):**
  - **EN:** Explain the immutable data model design (`Animal`, `Habitat`, `AnimalStats`) and strong typing using Dart `enum`s (`AppLang`, `AnimalCategory`, `ConservationStatus`) with extension methods (`.label(lang)`, `.color`, `.icon`) so UI stays clean. Explain the **Repository Pattern** (`WildlifeRepository`): centralizes all 200 species and 11 habitats with helper queries (`byCategory`, `byHabitat`, `animalById`) and local asset paths (`assets/images/animals/`) so the app works 100% offline.
  - **AR:** اشرح إننا فصلنا البيانات تماماً عن الشاشات باستخدام **Repository Pattern**. عرفنا نماذج ثابتة (`Animal`, `Habitat`) واستخدمنا `Enums` مع `Extensions` عشان كل تصنيف أو حالة انقراض يرجع لونه وأيقونته واسمه عربي/إنجليزي بسطر واحد. وكل الـ 200 كائن وصورهم محفوظين محلياً في `assets/` عشان سرعة العرض والعمل بدون إنترنت.

---

### 👤 Member 3: Explore, Atlas, Habitats & Reusable UI Widgets
**شاشة الاستكشاف، الأطلس، البيئات الطبيعية، والمكونات المشتركة**
- **Owned Files / الملفات الخاصة بك:**
  - `lib/screens/explore_screen.dart`
  - `lib/screens/atlas_screen.dart`
  - `lib/screens/habitat_detail_screen.dart`
  - `lib/widgets/wildlife_widgets.dart`
- **What to Explain (EN & AR):**
  - **EN:** Explain how `ExploreScreen` uses `CustomScrollView` with `SliverToBoxAdapter` and `PageView` for smooth scrolling without nested scroll conflicts, plus `showModalBottomSheet` with `DraggableScrollableSheet` for category browsing. Explain how `AtlasScreen` and `HabitatDetailScreen` use responsive `GridView.builder` (`SliverGridDelegateWithMaxCrossAxisExtent`) so card columns automatically adapt to any screen width, and `Hero` transitions for smooth navigation into detail pages.
  - **AR:** اشرح إن شاشة الاستكشاف مبنية بـ `CustomScrollView` و`Slivers` عشان السكرول يبقى ناعم، مع `PageView` للكائنات المميزة و`DraggableScrollableSheet` لعرض التصنيفات. وفي الأطلس والبيئات استخدمنا `GridView.builder` مع `MaxCrossAxisExtent` عشان عدد الأعمدة يتضبط تلقائياً على أي حجم شاشة، مع `Hero` animation سلس عند فتح الكائن.

---

### 👤 Member 4: Animal Dossier, World Map & IUCN Conservation Observatory
**ملف الكائن العلمي، خريطة العالم، والقائمة الحمراء للانقراض**
- **Owned Files / الملفات الخاصة بك:**
  - `lib/screens/animal_detail_screen.dart`
  - `lib/screens/world_map_screen.dart`
  - `lib/screens/red_list_screen.dart`
  - `lib/widgets/scale_and_radar_charts.dart`
  - `lib/widgets/deep_knowledge_drawer.dart`
- **What to Explain (EN & AR):**
  - **EN:** Explain how `AnimalDetailScreen` organizes scientific data cleanly into 2 focused sub-tabs (Overview & 5-Axis Radar, Conservation & Field Notes) to keep the UI uncluttered. Highlight custom vector drawing using Flutter's `CustomPainter` (`WildlifeRadarChart`) instead of heavy chart packages. Explain how `WorldMapScreen` visualizes biogeographic zones and `RedListScreen` filters species by `ConservationStatus` (`CR`, `EN`, `VU`).
  - **AR:** اشرح إن ملف الكائن مقسم لتبويبين منظمين (الملف والرادار + التهديد والحماية وملاحظات الميدان) عشان الصفحة تبقى خفيفة وواضحة، واستخدمنا `CustomPainter` لرسم مخطط الرادار الخماسي بشكل برمجي خفيف بدون مكتبات خارجية. وكمان اشرح خريطة التوزيع الجغرافي ومرصد `IUCN` لتصنيف الكائنات المهددة بالانقراض.

---

### 👤 Member 5: State Management, Local Storage, REST APIs & Automated Testing
**إدارة الحالة، الحفظ المحلي، ربط الـ APIs الأونلاين، والاختبارات**
- **Owned Files / الملفات الخاصة بك:**
  - `lib/state/app_controller.dart` & `lib/state/local_store_io.dart`
  - `lib/screens/favorites_screen.dart`
  - `lib/services/live_wildlife_service.dart`
  - `lib/screens/live_planet_explorer_screen.dart`
  - `test/widget_test.dart`
- **What to Explain (EN & AR):**
  - **EN:** Explain **State Management**: `AppController extends ChangeNotifier` holds reactive state (language, theme, favorites, mastered species, field notes, current tab) and exposes it across the widget tree via `AppScope extends InheritedNotifier`, persisting JSON locally through `local_store_io.dart`. Explain **REST API Integration**: `LiveWildlifeService` uses persistent `HttpClient` with retry, caching, `Utf8Decoder(allowMalformed: true)`, and **two dynamic cascading dropdowns** locked to Kingdom Animalia (`taxon_id=1` in iNaturalist, `kingdomKey=1` in GBIF) plus a family-safe filter and offline fallback. Finally, show `widget_test.dart` proving zero overflows and data integrity.
  - **AR:** اشرح إدارة الحالة: عندنا `AppController` بيورث من `ChangeNotifier` وبيوصل لكل الشاشات عن طريق `AppScope` (`InheritedNotifier`)، وأي تغيير في اللغة أو الثيم أو المفضلة أو الملاحظات بيتحفظ فوراً كـ JSON محلي في `local_store_io.dart`. واشرح طبقة الـ API في `LiveWildlifeService`: اتصال `HttpClient` مع كاش وإعادة محاولة وتقييد كامل بقائمتين منسدلتين مترابطتين ديناميكياً (تختار التصنيف فوق فالقائمة التانية تفلتر الكائنات التابعة له بس) مع حماية من النصوص غير اللائقة وبديل أوفلاين. واختم بالاختبارات التلقائية في `widget_test.dart`.

---

## 3. Top 15 Expected Questions from Dr. Sara (with Ready Answers)
## أشهر 15 سؤال متوقع من الدكتورة وإجاباتهم الجاهزة

1. **Q: Why did you use `ChangeNotifier` + `InheritedNotifier` instead of Provider / BLoC?**
   - **EN:** It is Flutter's official built-in reactive primitive with zero external package bloat, easy for all 5 team members to trace, and sufficient for our clean single-controller state (`AppController`).
   - **AR:** دي أداة Flutter الرسمية المدمجة بدون مكتبات إضافية، سريعة وسهلة الفهم لكل الفريق، ومناسبة جداً لحجم حالة التطبيق عندنا.

2. **Q: How does the app preserve scroll position when switching between the 4 tabs?**
   - **EN:** `HomeShell` wraps the 4 tab screens inside an `IndexedStack`, keeping each tab's widget state mounted in memory.
   - **AR:** استخدمنا `IndexedStack` في `HomeShell` فبيحافظ على حالة كل تبويب ومكان السكرول لما نتنقل بين التبويبات.

3. **Q: How does the app support both Arabic (RTL) and English (LTR)?**
   - **EN:** `MaterialApp` receives `locale: controller.lang.locale` plus `GlobalMaterialLocalizations` & `GlobalWidgetsLocalizations`, which automatically flips all directional widgets (`EdgeInsetsDirectional`, `Row`, `NavigationRail`), while every model uses `.tr(ar, en)`.
   - **AR:** بنمرر الـ `locale` لـ `MaterialApp` مع `flutter_localizations` فـ Flutter بيقلب الاتجاه تلقائياً، وكل النصوص في الموديلات متخزنة عربي وإنجليزي بدالة `lang.tr(ar, en)`.

4. **Q: How is the app responsive across Android Mobile and Windows Desktop?**
   - **EN:** We check `MediaQuery.sizeOf(context).width >= 900` in `HomeShell` (switching Bottom Nav ↔ NavigationRail) and use `SliverGridDelegateWithMaxCrossAxisExtent` in grids so column counts adapt automatically.
   - **AR:** بنفحص عرض الشاشة (`>= 900px`) للتبديل بين الشريط السفلي والجانبي، وفي الشبكات بنستخدم `MaxCrossAxisExtent` عشان عدد الأعمدة يتغير تلقائياً حسب الشاشة.

5. **Q: Where is user data stored? Does it survive app restarts?**
   - **EN:** Yes! `AppController._persist()` serializes favorites, language, theme, studied species, and field notes into a local JSON file via `local_store_io.dart`, loaded asynchronously in `main()` before `runApp`.
   - **AR:** أيوه، كل بيانات المستخدم (المفضلة، الملاحظات، اللغة، الثيم) بتتحفظ محلياً في ملف JSON عبر `local_store_io.dart` وبتتحمل أول ما التطبيق يفتح في `main.dart`.

6. **Q: Why did you build it Offline-First instead of fetching all 200 species from Firebase/API?**
   - **EN:** Educational apps need instant access in classrooms/field trips without internet. Keeping 200 core species offline guarantees zero downtime, while the Live Planet Explorer extends coverage to 1.5M+ species online.
   - **AR:** عشان التطبيق يشتغل بسرعة وبدون انقطاع في أي مكان حتى لو مفيش نت، مع وجود شاشة «الكوكب الحي» لجلب باقي الـ 1.5 مليون نوع أونلاين عند توفر الإنترنت.

7. **Q: Which REST APIs do you integrate and how do you parse JSON?**
   - **EN:** We integrate `iNaturalist v1`, `GBIF v1`, and `Wikimedia Commons` using Dart's `HttpClient`, `jsonDecode`, and strongly-typed model classes (`LiveSpeciesResult`, `LiveSighting`, `WildlifeAudioTrack`).
   - **AR:** رابطين مع `iNaturalist` و`GBIF` و`Wikimedia` باستخدام `HttpClient` و`jsonDecode` وبنحول الـ JSON لموديلات Dart واضحة (`LiveSpeciesResult`، `LiveSighting`).

8. **Q: How do you prevent inappropriate or non-animal search results in the online search?**
   - **EN:** Three layers: (1) Restricted dynamic cascading dropdowns in the UI, (2) Regex family-safe query shield (`isBlockedQuery`), and (3) API-level taxonomic locks (`taxon_id=1` in iNaturalist, `kingdomKey=1` in GBIF) + `ancestor_ids` verification.
   - **AR:** بـ 3 طبقات حماية: قوائم منسدلة مقيدة في الواجهة، فلتر لمنع الكلمات غير اللائقة، وتقييد على مستوى الـ API بمملكة الحيوان فقط (`taxon_id=1` و`kingdomKey=1`).

9. **Q: What happens if the internet disconnects during an API request?**
   - **EN:** `_getText` retries once on a fresh connection with a 12-second timeout; if still unreachable, `LiveSearchOutcome` returns `LiveSearchStatus.offline` and the UI gracefully displays matching offline species from our 200-species repository.
   - **AR:** الدالة بتعمل محاولة تانية تلقائية، ولو النت مقطوع فعلاً بتظهر رسالة واضحة وتعرضلك تلقائياً بدائل من الـ 200 كائن الأوفلاين.

10. **Q: How did you draw the Radar Chart and Human Size Comparison?**
    - **EN:** Using Flutter's `CustomPaint` + `CustomPainter` (`Canvas.drawPath`, `drawCircle`, `drawLine`) in `scale_and_radar_charts.dart` wrapped inside `RepaintBoundary` for performance.
    - **AR:** رسمناهم برمجياً باستخدام `CustomPainter` (الـ `Canvas`) مع تغليفهم بـ `RepaintBoundary` عشان ما يأثروش على أداء الشاشة.

11. **Q: How did you avoid `RenderFlex overflow` errors on small screens?**
    - **EN:** By wrapping text in `Expanded`/`Flexible` with `maxLines` & `TextOverflow.ellipsis`, using scrollable `ListView`/`CustomScrollView`, and verifying every screen in `widget_test.dart` on a 430×932 viewport.
    - **AR:** باستخدام `Expanded` و`Flexible` مع `TextOverflow.ellipsis` والتأكد منها تلقائياً في اختبار `widget_test.dart` على مقاس موبايل `430×932`.

12. **Q: Why does `pubspec.yaml` have almost zero third-party packages?**
    - **EN:** Minimizing third-party dependencies avoids version conflicts, shrinks maintenance overhead, and demonstrates direct mastery of Flutter/Dart core APIs (`dart:io`, `CustomPainter`, `InheritedNotifier`, `Material 3`).
    - **AR:** تقليل المكتبات الخارجية بيمنع تعارض الإصدارات وبيثبت إننا فاهمين أدوات Flutter وDart الأساسية نفسها مش مجرد بنركب Packages.

13. **Q: How is search performance optimized in the online explorer?**
    - **EN:** We use a 320ms `Timer` debounce while typing in the dropdown, an in-memory `_searchCache` Map, and a single persistent `HttpClient` with Gzip compression.
    - **AR:** بنستخدم Debounce (`320ms`) أثناء الكتابة عشان ما نبعتش طلبات مع كل حرف، مع كاش في الذاكرة واتصال HTTP مضغوط ومستمر.

14. **Q: What is the difference between `StatelessWidget` and `StatefulWidget` in your app?**
    - **EN:** Pure display components (`HomeShell`, `AnimalGridCard`) are `StatelessWidget`s reacting to `AppScope`, while screens managing controllers, active sub-tabs, or async API state (`ExploreScreen`, `AnimalDetailScreen`, `LivePlanetExplorerScreen`) are `StatefulWidget`s that properly dispose controllers in `dispose()`.
    - **AR:** المكونات اللي بتعرض بيانات بس بتكون `StatelessWidget`، والشاشات اللي فيها `TextEditingController` أو تبويبات داخلية أو تحميل بيانات من النت بتكون `StatefulWidget` وبنعمل `dispose()` للموارد فيها عشان ما يحصلش Memory Leak.

15. **Q: What tests did you run to validate the project?**
    - **EN:** Static analysis (`flutter analyze` with 0 issues) plus 3 automated suites in `test/widget_test.dart` validating all 200 species assets, mobile/desktop responsive navigation, zero layout overflow, and API safety filters.
    - **AR:** شغلنا `flutter analyze` (صفر أخطاء) و3 مجموعات اختبارات تلقائية بتتأكد من سلامة صور الـ 200 كائن، والتنقل على الموبايل والكمبيوتر، وخلو الشاشات من الـ Overflow، وعمل فلاتر الأمان.

