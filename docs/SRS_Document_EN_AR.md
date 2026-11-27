# Software Requirements Specification (SRS)
# وثيقة مواصفات متطلبات البرمجيات — تطبيق «مَخلوق» (Makhlooq / Wildpedia)

**Edition / الإصدار:** Academic Course Project Edition (v5.0 Focused — 4 Core Tabs)  
**Prepared for / مقدَّم إلى:** Dr. Sara — Mobile Application Development (Flutter)  
**Team Size / عدد أعضاء الفريق:** 5 Members  
**Target Platforms / المنصات المستهدفة:** Android & Windows Desktop (Single Flutter Codebase)

---

## 1. Introduction | المقدمة

### 1.1 Purpose | الغرض من الوثيقة
- **EN:** This document defines the functional requirements, non-functional requirements, system architecture, data design, and testing strategy for **Makhlooq (Wildpedia)** — a cross-platform, bilingual (Arabic/English), offline-first wildlife encyclopedia built with Flutter.
- **AR:** تحدد هذه الوثيقة المتطلبات الوظيفية وغير الوظيفية، والمعمارية البرمجية، وهيكلة البيانات، وخطة الاختبار لتطبيق **«مَخلوق»** — وهو موسوعة رقمية تفاعلية متعددة المنصات وثنائية اللغة (عربي/إنجليزي) تعمل بدون إنترنت أولاً (Offline-First) مع دعم البحث العلمي المباشر عبر واجهات API عالمية.

### 1.2 Problem Statement | المشكلة التي يحلها التطبيق
- **EN:** Most existing wildlife resources suffer from four gaps: (1) poor Arabic localization and broken RTL layouts, (2) complete dependence on an active internet connection, (3) unstructured web search results that mix non-biological or unsafe content with animals, and (4) lack of interactive educational tools (biomes, conservation status, personal study notes).
- **AR:** تعاني أغلب مصادر الحياة البرية الرقمية من أربع مشكلات رئيسية: (1) ضعف المحتوى العربي وغياب دعم اتجاه RTL الاحترافي، (2) الاعتماد الكلي على الإنترنت مما يعطل التطبيق عند غياب الشبكة، (3) عشوائية نتائج البحث المفتوح التي قد تخلط الحيوانات بمحتوى غير علمي أو غير ملائم، (4) غياب أدوات الدراسة الشخصية وحفظ الملاحظات وحالة الحفظ العالمية.

### 1.3 Project Scope | نطاق المشروع
- **EN:** Makhlooq provides **200 curated species** across **11 global biomes** completely offline with local imagery, bilingual scientific monographs, interactive biogeography map, IUCN Red List observatory, local persistence for favorites/study progress/field notes, and a **restricted Animalia-only online explorer** powered by `iNaturalist`, `GBIF`, and `Wikimedia Commons`.
- **AR:** يوفر «مَخلوق» **200 كائن موثق** عبر **11 بيئة طبيعية عالمية** بشكل أوفلاين كامل بالصور المحلية والتفاصيل العلمية ثنائية اللغة، مع خريطة توزيع جغرافي، ومرصد القائمة الحمراء للأنواع المهددة (`IUCN`)، وحفظ محلي للمفضلة وملاحظات الميدان، بالإضافة إلى **مستكشف أونلاين مقيّد بالمملكة الحيوانية فقط** متصل بـ `iNaturalist` و`GBIF` و`Wikimedia Commons`.

---

## 2. Overall Description & Architecture | الوصف العام والمعمارية البرمجية

### 2.1 Layered Architecture | المعمارية متعددة الطبقات
- **EN:** The project follows a clean, separation-of-concerns layered structure inside `lib/` using zero heavy third-party state libraries — relying cleanly on Flutter's native `ChangeNotifier` + `InheritedNotifier` (`AppScope`) and Dart's standard `dart:io` `HttpClient`.
- **AR:** يتبع المشروع معمارية طبقية نظيفة داخل مجلد `lib/` تفصل بين البيانات والحالة والخدمات وواجهات المستخدم بدون تعقيد مكتبات خارجية ثقيلة، بالاعتماد على أدوات Flutter الأصلية (`ChangeNotifier` + `InheritedNotifier` + `dart:io`).

