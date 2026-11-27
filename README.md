# مَخلوق (Makhlooq) — Bilingual Wildlife Encyclopedia 🦁🌍

**Academic Flutter Project — Cross-Platform (Android & Windows)**  
*Prepared for Dr. Sara | Mobile Application Development (Flutter) | Team of 5*

---

## 🌟 Overview | نبذة عن المشروع
**Makhlooq** is a bilingual (**Arabic RTL / English LTR**), offline-first wildlife encyclopedia built with **Flutter** and **Dart** using a clean layered architecture.

- **200 Verified Offline Species** across **11 Global Biomes** with local photography, scientific monographs, 5-axis capability radar charts (`CustomPainter`), and IUCN conservation stewardship guides.
- **4 Clean Core Tabs** (`Explore`, `World Map`, `Atlas`, `Passport / Favorites`) with a responsive layout (Mobile Bottom Dock ↔ Desktop `NavigationRail` + `Ctrl+K` Quick Search).
- **Dual Themes:** Obsidian Basalt (Dark) & Archival Parchment (Light) with the bundled `Cairo` font.
- **Local Persistence (CRUD):** Favorites, Studied markers, Conservation Pledges, and personal Field Notes saved locally.
- **Restricted Animalia-Only Online Explorer (REST API):** Integrated with `iNaturalist v1`, `GBIF v1`, and `Wikimedia Commons` through two dynamic cascading dropdowns with a family-safe filter and offline fallback.

---

## 📚 Project Documentation | التوثيق ودليل الفريق (عربي + إنجليزي)

| Document | Description |
|---|---|
| 📄 **[SRS Document (EN & AR)](docs/SRS_Document_EN_AR.md)** | Full IEEE-style Software Requirements Specification, Architecture & User Flow Mermaid diagrams, FR/NFR tables, and API specs. |
| 👥 **[Team Defense Guide — 5 Members (EN & AR)](docs/Team_Defense_Guide_5_Members_EN_AR.md)** | Exact file ownership & explanation script for all 5 team members, 4-minute live demo script, and Top 15 expected defense Q&As. |
| 🖥️ **[Presentation Slides Outline (EN & AR)](docs/Presentation_Slides_Outline_EN_AR.md)** | Ready-to-use 12-slide presentation deck outline for PowerPoint / Canva. |

---

## 🏗️ Architecture | هيكلة المشروع

```text
lib/
├── main.dart                  # App entry point, Localization (RTL/LTR), Theme binding
├── models/                    # Immutable models & strongly-typed Enums (Animal, Habitat, etc.)
├── data/                      # Offline Repository (200 species, 11 habitats, conservation guides)
├── state/                     # AppController (ChangeNotifier) + AppScope + Local JSON Store
├── services/                  # LiveWildlifeService (HTTP Keep-Alive, Retry, Cache, Safety Shield)
├── theme/                     # Dual Theme Engine (Dark Basalt & Light Parchment)
├── screens/                   # 9 Focused Screens (Splash, HomeShell, Explore, Map, Atlas, etc.)
└── widgets/                   # Reusable cards, CustomPainter Radar Chart & Deep Knowledge Drawer
test/
└── widget_test.dart           # Automated data integrity, 4-tab UI, zero-overflow & API safety tests
```

---

## 🚀 Getting Started | تشغيل المشروع

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
