import 'package:flutter/material.dart';
import '../models/wildlife_models.dart';
import '../theme/app_theme.dart';
import 'local_store_stub.dart'
    if (dart.library.io) 'local_store_io.dart';

class AchievementDef {
  final String id;
  final IconData icon;
  final String titleAr;
  final String titleEn;
  final String descAr;
  final String descEn;
  final bool Function(AppController c) isUnlocked;

  const AchievementDef({
    required this.id,
    required this.icon,
    required this.titleAr,
    required this.titleEn,
    required this.descAr,
    required this.descEn,
    required this.isUnlocked,
  });

  String title(AppLang lang) => lang.tr(titleAr, titleEn);
  String desc(AppLang lang) => lang.tr(descAr, descEn);
}

class AppController extends ChangeNotifier {
  AppLang _lang = AppLang.ar;
  MuseumThemeMode _themeMode = MuseumThemeMode.obsidianBasalt;
  final Set<String> _favorites = {
    'spinosaurus',
    'arabian_leopard',
    'pistol_shrimp',
    'orca'
  };
  final Set<String> _mastered = {};
  final Set<String> _pledged = {};
  final Set<String> _completedExpeditions = {};
  final Map<String, String> _fieldNotes = {};
  final List<String> _recentlyViewed = [];
  int _xp = 50;
  int _currentTab = 0;

  AppLang get lang => _lang;
  MuseumThemeMode get themeMode => _themeMode;
  bool get isDarkBasalt => _themeMode == MuseumThemeMode.obsidianBasalt;
  Set<String> get favorites => Set.unmodifiable(_favorites);
  Set<String> get mastered => Set.unmodifiable(_mastered);
  Set<String> get pledged => Set.unmodifiable(_pledged);
  Set<String> get completedExpeditions =>
      Set.unmodifiable(_completedExpeditions);
  Map<String, String> get fieldNotes => Map.unmodifiable(_fieldNotes);
  List<String> get recentlyViewed => List.unmodifiable(_recentlyViewed);
  int get xp => _xp;
  int get explorerLevel => (_xp ~/ 100) + 1;
  double get levelProgress => (_xp % 100) / 100.0;
  int get currentTab => _currentTab;

  static final List<AchievementDef> achievementsCatalog = [
    AchievementDef(
      id: 'first_steps',
      icon: Icons.explore_rounded,
      titleAr: 'بداية البعثة',
      titleEn: 'First Expedition',
      descAr: 'استكشف 5 كائنات مختلفة في الأرشيف',
      descEn: 'Explore 5 different specimen files',
      isUnlocked: (c) => c._recentlyViewed.length >= 5,
    ),
    AchievementDef(
      id: 'eco_guardian',
      icon: Icons.eco_rounded,
      titleAr: 'حارس البقاء الأخضر',
      titleEn: 'Conservation Guardian',
      descAr: 'وقّع تعهّد الحماية لـ 3 كائنات مهددة',
      descEn: 'Sign the Stewardship Pledge for 3 species',
      isUnlocked: (c) => c._pledged.length >= 3,
    ),
    AchievementDef(
      id: 'collector_10',
      icon: Icons.account_balance_rounded,
      titleAr: 'أمين المتحف',
      titleEn: 'Museum Curator',
      descAr: 'احفظ 8 عينات أو أكثر في مجموعتك',
      descEn: 'Archive 8 or more favorite specimens',
      isUnlocked: (c) => c._favorites.length >= 8,
    ),
    AchievementDef(
      id: 'scholar',
      icon: Icons.school_rounded,
      titleAr: 'الباحث المعتمد',
      titleEn: 'Certified Zoologist',
      descAr: 'أتمم دراسة 5 كائنات بعلامة «دُرِس»',
      descEn: 'Mark 5 specimens as Studied & Mastered',
      isUnlocked: (c) => c._mastered.length >= 5,
    ),
    AchievementDef(
      id: 'field_journalist',
      icon: Icons.edit_note_rounded,
      titleAr: 'مدوّن الميدان',
      titleEn: 'Field Chronicler',
      descAr: 'سجّل ملاحظة علمية في دفتر الميدان',
      descEn: 'Record a personal note in the Field Journal',
      isUnlocked: (c) => c._fieldNotes.isNotEmpty,
    ),
    AchievementDef(
      id: 'legend_level',
      icon: Icons.workspace_premium_rounded,
      titleAr: 'الرتبة الخامسة العليا',
      titleEn: 'Fellow of Natural History',
      descAr: 'اجمع 400 نقطة خبرة (XP) عبر الأرشيف',
      descEn: 'Reach Curator Level 5 (400+ XP)',
      isUnlocked: (c) => c.explorerLevel >= 5,
    ),
  ];