```mermaid
flowchart TD
    UI["Presentation Layer (lib/screens & lib/widgets)"]
    State["State Management (AppController + AppScope / InheritedNotifier)"]
    Store["Local Persistence (local_store_io.dart - JSON File Storage)"]
    Repo["Offline Data Layer (WildlifeRepository + 200 Species + 11 Biomes)"]
    Service["Networking Layer (LiveWildlifeService - HttpClient + Cache)"]
    APIs["External Scientific APIs (iNaturalist Taxon=1, GBIF Kingdom=1, Wikimedia)"]

    UI --> State
    UI --> Repo
    UI --> Service
    State --> Store
    Service --> APIs
```

### 2.2 Project Folder Structure | هيكلة المجلدات
| Directory / المجلد | Responsibility (EN) | الوظيفة (AR) |
|---|---|---|
| `lib/main.dart` | App entry point, `MaterialApp`, Localization delegates, Theme binding | نقطة تشغيل التطبيق، ربط اللغة العربية/الإنجليزية والثيم |
| `lib/models/` | Immutable data models (`Animal`, `Habitat`, `AnimalCategory`, `ConservationStatus`) | نماذج البيانات الأساسية والتعدادات (`Enums`) |
| `lib/data/` | Offline repository of 200 species, 11 habitats, taxonomy & conservation engines | مستودع البيانات الأوفلاين (200 كائن، 11 بيئة، التصنيف العلمي) |
| `lib/state/` | `AppController` (`ChangeNotifier`), `AppScope`, and local JSON persistence | إدارة حالة التطبيق والحفظ المحلي للمفضلة والملاحظات |
| `lib/services/` | `LiveWildlifeService` (HTTP Keep-Alive, retry, caching, safety filter) & Audio player | طبقة الاتصال بالإنترنت (REST APIs، الكاش، فلتر الأمان) |
| `lib/theme/` | Dual theme engine (Obsidian Basalt Dark & Archival Parchment Light) + Cairo font | محرك الثيمين الداكن والفاتح وخط `Cairo` |
| `lib/screens/` | 9 focused screens (Splash, HomeShell, Explore, WorldMap, Atlas, Favorites, AnimalDetail, HabitatDetail, RedList, LivePlanetExplorer) | شاشات التطبيق الأساسية والفرعية |
| `lib/widgets/` | Reusable cards, radar charts, scale visualizers, deep knowledge sheets | المكونات البصرية القابلة لإعادة الاستخدام |
| `test/` | Automated unit & widget tests (`widget_test.dart`) | الاختبارات التلقائية للبيانات والواجهات |

---

## 3. Navigation & User Flow | مسار التنقل وتجربة المستخدم

```mermaid
flowchart LR
    Splash["Splash Screen (شاشة البداية)"] --> Shell["HomeShell (Responsive 4 Tabs)"]
    Shell --> T0["Tab 0: Explore (استكشف)"]
    Shell --> T1["Tab 1: World Map (الخريطة)"]
    Shell --> T2["Tab 2: Atlas (الأطلس والبيئات)"]
    Shell --> T3["Tab 3: Passport/Favorites (ملفي والمفضلة)"]

    T0 --> Detail["Animal Detail Screen (ملف الكائن)"]
    T0 --> Live["Live Planet Explorer (المستكشف الحي API)"]
    T0 --> Red["IUCN Red List (القائمة الحمراء)"]
    T1 --> Detail
    T2 --> Hab["Habitat Detail Screen (تفاصيل البيئة)"]
    Hab --> Detail
    T3 --> Detail
```

---

## 4. Functional Requirements | المتطلبات الوظيفية

