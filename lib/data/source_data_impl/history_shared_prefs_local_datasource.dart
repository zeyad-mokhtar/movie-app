import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class History {
  static Future<void> saveMovieToHistory({
    required int id,
    required String title,
    required double rating,
    required String image,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('movie_history') ?? [];

    history.removeWhere((item) {
      final movie = jsonDecode(item);
      return movie['id'] == id;
    });

    final movieMap = {
      'id': id,
      'title': title,
      'rating': rating,
      'image': image,
    };
    final movieJson = jsonEncode(movieMap);

    history.insert(0, movieJson);

    if (history.length > 20) {
      history.clear();
    }

    await prefs.setStringList('movie_history', history);
  }
}