  Future<void> init() async {
    final state = await loadPersistedState();
    if (state.isEmpty) return;
    final savedLang = state['lang'];
    if (savedLang == 'en') _lang = AppLang.en;
    if (savedLang == 'ar') _lang = AppLang.ar;

    final savedTheme = state['themeMode'];
    if (savedTheme == 'parchment') {
      _themeMode = MuseumThemeMode.archivalParchment;
    } else if (savedTheme == 'basalt') {
      _themeMode = MuseumThemeMode.obsidianBasalt;
    }

    final favList = state['favorites'];
    if (favList is List) {
      _favorites
        ..clear()
        ..addAll(favList.whereType<String>());
    }
    final mastList = state['mastered'];
    if (mastList is List) {
      _mastered
        ..clear()
        ..addAll(mastList.whereType<String>());
    }
    final pledgeList = state['pledged'];
    if (pledgeList is List) {
      _pledged
        ..clear()
        ..addAll(pledgeList.whereType<String>());
    }
    final notesMap = state['fieldNotes'];
    if (notesMap is Map) {
      _fieldNotes.clear();
      notesMap.forEach((k, v) {
        if (k is String && v is String && v.trim().isNotEmpty) {
          _fieldNotes[k] = v;
        }
      });
    }
    final recent = state['recent'];
    if (recent is List) {
      _recentlyViewed
        ..clear()
        ..addAll(recent.whereType<String>());
    }
    final expList = state['completedExpeditions'];
    if (expList is List) {
      _completedExpeditions
        ..clear()
        ..addAll(expList.whereType<String>());
    }
    if (state['xp'] is int) _xp = state['xp'];
    notifyListeners();
  }

  void _persist() {
    savePersistedState({
      'lang': _lang == AppLang.ar ? 'ar' : 'en',
      'themeMode': _themeMode == MuseumThemeMode.archivalParchment
          ? 'parchment'
          : 'basalt',
      'favorites': _favorites.toList(),
      'mastered': _mastered.toList(),
      'pledged': _pledged.toList(),
      'completedExpeditions': _completedExpeditions.toList(),
      'fieldNotes': _fieldNotes,
      'recent': _recentlyViewed,
      'xp': _xp,
    });
  }

  void toggleLanguage() {
    _lang = _lang == AppLang.ar ? AppLang.en : AppLang.ar;
    _persist();
    notifyListeners();
  }

  void toggleThemeMode() {
    _themeMode = _themeMode == MuseumThemeMode.obsidianBasalt
        ? MuseumThemeMode.archivalParchment
        : MuseumThemeMode.obsidianBasalt;
    _persist();
    notifyListeners();
  }

  bool isFavorite(String animalId) => _favorites.contains(animalId);

  void toggleFavorite(String animalId) {
    if (_favorites.contains(animalId)) {
      _favorites.remove(animalId);
    } else {
      _favorites.add(animalId);
      _xp += 5;
    }
    _persist();
    notifyListeners();
  }

  bool isMastered(String animalId) => _mastered.contains(animalId);

  void toggleMastered(String animalId) {
    if (_mastered.contains(animalId)) {
      _mastered.remove(animalId);
    } else {
      _mastered.add(animalId);
      _xp += 15;
    }
    _persist();
    notifyListeners();
  }

  bool isPledged(String animalId) => _pledged.contains(animalId);

  void togglePledge(String animalId) {
    if (_pledged.contains(animalId)) {
      _pledged.remove(animalId);
    } else {
      _pledged.add(animalId);
      _xp += 20;
    }
    _persist();
    notifyListeners();
  }

  String noteFor(String animalId) => _fieldNotes[animalId] ?? '';

  void saveNote(String animalId, String note) {
    final trimmed = note.trim();
    if (trimmed.isEmpty) {
      _fieldNotes.remove(animalId);
    } else {
      final isNew = !_fieldNotes.containsKey(animalId);
      _fieldNotes[animalId] = trimmed;
      if (isNew) _xp += 20;
    }
    _persist();
    notifyListeners();
  }

  void markViewed(String animalId) {
    final isFirstTime = !_recentlyViewed.contains(animalId);
    _recentlyViewed.remove(animalId);
    _recentlyViewed.insert(0, animalId);
    if (_recentlyViewed.length > 25) {
      _recentlyViewed.removeRange(25, _recentlyViewed.length);
    }
    if (isFirstTime) _xp += 10;
    _persist();
    notifyListeners();
  }

  void completeExpedition(String expeditionId) {
    if (_completedExpeditions.add(expeditionId)) {
      _xp += 35;
      _persist();
      notifyListeners();
    }
  }

  void awardXp(int amount) {
    _xp += amount;
    _persist();
    notifyListeners();
  }

  void setTab(int index) {
    if (_currentTab == index) return;
    _currentTab = index;
    notifyListeners();
  }
}

class AppScope extends InheritedNotifier<AppController> {
  const AppScope({
    super.key,
    required AppController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found in widget tree');
    return scope!.notifier!;
  }
}