| ID | Requirement (EN) | المتطلب (AR) | Primary Files |
|---|---|---|---|
| **FR-01** | **Responsive Multi-Platform Shell:** Render a frosted floating Bottom Navigation Bar on mobile (`< 900px`) and an adaptive `NavigationRail` with keyboard shortcuts (`Ctrl+K`, `Ctrl+T`, `Alt+1..4`) on desktop (`>= 900px`). | **واجهة متجاوبة متعددة المنصات:** شريط تنقل سفلي للموبايل وشريط جانبي مع اختصارات لوحة مفاتيح للكمبيوتر. | `home_shell.dart` |
| **FR-02** | **Bilingual Localization (RTL/LTR):** Instant switching between Arabic (RTL) and English (LTR) with full UI, data, and font adaptation. | **دعم كامل للغتين العربية والإنجليزية:** تبديل فوري مع ضبط الاتجاه `RTL/LTR` لكل النصوص والبيانات. | `main.dart`, `wildlife_models.dart`, `app_controller.dart` |
| **FR-03** | **Dual Theme Switching:** Instant toggle between Obsidian Basalt (Dark Mode) and Archival Parchment (Light Mode), persisted locally. | **ثيم مزدوج (داكن وفاتح):** تبديل فوري بين الوضع الداكن والوضع الفاتح مع حفظ الاختيار محلياً. | `app_theme.dart`, `app_controller.dart` |
| **FR-04** | **Offline 200-Species Encyclopedia & Spotlight:** Browse featured spotlights, category grids (Mammals, Birds, Marine, Reptiles, Insects), random discovery, and instant search (`Ctrl+K`). | **موسوعة أوفلاين من 200 كائن:** تصفح المميزين، التصنيفات الخمسة، الاكتشاف العشوائي، والبحث الفوري. | `explore_screen.dart`, `wildlife_repository.dart` |
| **FR-05** | **Global Biomes Atlas:** Explore 11 global habitats with climate descriptions and filtered species per biome. | **أطلس البيئات الـ 11:** تصفح كل بيئة طبيعية ومناخها والكائنات التي تعيش فيها. | `atlas_screen.dart`, `habitat_detail_screen.dart` |
| **FR-06** | **Interactive World Biogeography Map:** Visualize geographic distribution of species across regions and tap specimens to inspect them. | **خريطة التوزيع الجغرافي:** عرض توزيع الكائنات عالمياً وفتح ملف أي كائن مباشرة. | `world_map_screen.dart` |
| **FR-07** | **Rich Animal Dossier:** 2-tab detail view covering archival monograph, key biological metrics, 5-axis capability radar chart, deep knowledge vault, conservation threats, and local field notes. | **ملف علمي متكامل لكل كائن:** عرض منظم من تبويبين يشمل السجل العلمي والقياسات، ومخطط الرادار الخماسي، وخزينة المعرفة العميقة، وحالة الحفظ وملاحظات الميدان. | `animal_detail_screen.dart`, `scale_and_radar_charts.dart` |
| **FR-08** | **IUCN Red List Observatory:** Filter and inspect threatened species by conservation status (`CR`, `EN`, `VU`, `NT`, `LC`, `EX`). | **مرصد القائمة الحمراء (IUCN):** تصفية واستعراض الكائنات المهددة بالانقراض حسب درجة الخطر. | `red_list_screen.dart`, `conservation_stewardship_engine.dart` |
| **FR-09** | **Local Persistence & CRUD Field Notes:** Save/remove Favorites, mark Studied, sign Conservation Pledges, and Create/Read/Update/Delete personal scientific Field Notes persisted to local JSON storage. | **الحفظ المحلي وإدارة الملاحظات (CRUD):** إضافة وحذف المفضلة، علامة «دُرِس»، تعهد الحماية، وكتابة/تعديل/حذف ملاحظات ميدانية تُحفظ محلياً. | `favorites_screen.dart`, `app_controller.dart`, `local_store_io.dart` |
| **FR-10** | **Restricted Animalia-Only Online Search (REST API):** Two cascading dynamic dropdowns (Taxonomic Group -> Filtered Animalia Creature List) querying `iNaturalist` (`taxon_id=1`) and `GBIF` (`kingdomKey=1`) with family-safe query blocking and offline fallback cards. | **بحث أونلاين مقيّد بالمملكة الحيوانية فقط:** قائمتان منسدلتان مترابطتان ديناميكياً (التصنيف ← الكائنات التابعة له فقط) متصلتان بـ `iNaturalist` و`GBIF` مع درع أمان وبدائل أوفلاين. | `live_planet_explorer_screen.dart`, `live_wildlife_service.dart` |
| **FR-11** | **Live Sightings Radar & Natural Bioacoustics:** Fetch real citizen-science sightings coordinates and verified field wildlife audio recordings. | **رادار الرصد الحي وأصوات البرية:** عرض إحداثيات مشاهدات حقيقية وتشغيل تسجيلات صوتية طبيعية موثقة. | `live_planet_explorer_screen.dart`, `wildlife_audio_service.dart` |

