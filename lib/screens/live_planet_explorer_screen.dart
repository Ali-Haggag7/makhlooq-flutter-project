import 'dart:async';
import 'package:flutter/material.dart';
import '../data/wildlife_repository.dart';
import '../models/wildlife_models.dart';
import '../services/live_wildlife_service.dart';
import '../services/wildlife_audio_service.dart';
import '../state/app_controller.dart';
import '../theme/app_theme.dart';

/// Online Tier 1 Hub (100% Free Open Scientific APIs, Offline-Safe):
/// 0 = Restricted 1.5M+ Global Animalia Explorer (Category + Curated Dropdowns)
/// 1 = Live Citizen-Science Wildlife Sightings Radar
/// 2 = Natural Wildlife Soundscapes Studio (iNaturalist Bioacoustics + Wikimedia)
class LivePlanetExplorerScreen extends StatefulWidget {
  final int initialTab;
  const LivePlanetExplorerScreen({super.key, this.initialTab = 0});

  @override
  State<LivePlanetExplorerScreen> createState() =>
      _LivePlanetExplorerScreenState();
}

class _LivePlanetExplorerScreenState extends State<LivePlanetExplorerScreen> {
  late int _tab;

  // Tab 0: Restricted Dropdown-Guided Animalia Search
  final TextEditingController _searchCtrl = TextEditingController();
  int? _selectedGroupTaxonId;
  bool _dropdownOpen = false;
  Timer? _dropdownDebounce;
  bool _loadingDropdownLive = false;
  List<CuratedDropdownAnimal> _liveDropdownSuggestions = const [];
  final Map<int, List<CuratedDropdownAnimal>> _dynamicGroupEntries = {};
  late final List<CuratedDropdownAnimal> _curatedDirectory =
      _buildCuratedDirectory();

  List<LiveSpeciesResult> _speciesResults = const [];
  List<Animal> _offlineFallbackAnimals = const [];
  LiveSearchStatus _speciesStatus = LiveSearchStatus.ok;
  bool _searchingSpecies = false;
  bool _speciesTouched = false;

  // Tab 1: Live Sightings (lazy-loaded on tab visit!)
  final TextEditingController _sightingCtrl =
      TextEditingController(text: 'Red Sea');
  List<LiveSighting> _sightings = const [];
  bool _loadingSightings = false;
  bool _sightingsLoadedOnce = false;

  // Tab 2: Live Wildlife Audio (lazy-loaded on tab visit!)
  List<WildlifeAudioTrack> _audioTracks = const [];
  bool _loadingAudio = false;
  bool _audioLoadedOnce = false;
  String? _playingUrl;
  String? _bufferingUrl;
  int _selectedAudioPreset = 0;

