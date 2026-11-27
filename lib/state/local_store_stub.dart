final Map<String, dynamic> _memoryCache = {};

Future<Map<String, dynamic>> loadPersistedState() async {
  return Map<String, dynamic>.from(_memoryCache);
}

Future<void> savePersistedState(Map<String, dynamic> data) async {
  _memoryCache
    ..clear()
    ..addAll(data);
}
