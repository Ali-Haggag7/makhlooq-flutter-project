# Presentation Slides Outline (12 Slides — English & Arabic)
# مخطط العرض التقديمي (12 شريحة جاهزة لـ PowerPoint / Canva)

---

### Slide 1: Title Slide | شريحة العنوان
- **Title (EN):** **Makhlooq (Wildpedia)** — Bilingual Offline-First Wildlife Encyclopedia
- **Title (AR):** **مَخلوق** — موسوعة الحياة البرية التفاعلية ثنائية اللغة
- **Subtitle:** Cross-Platform Flutter Application (Android & Windows)
- **Footer:** Presented to Dr. Sara | Team of 5 Students | Academic Year 2026
- **Visual:** App transparent emblem (`assets/branding/makhlooq_emblem_transparent.png`) on Dark Basalt background.

---

### Slide 2: Problem Statement | المشكلة
- **EN Bullets:**
  - Limited high-quality Arabic wildlife apps with true RTL support.
  - Most encyclopedia apps fail completely without internet connectivity.
  - Unfiltered web searches mix animals with irrelevant or unsafe content.
  - Passive text pages lack visual scale, taxonomy clarity, and personal study notes.
- **AR Bullets:**
  - ندرة تطبيقات الحياة البرية الاحترافية الداعمة للغة العربية واتجاه RTL.
  - توقف أغلب التطبيقات التعليمية عند انقطاع الإنترنت.
  - عشوائية البحث المفتوح واختلاط النتائج بمحتوى غير علمي أو غير ملائم.
  - غياب الأدوات التفاعلية (الخرائط، مقاييس الحجم، وحفظ الملاحظات الشخصية).

---

### Slide 3: Our Solution — Makhlooq | الحل المقترح
- **EN:** A unified Flutter application combining **200 curated offline species** across **11 biomes** with a **restricted Animalia-only Live API Explorer** covering 1.5M+ verified taxa.
- **AR:** تطبيق Flutter متكامل يجمع بين **200 كائن أوفلاين** عبر **11 بيئة طبيعية** وبين **مستكشف أونلاين مقيّد بالمملكة الحيوانية فقط** متصل بأرشيف عالمي يضم أكثر من 1.5 مليون نوع.
- **Key Highlights:** Arabic/English • Dark/Light Theme • Android & Windows • Zero Clutter.

---

### Slide 4: System Architecture | المعمارية البرمجية
- **EN:** Clean Layered Architecture (`UI Screens` → `AppController State` → `Repository / LiveWildlifeService` → `Local JSON Store & External APIs`).
- **AR:** معمارية طبقية نظيفة تفصل الواجهات عن إدارة الحالة والبيانات وخدمات الإنترنت.
- **Visual:** Insert the Mermaid Architecture diagram from `SRS_Document_EN_AR.md`.

---

### Slide 5: Responsive Cross-Platform UI | التصميم المتجاوب متعدد المنصات
- **EN:**
  - **Mobile (`< 900px`):** Frosted Bottom Navigation Bar with 4 clean tabs (`Explore`, `Map`, `Atlas`, `Passport`).
  - **Desktop (`>= 900px`):** Adaptive `NavigationRail` + keyboard shortcuts (`Ctrl+K` Quick Search, `Ctrl+T` Theme Switch).
  - **Dual Themes:** Obsidian Basalt (Dark) & Archival Parchment (Light).
- **AR:**
  - واجهة متكيفة تلقائياً بين الموبايل (شريط سفلي) والويندوز (شريط جانبي واختصارات كيبورد) مع ثيمين داكن وفاتح.
- **Visual:** Side-by-side screenshots of Mobile vs Windows Desktop.

---

### Slide 6: Offline Data Model & 11 Global Biomes | هيكلة البيانات والأطلس
- **EN:**
  - Repository Pattern serving 200 species with local images & verified attributes.
  - Strongly-typed `Enums` (`AnimalCategory`, `ConservationStatus`, `AppLang`).
  - 11 Global Biomes (Amazon, Savanna, Red Sea, Polar, Abyssal, Desert, etc.).
