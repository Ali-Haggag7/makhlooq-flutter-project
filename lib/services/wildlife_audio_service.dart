import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Reliable Cross-Platform Wildlife Audio Player (Zero pub plugins!).
/// Downloads remote MP3/WAV/M4A to a local disk cache with proper User-Agent,
/// then plays natively:
/// - Android: native android.media.MediaPlayer via MethodChannel.
/// - Windows: native Win32 winmm.dll mciSendString (instant MP3 & WAV playback!).
class WildlifeAudioService {
  WildlifeAudioService._();
  static const _channel = MethodChannel('wildpedia/audio');
  static Process? _winProcess;
  static String? _currentlyPlayingUrl;
  static final HttpClient _http = HttpClient()
    ..connectionTimeout = const Duration(seconds: 7)
    ..autoUncompress = true;

  static String? get currentUrl => _currentlyPlayingUrl;
  static bool get isPlaying => _currentlyPlayingUrl != null;

  static String _inferExtension(String url) {
    final lower = url.toLowerCase();
    if (lower.contains('.wav')) return 'wav';
    if (lower.contains('.m4a')) return 'm4a';
    if (lower.contains('.ogg') || lower.contains('.oga')) return 'ogg';
    return 'mp3';
  }

  static Future<File?> _downloadToCache(String url) async {
    try {
      final dir = Directory(
        '${Directory.systemTemp.path}${Platform.pathSeparator}wildpedia_audio',
      );
      if (!dir.existsSync()) {
        dir.createSync(recursive: true);
      }
      final ext = _inferExtension(url);
      final hash = url.hashCode.abs().toRadixString(36);
      final file = File('${dir.path}${Platform.pathSeparator}trk_$hash.$ext');
      if (file.existsSync() && file.lengthSync() > 4096) {
        return file;
      }

      final req = await _http.getUrl(Uri.parse(url)).timeout(
            const Duration(seconds: 9),
          );
      req.headers.set(
        'User-Agent',
        'WildpediaEncyclopedia/5.0 (Educational Wildlife App)',
      );
      req.followRedirects = true;
      final res = await req.close().timeout(const Duration(seconds: 12));
      if (res.statusCode < 200 || res.statusCode >= 300) {
        return null;
      }
      final bytes = await consolidateHttpClientResponseBytes(res).timeout(
        const Duration(seconds: 12),
      );
      if (bytes.length < 2048) return null;
      await file.writeAsBytes(bytes, flush: true);
      return file;
    } catch (_) {
      return null;
    }
  }

  static Future<bool> playUrl(
    String url, {
    VoidCallback? onCompleted,
  }) async {
    await stop();
    if (kIsWeb) return false;
    try {
      final localFile = await _downloadToCache(url);
      if (localFile == null || !localFile.existsSync()) return false;

      if (Platform.isAndroid) {
        final ok = await _channel.invokeMethod<bool>(
          'playUrl',
          {'url': localFile.path},
        );
        if (ok == true) {
          _currentlyPlayingUrl = url;
          return true;
        }
        return false;
      }

      if (Platform.isWindows) {
        // Win32 winmm.dll mciSendString plays local MP3 & WAV crisply and reliably!
        final safePath = localFile.path.replaceAll('"', '');
        final ext = _inferExtension(url);
        if (ext == 'ogg') {
          // Win32 MCI doesn't decode Vorbis/Ogg natively
          return false;
        }
        final mciType = ext == 'wav' ? 'waveaudio' : 'mpegvideo';
        final script = '''
Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
using System.Text;
public class WpMci {
  [DllImport("winmm.dll", CharSet = CharSet.Auto)]
  public static extern int mciSendString(string cmd, StringBuilder buf, int len, IntPtr cb);
}
"@
\$sb = New-Object System.Text.StringBuilder 256
\$open = [WpMci]::mciSendString('open "$safePath" type $mciType alias wpSnd', \$sb, 256, [IntPtr]::Zero)
if (\$open -ne 0) { exit 2 }
[WpMci]::mciSendString('play wpSnd wait', \$sb, 256, [IntPtr]::Zero) | Out-Null
[WpMci]::mciSendString('close wpSnd', \$sb, 256, [IntPtr]::Zero) | Out-Null
''';
        _winProcess = await Process.start(
          'powershell',
          ['-NoProfile', '-WindowStyle', 'Hidden', '-Command', script],
          runInShell: false,
        );
        _currentlyPlayingUrl = url;
        _winProcess!.exitCode.then((_) {
          if (_currentlyPlayingUrl == url) {
            _currentlyPlayingUrl = null;
            onCompleted?.call();
          }
        });
        return true;
      }
    } catch (_) {}
    return false;
  }

  static Future<void> stop() async {
    _currentlyPlayingUrl = null;
    if (kIsWeb) return;
    try {
      if (Platform.isAndroid) {
        await _channel.invokeMethod('stop');
      } else if (Platform.isWindows) {
        _winProcess?.kill();
        _winProcess = null;
      }
    } catch (_) {}
  }
}