  static const _audioPresets = [
    ('Canis lupus', 'Gray wolf', 'عواء الذئب الرمادي', 'Gray Wolf Howl'),
    ('Panthera leo', 'Lion', 'زئير الأسد الأفريقي', 'African Lion Roar'),
    ('Megaptera novaeangliae', 'Humpback whale', 'غناء الحوت الأحدب', 'Humpback Whale Song'),
    ('Haliaeetus leucocephalus', 'Bald eagle', 'صرخة العقاب الأصلع', 'Bald Eagle Call'),
    ('Bubo scandiacus', 'Snowy owl', 'نداء البومة الثلجية', 'Snowy Owl Call'),
    ('Orcinus orca', 'Orca', 'سونار الحوت القاتل', 'Orca Pod Echolocation'),
    ('Loxodonta africana', 'Elephant', 'بوق الفيل الأفريقي', 'African Elephant Trumpet'),
    ('Falco peregrinus', 'Peregrine falcon', 'صيحة الصقر الشاهين', 'Peregrine Falcon Cry'),
  ];

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab;
    if (_tab == 1) _ensureSightingsLoaded();
    if (_tab == 2) _ensureAudioLoaded();
  }

  List<CuratedDropdownAnimal> _buildCuratedDirectory() {
    final list = <CuratedDropdownAnimal>[];
    final seenSci = <String>{};

    for (final c in LiveWildlifeService.curatedGlobalAnimals) {
      if (seenSci.add(c.scientificQuery.toLowerCase())) {
        list.add(c);
      }
    }
    for (final a in WildlifeRepository.animals) {
      if (seenSci.add(a.scientific.toLowerCase())) {
        list.add(CuratedDropdownAnimal(
          nameAr: a.nameAr,
          nameEn: a.nameEn,
          scientificQuery: a.scientific,
          groupTaxonId: LiveWildlifeService.inferGroupTaxonId(
            nameEn: a.nameEn,
            scientific: a.scientific,
            localCategoryName: a.category.name,
          ),
          groupAr: a.category.label(AppLang.ar),
          groupEn: a.category.label(AppLang.en),
        ));
      }
    }
    return list;
  }

  static String _normText(String input) => input
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[أإآ]'), 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي')
      .replaceAll(RegExp(r'[\u064B-\u065F]'), '');

  /// All curated + dynamically-fetched animals scoped strictly to the selected group dropdown.
  List<CuratedDropdownAnimal> _groupScopedDirectory() {
    final grpId = _selectedGroupTaxonId;
    final list = <CuratedDropdownAnimal>[];
    final seenSci = <String>{};

    // Prioritize curated entries matching the selected group
    for (final item in _curatedDirectory) {
      if (!LiveWildlifeService.matchesSelectedGroup(grpId, item.groupTaxonId)) {
        continue;
      }
      if (seenSci.add(item.scientificQuery.toLowerCase())) {
        list.add(item);
      }
    }

    // Merge dynamically fetched species from iNaturalist for this exact group
    if (grpId != null && _dynamicGroupEntries.containsKey(grpId)) {
      for (final dyn in _dynamicGroupEntries[grpId]!) {
        if (seenSci.add(dyn.scientificQuery.toLowerCase())) {
          list.add(dyn);
        }
      }
    }
    return list;
  }

  List<CuratedDropdownAnimal> _filteredDropdownItems(String rawFilter) {
    final trimmed = rawFilter.trim();
    final qNorm = _normText(trimmed);
    final arMapped = LiveWildlifeService.resolveLocalArabicTaxon(trimmed);
    final arMappedNorm = arMapped != null ? _normText(arMapped) : null;

    final exactOrPrefix = <CuratedDropdownAnimal>[];
    final containsMatches = <CuratedDropdownAnimal>[];
    final seenSci = <String>{};

    for (final item in _groupScopedDirectory()) {
      final sciKey = item.scientificQuery.toLowerCase();
      if (qNorm.isEmpty) {
        if (seenSci.add(sciKey)) exactOrPrefix.add(item);
        continue;
      }

      final arN = _normText(item.nameAr);
      final enN = _normText(item.nameEn);
      final sciN = _normText(item.scientificQuery);
      final grpN = _normText('${item.groupAr} ${item.groupEn}');

      final isPrefixOrMapped = arN.startsWith(qNorm) ||
          enN.startsWith(qNorm) ||
          sciN.startsWith(qNorm) ||
          (arMappedNorm != null &&
              (sciN.contains(arMappedNorm) || enN.contains(arMappedNorm)));

      if (isPrefixOrMapped) {
        if (seenSci.add(sciKey)) exactOrPrefix.add(item);
      } else if ('$arN $enN $sciN $grpN'.contains(qNorm)) {
        if (seenSci.add(sciKey)) containsMatches.add(item);
      }
    }

    final combined = <CuratedDropdownAnimal>[
      ...exactOrPrefix,
      ...containsMatches,
    ];
    for (final live in _liveDropdownSuggestions) {
      if (seenSci.add(live.scientificQuery.toLowerCase())) {
        combined.add(live);
      }
    }
    return combined;
  }

  void _ensureSightingsLoaded() {
    if (_sightingsLoadedOnce) return;
    _sightingsLoadedOnce = true;
    _loadSightings(place: _sightingCtrl.text);
  }

  void _ensureAudioLoaded() {
    if (_audioLoadedOnce) return;
    _audioLoadedOnce = true;
    _loadAudioPreset(_selectedAudioPreset);
  }

  @override
  void dispose() {
    _dropdownDebounce?.cancel();
    _searchCtrl.dispose();
    _sightingCtrl.dispose();
    WildlifeAudioService.stop();
    super.dispose();
  }

  void _onDropdownFilterChanged(String raw, AppLang lang) {
    _dropdownDebounce?.cancel();
    final trimmed = raw.trim();

    if (LiveWildlifeService.isBlockedQuery(trimmed)) {
      setState(() {
        _dropdownOpen = false;
        _liveDropdownSuggestions = const [];
        _loadingDropdownLive = false;
        _speciesTouched = true;
        _speciesStatus = LiveSearchStatus.blocked;
        _speciesResults = const [];
      });
      return;
    }

    setState(() {
      _dropdownOpen = true;
      _liveDropdownSuggestions = const [];
      _loadingDropdownLive = trimmed.length >= 3;
    });

    if (trimmed.length >= 3) {
      final activeRoot = _selectedGroupTaxonId ?? 1;
      _dropdownDebounce = Timer(const Duration(milliseconds: 320), () async {
        final live = await LiveWildlifeService.fetchLiveTaxonAutocomplete(
          trimmed,
          taxonRootId: activeRoot,
          locale: lang.isAr ? 'ar' : 'en',
        );
        if (!mounted ||
            _searchCtrl.text.trim() != trimmed ||
            (_selectedGroupTaxonId ?? 1) != activeRoot) {
          return;
        }
        setState(() {
          _liveDropdownSuggestions = live;
          _loadingDropdownLive = false;
        });
      });
    } else {
      _loadingDropdownLive = false;
    }
  }

  Future<void> _loadTaxonGroup(int taxonId, AppLang lang) async {
    _dropdownDebounce?.cancel();
    _searchCtrl.clear();
    final grp = LiveWildlifeService.animalGroups
        .where((g) => g.taxonId == taxonId)
        .firstOrNull;
    setState(() {
      _selectedGroupTaxonId = taxonId;
      _liveDropdownSuggestions = const [];
      _loadingDropdownLive = false;
      _searchingSpecies = true;
      _speciesTouched = true;
      _offlineFallbackAnimals = const [];
    });

    final outcome = await LiveWildlifeService.fetchSpeciesByTaxonGroup(
      taxonId,
      locale: lang.isAr ? 'ar' : 'en',
    );
    if (!mounted) return;

    // Populate Dropdown 2 dynamically with the live species fetched for this exact group!
    if (outcome.results.isNotEmpty) {
      _dynamicGroupEntries[taxonId] = outcome.results
          .map(
            (r) => CuratedDropdownAnimal(
              nameAr: r.commonName,
              nameEn: r.commonName,
              scientificQuery: r.scientificName,
              taxonId: r.taxonId > 0 ? r.taxonId : null,
              groupTaxonId: taxonId,
              groupAr: grp?.nameAr ?? r.iconicGroup,
              groupEn: grp?.nameEn ?? r.iconicGroup,
              isLiveSuggestion: true,
            ),
          )
          .toList();
    }

    final localFallback = outcome.status == LiveSearchStatus.offline && grp != null
        ? WildlifeRepository.animals
            .where((a) =>
                LiveWildlifeService.matchesSelectedGroup(
                  taxonId,
                  LiveWildlifeService.inferGroupTaxonId(
                    nameEn: a.nameEn,
                    scientific: a.scientific,
                    localCategoryName: a.category.name,
                  ),
                ))
            .take(10)
            .toList()
        : const <Animal>[];

    setState(() {
      _speciesResults = outcome.results;
      _speciesStatus = outcome.status;
      _offlineFallbackAnimals = localFallback;
      _searchingSpecies = false;
    });
  }

  Future<void> _selectDropdownAnimal(
    CuratedDropdownAnimal entry,
    AppLang lang,
  ) async {
    _dropdownDebounce?.cancel();
    _searchCtrl.text = lang.tr(entry.nameAr, entry.nameEn);
    setState(() {
      _dropdownOpen = false;
      _searchingSpecies = true;
      _speciesTouched = true;
      _offlineFallbackAnimals = const [];
    });

    final outcome = await LiveWildlifeService.searchAnimaliaStrict(
      entry.scientificQuery,
      directTaxonId: entry.taxonId,
      taxonRootId: _selectedGroupTaxonId ?? 1,
      locale: lang.isAr ? 'ar' : 'en',
    );
    if (!mounted) return;

    final localFallback = outcome.status == LiveSearchStatus.offline
        ? WildlifeRepository.animals
            .where((a) =>
                a.scientific.toLowerCase() ==
                    entry.scientificQuery.toLowerCase() ||
                _normText('${a.nameAr} ${a.nameEn}')
                    .contains(_normText(entry.nameEn)))
            .take(6)
            .toList()
        : const <Animal>[];

    setState(() {
      _speciesResults = outcome.results;
      _speciesStatus = outcome.status;
      _offlineFallbackAnimals = localFallback;
      _searchingSpecies = false;
    });
  }

  Future<void> _submitRestrictedSelection(String raw, AppLang lang) async {
    final clean = raw.trim();
    if (clean.isEmpty) {
      setState(() => _dropdownOpen = !_dropdownOpen);
      return;
    }
    if (LiveWildlifeService.isBlockedQuery(clean)) {
      setState(() {
        _dropdownOpen = false;
        _speciesTouched = true;
        _searchingSpecies = false;
        _speciesResults = const [];
        _speciesStatus = LiveSearchStatus.blocked;
      });
      return;
    }

    // Check existing dropdown items first
    var matches = _filteredDropdownItems(clean);

    // If user hit Enter quickly before live autocomplete finished, try one quick verified lookup inside selected group
    if (matches.isEmpty && clean.length >= 3) {
      setState(() => _searchingSpecies = true);
      final live = await LiveWildlifeService.fetchLiveTaxonAutocomplete(
        clean,
        taxonRootId: _selectedGroupTaxonId ?? 1,
        locale: lang.isAr ? 'ar' : 'en',
      );
      if (!mounted) return;
      _liveDropdownSuggestions = live;
      matches = _filteredDropdownItems(clean);
    }

    if (matches.isEmpty) {
      // Strictly reject non-animal / random / invalid inputs without misleading "no internet" message
      setState(() {
        _searchingSpecies = false;
        _speciesTouched = true;
        _dropdownOpen = false;
        _speciesResults = const [];
        _offlineFallbackAnimals = const [];
        _speciesStatus = LiveSearchStatus.restricted;
      });
      return;
    }

    // Check for an exact match OR single match -> auto-select cleanly
    final qNorm = _normText(clean);
    final exactMatch = matches.where((m) {
      return _normText(m.nameAr) == qNorm ||
          _normText(m.nameEn) == qNorm ||
          _normText(m.scientificQuery) == qNorm;
    }).firstOrNull;

    if (exactMatch != null || matches.length == 1) {
      await _selectDropdownAnimal(exactMatch ?? matches.first, lang);
    } else {
      // Auto-pick if the user clicked the action button cleanly, or open dropdown for multiple options
      await _selectDropdownAnimal(matches.first, lang);
    }
  }

  Future<void> _loadSightings({String? species, String? place}) async {
    if ((place != null && LiveWildlifeService.isBlockedQuery(place)) ||
        (species != null && LiveWildlifeService.isBlockedQuery(species))) {
      setState(() {
        _sightings = const [];
        _loadingSightings = false;
      });
      return;
    }
    setState(() => _loadingSightings = true);
    final res = await LiveWildlifeService.fetchLiveSightings(
      scientificName: species,
      placeQuery: place,
    );
    if (!mounted) return;
    setState(() {
      _sightings = res;
      _loadingSightings = false;
    });
  }

  Future<void> _loadAudioPreset(int idx) async {
    setState(() {
      _selectedAudioPreset = idx;
      _loadingAudio = true;
    });
    final preset = _audioPresets[idx];
    final matched = WildlifeRepository.animals
        .where((a) =>
            a.scientific.toLowerCase() == preset.$1.toLowerCase())
        .firstOrNull;
    final tracks = await LiveWildlifeService.fetchNaturalAudio(
      preset.$1,
      preset.$2,
      knownAnimal: matched,
    );
    if (!mounted) return;
    setState(() {
      _audioTracks = tracks;
      _loadingAudio = false;
    });
  }

  Future<void> _togglePlayTrack(WildlifeAudioTrack track) async {
    if (_playingUrl == track.url) {
      await WildlifeAudioService.stop();
      if (mounted) setState(() => _playingUrl = null);
      return;
    }
    setState(() {
      _bufferingUrl = track.url;
      _playingUrl = null;
    });
    final ok = await WildlifeAudioService.playUrl(
      track.url,
      onCompleted: () {
        if (mounted && _playingUrl == track.url) {
          setState(() => _playingUrl = null);
        }
      },
    );
    if (!mounted) return;
    setState(() {
      _bufferingUrl = null;
      _playingUrl = ok ? track.url : null;
    });
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppScope.of(context).lang.tr(
              'تعذر تشغيل هذا التسجيل الصوتي حالياً — جرّب تسجيلاً آخر',
              'Could not play this audio stream — try another recording',
            ),
          ),
        ),
      );
    }
  }

  void _openLiveSpeciesSheet(
    BuildContext context,
    LiveSpeciesResult sp,
    AppLang lang,
  ) {
    final p = AppTheme.paletteOf(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.bgDeep,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.5,
        maxChildSize: 0.94,
        builder: (_, ctrl) => FutureBuilder<String?>(
          future: sp.quickSummary != null && sp.quickSummary!.isNotEmpty
              ? Future.value(sp.quickSummary)
              : LiveWildlifeService.fetchWikipediaSummary(
                  sp.scientificName,
                  arabic: lang.isAr,
                ),
          builder: (_, snap) {
            return ListView(
              controller: ctrl,
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: p.borderSubtle,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (sp.photoUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      sp.photoUrl!,
                      height: 230,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const SizedBox.shrink(),
                    ),
                  ),
                const SizedBox(height: 14),
                Text(
                  sp.commonName,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: p.textPrimary,
                  ),
                ),
                Text(
                  '${sp.scientificName}  •  ${sp.iconicGroup}',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontStyle: FontStyle.italic,
                    color: p.primaryAccent,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      avatar: Icon(Icons.verified_rounded,
                          size: 16, color: p.primaryAccent),
                      label: Text(
                        sp.sourceTag == 'iNaturalist'
                            ? lang.tr('أرشيف iNaturalist الحيواني الموثق',
                                'iNaturalist Verified Animalia')
                            : lang.tr('أرشيف GBIF العالمي', 'GBIF Taxonomy'),
                      ),
                    ),
                    if (sp.observationsCount != null &&
                        sp.observationsCount! > 0)
                      Chip(
                        avatar: Icon(Icons.visibility_rounded,
                            size: 16, color: p.secondaryAccent),
                        label: Text(
                          lang.tr(
                            '${sp.observationsCount} رصد عالمي موثق',
                            '${sp.observationsCount} verified sightings',
                          ),
                        ),
                      )
                    else
                      FutureBuilder<int?>(
                        future: LiveWildlifeService.fetchGbifOccurrenceCount(
                          sp.scientificName,
                        ),
                        builder: (_, countSnap) {
                          final cnt = countSnap.data;
                          if (cnt == null || cnt <= 0) {
                            return const SizedBox.shrink();
                          }
                          return Chip(
                            avatar: Icon(Icons.visibility_rounded,
                                size: 16, color: p.secondaryAccent),
                            label: Text(
                              lang.tr(
                                '$cnt رصد علمي موثق في GBIF',
                                '$cnt verified GBIF records',
                              ),
                            ),
                          );
                        },
                      ),
                    if (sp.iucnStatus != null)
                      Chip(
                        avatar: Icon(Icons.shield_rounded,
                            size: 16, color: p.dangerAccent),
                        label: Text(sp.iucnStatus!),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                if (snap.connectionState == ConnectionState.waiting)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: p.bgCard,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: p.borderSubtle),
                    ),
                    child: Text(
                      snap.data ??
                          lang.tr(
                            'مصنّف علمياً ضمن أرشيف iNaturalist العالمي للمملكة الحيوانية.',
                            'Verified taxon indexed in the global iNaturalist biodiversity archive.',
                          ),
                      style: TextStyle(
                        fontSize: 14.5,
                        height: 1.7,
                        color: p.textPrimary,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = AppScope.of(context).lang;
    final p = AppTheme.paletteOf(context);

    return Scaffold(
      backgroundColor: p.bgDeep,
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.public_rounded, color: p.primaryAccent, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                lang.tr('مستكشف الكوكب الحي (أونلاين)', 'Live Planet Explorer'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    const TextStyle(fontSize: 17.5, fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ),
      body: TopographicBackdrop(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: p.bgCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: p.borderSubtle),
                ),
                child: Row(
                  children: [
                    _LiveTabBtn(
                      active: _tab == 0,
                      icon: Icons.travel_explore_rounded,
                      label: lang.tr('1.5 مليون نوع', '1.5M+ Taxa'),
                      onTap: () => setState(() => _tab = 0),
                    ),
                    _LiveTabBtn(
                      active: _tab == 1,
                      icon: Icons.radar_rounded,
                      label: lang.tr('رصد حي', 'Sightings'),
                      onTap: () {
                        setState(() => _tab = 1);
                        _ensureSightingsLoaded();
                      },
                    ),
                    _LiveTabBtn(
                      active: _tab == 2,
                      icon: Icons.graphic_eq_rounded,
                      label: lang.tr('أصوات البرية', 'Wild Audio'),
                      onTap: () {
                        setState(() => _tab = 2);
                        _ensureAudioLoaded();
                      },
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: switch (_tab) {
                0 => _buildInfiniteSearchTab(lang, p),
                1 => _buildLiveSightingsTab(lang, p),
                _ => _buildWildAudioTab(lang, p),
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfiniteSearchTab(AppLang lang, AppPalette p) {
    final activeGroup = _selectedGroupTaxonId == null
        ? null
        : LiveWildlifeService.animalGroups
            .where((g) => g.taxonId == _selectedGroupTaxonId)
            .firstOrNull;
    final filteredDropdown = _filteredDropdownItems(_searchCtrl.text);
    final scopedAll = _groupScopedDirectory();
    final quickShowcase = scopedAll.take(6).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 36),
      physics: const BouncingScrollPhysics(),
      children: [
        // Restricted Dropdown 1: Taxonomic Animalia Group Selector
        DropdownButtonFormField<int>(
          initialValue: _selectedGroupTaxonId,
          isExpanded: true,
          dropdownColor: p.bgCard,
          decoration: InputDecoration(
            labelText: lang.tr(
              '1️⃣ اختر التصنيف الحيواني (قائمة موثقة)',
              '1️⃣ Pick a Verified Animalia Group',
            ),
            prefixIcon: Icon(Icons.category_rounded, color: p.primaryAccent),
            filled: true,
            fillColor: p.bgCard,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: p.borderSubtle),
            ),
          ),
          hint: Text(
            lang.tr(
              'كل المملكة الحيوانية، السنوريات، الطيور، الحشرات...',
              'Select Animals, Cats, Birds, Fishes, Insects...',
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12.5, color: p.textSecondary),
          ),
          items: LiveWildlifeService.animalGroups
              .map(
                (grp) => DropdownMenuItem<int>(
                  value: grp.taxonId,
                  child: Row(
                    children: [
                      Text(grp.emoji, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          grp.label(lang),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: p.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: (val) {
            if (val != null) _loadTaxonGroup(val, lang);
          },
        ),
        const SizedBox(height: 10),
        // Restricted Dropdown 2: Filterable Animal-Only Dropdown Menu
        TextField(
          controller: _searchCtrl,
          textInputAction: TextInputAction.search,
          onTap: () {
            if (!_dropdownOpen) setState(() => _dropdownOpen = true);
          },
          onChanged: (v) => _onDropdownFilterChanged(v, lang),
          onSubmitted: (v) => _submitRestrictedSelection(v, lang),
          decoration: InputDecoration(
            labelText: activeGroup == null || activeGroup.taxonId == 1
                ? lang.tr(
                    '2️⃣ اختر كائناً من القائمة المنسدلة (مقيد بالحيوانات فقط)',
                    '2️⃣ Pick Creature from Verified Dropdown Menu',
                  )
                : lang.tr(
                    '2️⃣ اختر كائناً داخل «${activeGroup.nameAr}»',
                    '2️⃣ Pick Creature in "${activeGroup.nameEn}"',
                  ),
            hintText: quickShowcase.isNotEmpty
                ? lang.tr(
                    'اضغط لفتح القائمة (${quickShowcase.take(2).map((e) => e.nameAr).join('، ')}...)',
                    'Tap to open menu (${quickShowcase.take(2).map((e) => e.nameEn).join(', ')}...)',
                  )
                : lang.tr(
                    'اضغط لفتح القائمة أو اكتب للتصفية...',
                    'Tap to open menu or type to filter...',
                  ),
            prefixIcon: Icon(Icons.pets_rounded, color: p.primaryAccent),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_searchCtrl.text.isNotEmpty)
                  IconButton(
                    icon: Icon(Icons.close_rounded,
                        size: 18, color: p.textSecondary),
                    onPressed: () {
                      _dropdownDebounce?.cancel();
                      _searchCtrl.clear();
                      setState(() {
                        _liveDropdownSuggestions = const [];
                        _loadingDropdownLive = false;
                        _dropdownOpen = true;
                      });
                    },
                  ),
                IconButton(
                  icon: Icon(
                    _dropdownOpen
                        ? Icons.arrow_drop_up_rounded
                        : Icons.arrow_drop_down_circle_outlined,
                    color: p.primaryAccent,
                  ),
                  onPressed: () =>
                      setState(() => _dropdownOpen = !_dropdownOpen),
                ),
              ],
            ),
            filled: true,
            fillColor: p.bgCard,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: p.borderSubtle),
            ),
          ),
        ),
        // Inline Restricted Dropdown List
        if (_dropdownOpen)
          Container(
            margin: const EdgeInsets.only(top: 6),
            constraints: const BoxConstraints(maxHeight: 260),
            decoration: BoxDecoration(
              color: p.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: p.primaryAccent.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: p.primaryAccent.withValues(alpha: 0.1),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(15),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.verified_user_rounded,
                          size: 15, color: p.primaryAccent),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          activeGroup == null || activeGroup.taxonId == 1
                              ? lang.tr(
                                  'قائمة الكائنات الموثقة فقط (${filteredDropdown.length})',
                                  'Verified Animalia Dropdown (${filteredDropdown.length})',
                                )
                              : lang.tr(
                                  'قائمة ${activeGroup.nameAr} الموثقة (${filteredDropdown.length})',
                                  'Verified ${activeGroup.nameEn} (${filteredDropdown.length})',
                                ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: p.primaryAccent,
                          ),
                        ),
                      ),
                      if (_loadingDropdownLive)
                        const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                    ],
                  ),
                ),
                if (filteredDropdown.isEmpty && !_loadingDropdownLive)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      lang.tr(
                        'لا يوجد كائن بهذا الاسم في القائمة الموثقة — البحث مقيّد بالحيوانات فقط، اختر من القائمة أو حدد تصنيفاً حيوانياً أعلاه.',
                        'No matching creature found — search is restricted to verified animals only.',
                      ),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: p.textSecondary),
                    ),
                  )
                else
                  Flexible(
                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      itemCount: filteredDropdown.take(40).length,
                      separatorBuilder: (_, _) => Divider(
                        height: 1,
                        color: p.borderSubtle.withValues(alpha: 0.5),
                      ),
                      itemBuilder: (_, idx) {
                        final entry = filteredDropdown[idx];
                        return ListTile(
                          dense: true,
                          visualDensity: VisualDensity.compact,
                          onTap: () => _selectDropdownAnimal(entry, lang),
                          leading: Icon(
                            entry.isLiveSuggestion
                                ? Icons.public_rounded
                                : Icons.pets_rounded,
                            size: 18,
                            color: p.primaryAccent,
                          ),
                          title: Text(
                            lang.tr(entry.nameAr, entry.nameEn),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: p.textPrimary,
                            ),
                          ),
                          subtitle: Text(
                            '${entry.scientificQuery} • ${lang.tr(entry.groupAr, entry.groupEn)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: p.textSecondary,
                            ),
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: entry.isLiveSuggestion
                                  ? p.secondaryAccent.withValues(alpha: 0.16)
                                  : p.primaryAccent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              entry.isLiveSuggestion
                                  ? lang.tr('أونلاين', 'LIVE')
                                  : lang.tr('موثق', 'CURATED'),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                color: entry.isLiveSuggestion
                                    ? p.secondaryAccent
                                    : p.primaryAccent,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final item in quickShowcase)
              ActionChip(
                avatar: Icon(Icons.bolt_rounded,
                    size: 15, color: p.primaryAccent),
                label: Text(lang.tr(item.nameAr, item.nameEn)),
                onPressed: () => _selectDropdownAnimal(item, lang),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (_searchingSpecies)
          const Padding(
            padding: EdgeInsets.all(40),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (!_speciesTouched)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: p.bgCard,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: p.borderSubtle),
            ),
            child: Column(
              children: [
                Icon(Icons.travel_explore_rounded,
                    size: 46, color: p.primaryAccent),
                const SizedBox(height: 10),
                Text(
                  lang.tr(
                    'مستكشف المملكة الحيوانية المقيّد والموثق (1.5 مليون نوع)',
                    'Verified Animalia Taxonomy Explorer (1.5M+ Species)',
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w900,
                    color: p.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  lang.tr(
                    'اختر تصنيفاً حيوانياً أو كائناً من القائمة المنسدلة أعلاه لعرض أنواعه وصوره الموثقة مباشرة من أرشيف iNaturalist وGBIF العلمي — البحث مخصص للكائنات الحية فقط.',
                    'Select an animal group or creature from the dropdown menus above to inspect verified Animalia species, photos, and sightings from iNaturalist & GBIF.',
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.5, color: p.textSecondary),
                ),
              ],
            ),
          )
        else if (_speciesResults.isEmpty) ...[
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: p.bgCard,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: (_speciesStatus == LiveSearchStatus.blocked
                        ? p.dangerAccent
                        : p.primaryAccent)
                    .withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              children: [
                Icon(
                  switch (_speciesStatus) {
                    LiveSearchStatus.blocked => Icons.shield_rounded,
                    LiveSearchStatus.offline => Icons.wifi_off_rounded,
                    LiveSearchStatus.restricted => Icons.checklist_rounded,
                    _ => Icons.search_off_rounded,
                  },
                  size: 38,
                  color: _speciesStatus == LiveSearchStatus.blocked
                      ? p.dangerAccent
                      : p.primaryAccent,
                ),
                const SizedBox(height: 10),
                Text(
                  switch (_speciesStatus) {
                    LiveSearchStatus.blocked => lang.tr(
                        'هذا البحث غير مسموح — الموسوعة مقيّدة بالحيوانات والكائنات الحية فقط.',
                        'Query blocked — encyclopedia search is strictly family-safe and Animalia-only.',
                      ),
                    LiveSearchStatus.restricted => lang.tr(
                        'البحث مقيّد بقائمة الحيوانات الموثقة فقط — اختر كائناً أو تصنيفاً من القائمة المنسدلة أعلاه.',
                        'Search is restricted to verified creatures only — please choose a species or group from the dropdown menu above.',
                      ),
                    LiveSearchStatus.offline => lang.tr(
                        'تعذر الوصول لخوادم iNaturalist وGBIF حالياً — يمكنك تصفح الكائنات الأوفلاين بالأسفل.',
                        'Could not reach iNaturalist & GBIF servers right now — browse offline species below.',
                      ),
                    _ => lang.tr(
                        'لم نعثر على نتائج مطابقة تماماً — اختر كائناً آخر أو فئة أوسع من القائمة المنسدلة.',
                        'No exact matching Animalia records found — pick another option from the dropdown menu.',
                      ),
                  },
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: p.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          if (_offlineFallbackAnimals.isNotEmpty) ...[
            const SizedBox(height: 12),
            ..._offlineFallbackAnimals.map(
              (a) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: p.bgCard,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: p.borderSubtle),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          a.imageAsset,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              a.name(lang),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                                color: p.textPrimary,
                              ),
                            ),
                            Text(
                              a.scientific,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontStyle: FontStyle.italic,
                                color: p.primaryAccent,
                              ),
                            ),
                            Text(
                              '${a.category.label(lang)} • ${lang.tr('نسخة أوفلاين موثقة', 'Verified Offline Taxon')}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                color: p.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ] else
          ..._speciesResults.map(
            (sp) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _openLiveSpeciesSheet(context, sp, lang),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: p.bgCard,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: p.borderSubtle),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: sp.photoUrl != null
                            ? Image.network(
                                sp.photoUrl!,
                                width: 64,
                                height: 64,
                                cacheWidth: 160,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  width: 64,
                                  height: 64,
                                  color: p.bgElevated,
                                  child: Icon(Icons.pets_rounded,
                                      color: p.primaryAccent),
                                ),
                              )
                            : Container(
                                width: 64,
                                height: 64,
                                color: p.bgElevated,
                                child: Icon(Icons.pets_rounded,
                                    color: p.primaryAccent),
                              ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              sp.commonName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w900,
                                color: p.textPrimary,
                              ),
                            ),
                            Text(
                              sp.scientificName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontStyle: FontStyle.italic,
                                color: p.primaryAccent,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              sp.observationsCount != null &&
                                      sp.observationsCount! > 0
                                  ? lang.tr(
                                      '${sp.iconicGroup} • ${sp.observationsCount} رصد عالمي موثق',
                                      '${sp.iconicGroup} • ${sp.observationsCount} verified sightings',
                                    )
                                  : lang.tr(
                                      '${sp.iconicGroup} • سجل علمي حيواني موثق',
                                      '${sp.iconicGroup} • Verified Zoological Taxon',
                                    ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                color: p.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios_rounded,
                          size: 15, color: p.textSecondary),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLiveSightingsTab(AppLang lang, AppPalette p) {
    final presets = [
      ('Red Sea', lang.tr('البحر الأحمر', 'Red Sea')),
      ('Egypt', lang.tr('مصر', 'Egypt')),
      ('Saudi Arabia', lang.tr('السعودية', 'Arabia')),
      ('Amazon', lang.tr('الأمازون', 'Amazon')),
      ('Kenya', lang.tr('كينيا', 'Kenya')),
      ('Australia', lang.tr('أستراليا', 'Australia')),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 36),
      physics: const BouncingScrollPhysics(),
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _sightingCtrl,
                textInputAction: TextInputAction.search,
                onSubmitted: (v) => _loadSightings(place: v),
                decoration: InputDecoration(
                  hintText: lang.tr(
                    'ابحث باسم منطقة أو كائن (مثل: Egypt أو Shark)...',
                    'Filter by region or species (e.g. Egypt, Shark)...',
                  ),
                  prefixIcon:
                      Icon(Icons.location_on_rounded, color: p.primaryAccent),
                  filled: true,
                  fillColor: p.bgCard,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: p.borderSubtle),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: () => _loadSightings(place: _sightingCtrl.text),
              child: Icon(Icons.radar_rounded,
                  color: p.isDark ? const Color(0xFF1A1204) : Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final pr in presets)
              ActionChip(
                label: Text(pr.$2),
                onPressed: () {
                  _sightingCtrl.text = pr.$1;
                  _loadSightings(place: pr.$1);
                },
              ),
          ],
        ),
        const SizedBox(height: 14),
        // Live Vector Coordinate Radar Canvas
        Container(
          height: 158,
          decoration: BoxDecoration(
            color: p.bgCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: p.borderSubtle),
          ),
          clipBehavior: Clip.antiAlias,
          child: RepaintBoundary(
            child: CustomPaint(
              painter: _SightingsWorldPainter(
                sightings: _sightings,
                dotColor: p.primaryAccent,
                gridColor: p.borderSubtle,
              ),
              child: Align(
                alignment: AlignmentDirectional.topStart,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: p.bgDeep.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      lang.tr(
                        '${_sightings.length} نقطة رصد علمية حية',
                        '${_sightings.length} Live Field Coordinates',
                      ),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: p.primaryAccent,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        if (_loadingSightings)
          const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_sightings.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                lang.tr(
                  'تعذر جلب المشاهدات الحية — تأكد من الاتصال بالإنترنت.',
                  'Unable to fetch live sightings right now — check connection.',
                ),
                style: TextStyle(color: p.textSecondary),
              ),
            ),
          )
        else
          ..._sightings.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: p.bgCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: p.borderSubtle),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: s.photoUrl != null
                          ? Image.network(
                              s.photoUrl!,
                              width: 60,
                              height: 60,
                              cacheWidth: 160,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                width: 60,
                                height: 60,
                                color: p.bgElevated,
                                child: Icon(Icons.photo_camera_rounded,
                                    color: p.primaryAccent),
                              ),
                            )
                          : Container(
                              width: 60,
                              height: 60,
                              color: p.bgElevated,
                              child: Icon(Icons.photo_camera_rounded,
                                  color: p.primaryAccent),
                            ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.speciesName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                              color: p.textPrimary,
                            ),
                          ),
                          Text(
                            s.placeName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: p.primaryAccent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${s.observedOn}  •  @${s.observer}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.5,
                              color: p.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildWildAudioTab(AppLang lang, AppPalette p) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 36),
      physics: const BouncingScrollPhysics(),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: p.bgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: p.primaryAccent.withValues(alpha: 0.35)),
          ),
          child: Row(
            children: [
              Icon(Icons.spatial_audio_off_rounded,
                  color: p.primaryAccent, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lang.tr('مكتبة الأصوات البرية الحقيقية',
                          'Real Wildlife Field Recordings'),
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w900,
                        color: p.textPrimary,
                      ),
                    ),
                    Text(
                      lang.tr(
                        'تسجيلات صوتية طبيعية مباشرة من أرشيف Xeno-canto وWikimedia Sound.',
                        'Authentic calls streamed live from Xeno-canto & Wikimedia Sound.',
                      ),
                      style: TextStyle(fontSize: 11.5, color: p.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (int i = 0; i < _audioPresets.length; i++)
              ChoiceChip(
                selected: _selectedAudioPreset == i,
                label: Text(
                  lang.tr(_audioPresets[i].$3, _audioPresets[i].$4),
                ),
                onSelected: (_) => _loadAudioPreset(i),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (_loadingAudio)
          const Padding(
            padding: EdgeInsets.all(36),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_audioTracks.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                lang.tr(
                  'تعذر جلب التسجيلات — تأكد من الاتصال بالإنترنت أو اختر كائناً آخر.',
                  'No recordings found right now — check connection or choose another species.',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(color: p.textSecondary),
              ),
            ),
          )
        else
          ..._audioTracks.map((t) {
            final playing = _playingUrl == t.url;
            final buffering = _bufferingUrl == t.url;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: playing
                      ? p.primaryAccent.withValues(alpha: 0.14)
                      : p.bgCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: playing ? p.primaryAccent : p.borderSubtle,
                  ),
                ),
                child: Row(
                  children: [
                    IconButton.filled(
                      onPressed: buffering ? null : () => _togglePlayTrack(t),
                      style: IconButton.styleFrom(
                        backgroundColor: p.primaryAccent,
                        foregroundColor:
                            p.isDark ? const Color(0xFF1A1204) : Colors.white,
                      ),
                      icon: buffering
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: Colors.white,
                              ),
                            )
                          : Icon(
                              playing
                                  ? Icons.stop_rounded
                                  : Icons.play_arrow_rounded,
                            ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2.5),
                            decoration: BoxDecoration(
                              color: p.primaryAccent.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              t.callContext(lang),
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w900,
                                color: p.primaryAccent,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            t.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: p.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${t.source}${t.location.isEmpty ? '' : ' • ${t.location}'}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: p.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (playing)
                      Icon(Icons.graphic_eq_rounded, color: p.primaryAccent),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}

class _LiveTabBtn extends StatelessWidget {
  final bool active;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _LiveTabBtn({
    required this.active,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = AppTheme.paletteOf(context);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          decoration: BoxDecoration(
            color: active ? p.primaryAccent : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 15,
                color: active
                    ? (p.isDark ? const Color(0xFF1A1204) : Colors.white)
                    : p.textSecondary,
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: active
                        ? (p.isDark ? const Color(0xFF1A1204) : Colors.white)
                        : p.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SightingsWorldPainter extends CustomPainter {
  final List<LiveSighting> sightings;
  final Color dotColor;
  final Color gridColor;

  const _SightingsWorldPainter({
    required this.sightings,
    required this.dotColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.45)
      ..strokeWidth = 0.8;

    for (int i = 1; i < 6; i++) {
      final x = size.width * (i / 6);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (int i = 1; i < 4; i++) {
      final y = size.height * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final glowPaint = Paint()..color = dotColor.withValues(alpha: 0.25);
    final corePaint = Paint()..color = dotColor;

    for (final s in sightings) {
      if (s.lat == null || s.lng == null) continue;
      final nx = ((s.lng! + 180.0) / 360.0).clamp(0.03, 0.97);
      final ny = ((90.0 - s.lat!) / 180.0).clamp(0.06, 0.94);
      final pt = Offset(nx * size.width, ny * size.height);
      canvas.drawCircle(pt, 9, glowPaint);
      canvas.drawCircle(pt, 3.8, corePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SightingsWorldPainter oldDelegate) =>
      oldDelegate.sightings != sightings ||
      oldDelegate.dotColor != dotColor ||
      oldDelegate.gridColor != gridColor;
}