- **AR:**
  - نمط المستودع (`WildlifeRepository`) لإدارة 200 كائن و11 بيئة طبيعية بالكامل بدون إنترنت.

---

### Slide 7: Rich Scientific Dossier & Custom Painting | ملف الكائن والرسوم البرمجية
- **EN:**
  - 2-Tab Dossier: Archival Monograph & 5-Axis Radar + Conservation Stewardship & Field Notes.
  - Built-in Flutter `CustomPainter`: 5-Axis Capability Radar Chart (`WildlifeRadarChart`).
- **AR:**
  - ملف منظم من تبويبين مع رسم برمجي (`CustomPainter`) لمخطط القدرات الخماسي وملاحظات الميدان.
- **Visual:** Screenshot of `AnimalDetailScreen` showing the Radar Chart & Conservation Tab.

---

### Slide 8: Biogeography Map & IUCN Red List | خريطة العالم والقائمة الحمراء
- **EN:**
  - Interactive regional distribution across continents and oceans.
  - IUCN Red List Observatory categorizing endangered species (`CR`, `EN`, `VU`, `NT`, `LC`, `EX`).
- **AR:**
  - استكشاف التوزيع الجغرافي للكائنات ومراقبة الأنواع المهددة بالانقراض حسب تصنيف `IUCN`.

---

### Slide 9: State Management & Local Persistence | إدارة الحالة والحفظ المحلي
- **EN:**
  - Native `ChangeNotifier` (`AppController`) + `InheritedNotifier` (`AppScope`).
  - Local JSON Persistence (`local_store_io.dart`) for Favorites, Studied Markers, Conservation Pledges, and CRUD Field Notes.
- **AR:**
  - إدارة حالة خفيفة ومباشرة مع حفظ محلي دائم للمفضلة والملاحظات الميدانية وإعدادات اللغة والثيم.

---

### Slide 10: Restricted Online API Explorer | المستكشف الحي المقيّد (REST API)
- **EN:**
  - Integrated with `iNaturalist v1`, `GBIF v1`, and `Wikimedia Commons`.
  - **Dynamic Cascading Dropdowns:** Selecting a Taxonomic Group (e.g., Sharks & Rays) dynamically filters the second dropdown and live autocomplete to that group only.
  - Family-safe regex shield + automatic retry + graceful offline fallback.
- **AR:**
  - ربط مباشر مع واجهات علمية عالمية عبر قائمتين منسدلتين مترابطتين ديناميكياً لمنع النتائج العشوائية أو غير اللائقة مع بديل أوفلاين عند انقطاع الشبكة.

---

### Slide 11: Quality Assurance & Automated Testing | الجودة والاختبارات التلقائية
- **EN:**
  - `flutter analyze`: **0 issues / 0 warnings**.
  - `flutter test`: Automated validation of all 200 species assets, 4-tab navigation, zero `RenderFlex` overflows on mobile/desktop, and API safety filters.
- **AR:**
  - فحص كود نظيف تماماً (صفر أخطاء) مع اختبارات تلقائية للبيانات، والتنقل، وخلو الشاشات من أي `Overflow`، وفلاتر الأمان.

---

### Slide 12: Live Demo & Team Contributions | العرض المباشر وأدوار الفريق
- **Member 1:** Architecture, Splash, Responsive Shell, Theme & Localization.
- **Member 2:** Data Models, 200-Species Repository & Taxonomy Engine.
- **Member 3:** Explore, Atlas, Habitats & Reusable Widgets.
- **Member 4:** Animal Dossier, CustomPainter Visuals, World Map & IUCN Red List.
- **Member 5:** State Management, Local Persistence, Live REST APIs & Automated Testing.
- **Closing:** *Thank you Dr. Sara — Ready for Live Demo & Questions!* / *شكراً د. سارة — جاهزون للعرض المباشر والأسئلة!*

