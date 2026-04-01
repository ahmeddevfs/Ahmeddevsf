class M3UParser {
  static List<Map<String, String>> parse(String rawData) {
    final List<Map<String, String>> streams = [];
    final lines = rawData.split('\n');

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      if (line.startsWith('#EXTINF:')) {
        final name = line.split(',').last;
        if (i + 1 < lines.length) {
          final url = lines[i + 1].trim();
          if (url.startsWith('http')) {
            streams.add({
              'name': name,
              'url': url,
              'logo': _extractAttribute(line, 'tvg-logo="'),
              'group': _extractAttribute(line, 'group-title="'),
            });
          }
        }
      }
    }
    return streams;
  }

  static String _extractAttribute(String line, String attribute) {
    if (!line.contains(attribute)) return "";
    final start = line.indexOf(attribute) + attribute.length;
    final end = line.indexOf('"', start);
    return line.substring(start, end);
  }
}
import 'package:flutter/material.dart';

class AppTheme {
  static const Color backgroundColor = Color(0xFF0F0F0F);
  static const Color surfaceColor = Color(0xFF1E1E1E);
  static const Color primaryAccent = Color(0xFF7B61FF);
  
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF7B61FF), Color(0xFF00D1FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData darkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: backgroundColor,
    cardColor: surfaceColor,
    colorScheme: ColorScheme.dark(
      primary: primaryAccent,
      surface: surfaceColor,
    ),
  );
}
import 'package:video_player/video_player.dart';

class IPTVPlayerController {
  VideoPlayerController? _controller;

  Future<VideoPlayerController?> initialize(String url) async {
    try {
      _controller = VideoPlayerController.networkUrl(Uri.parse(url));
      await _controller!.initialize();
      _controller!.play();
      return _controller;
    } catch (e) {
      return null;
    }
  }

  void dispose() {
    _controller?.dispose();
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;

class XtreamClient {
  final String baseUrl;
  final String username;
  final String password;

  XtreamClient({
    required this.baseUrl,
    required this.username,
    required this.password,
  });

  Future<Map<String, dynamic>?> authenticate() async {
    final url = '$baseUrl/player_api.php?username=$username&password=$password';
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return null;
  }
}