---

## 5. Non-Functional Requirements | المتطلبات غير الوظيفية

| ID | Category | Specification (EN) | المواصفة (AR) |
|---|---|---|---|
| **NFR-01** | **Offline Reliability** | 100% of core encyclopedia features (200 species, photos, atlas, map, favorites, notes) must operate without internet. | عمل كل المزايا الأساسية (200 كائن، الصور، الخريطة، الأطلس، المفضلة، الملاحظات) بالكامل بدون إنترنت. |
| **NFR-02** | **Performance** | Persistent HTTP Keep-Alive client, in-memory response caching, and image `cacheWidth` resizing for smooth 60fps scrolling. | استخدام اتصال HTTP مستمر وكاش في الذاكرة وتقليل استهلاك الرام للصور لضمان سلاسة 60 إطار/ثانية. |
| **NFR-03** | **Safety & Data Integrity** | Strictly enforce Kingdom Animalia (`taxon_id=1`, `kingdomKey=1`) and block inappropriate/non-animal queries at both UI and Service layers. | حصر البحث الأونلاين في المملكة الحيوانية فقط وحظر أي كلمات غير لائقة أو عشوائية في الواجهة والخدمة معاً. |
| **NFR-04** | **Network Fault Tolerance** | 12-second timeout, automatic retry on fresh connection, malformed UTF-8 resilience, and explicit offline fallback UI. | مهلة 12 ثانية مع إعادة محاولة تلقائية ومعالجة أخطاء الترميز وعرض بديل أوفلاين واضح عند انقطاع الشبكة. |
| **NFR-05** | **UI Quality (Zero Overflow)** | Zero `RenderFlex` overflow exceptions verified automatically across 430×932 mobile and 1280×800 desktop viewports. | خلو جميع الشاشات من أخطاء `RenderFlex overflow` مع التحقق التلقائي بالاختبارات على الموبايل والكمبيوتر. |
| **NFR-06** | **Maintainability** | Zero warnings/errors under `flutter analyze` and `flutter_lints`. | كود نظيف خالٍ من أي أخطاء أو تحذيرات في `flutter analyze`. |

---

## 6. External APIs & Data Sources | واجهات البرمجة الخارجية

1. **iNaturalist API v1** (`https://api.inaturalist.org/v1/taxa`, `/taxa/autocomplete`, `/observations`) — Free open biodiversity taxonomy, verified observation counts, photos, sightings coordinates, and research-grade field bioacoustics.
2. **GBIF API v1** (`https://api.gbif.org/v1/species/search`, `/occurrence/count`) — Global Biodiversity Information Facility accepted Animalia taxonomy (`kingdomKey=1`).
3. **Wikimedia Commons & Wikipedia REST API** (`commons.wikimedia.org`, `ar/en.wikipedia.org`) — On-demand high-resolution wildlife galleries and encyclopedia summaries.

---

## 7. Verification & Testing Strategy | استراتيجية الاختبار والتحقق

Executed via `flutter analyze --no-pub` and `flutter test --no-pub` (`test/widget_test.dart`):
1. **Data Integrity Test:** Validates 200 unique animal IDs, 11 habitats, full category coverage per biome, and physical existence of all 200 local image assets.
2. **Navigation & State Test:** Verifies Splash transition, 4-tab mobile layout (confirming Arena is absent), Dark/Light theme toggle, and responsive Desktop NavigationRail (`Ctrl+K`).
3. **Zero-Overflow & Safety Test:** Renders `WorldMapScreen`, `AtlasScreen`, `RedListScreen`, `LivePlanetExplorerScreen`, and `FavoritesScreen` on a 430px mobile surface with zero exceptions, plus verifies blocked-query rejection, Arabic taxonomic mapping, and dynamic group filtering.

