import 'dart:convert';
import 'dart:io';

File _resolveStateFile() {
  final appData =
      Platform.environment['APPDATA'] ??
      Platform.environment['LOCALAPPDATA'] ??
      Platform.environment['HOME'];
  if (appData != null && appData.isNotEmpty) {
    final dir = Directory('$appData${Platform.pathSeparator}WildpediaApp');
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }
    return File('${dir.path}${Platform.pathSeparator}state.json');
  }
  return File(
    '${Directory.systemTemp.path}${Platform.pathSeparator}wildpedia_state.json',
  );
}

Future<Map<String, dynamic>> loadPersistedState() async {
  try {
    final file = _resolveStateFile();
    if (!file.existsSync()) return {};
    final raw = await file.readAsString();
    final decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) return decoded;
  } catch (_) {}
  return {};
}

Future<void> savePersistedState(Map<String, dynamic> data) async {
  try {
    final file = _resolveStateFile();
    await file.writeAsString(jsonEncode(data));
  } catch (_) {}
}
