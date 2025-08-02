// import 'dart:convert';
//
// import 'package:shared_preferences/shared_preferences.dart';
//
// class History {
//   Future<void> saveMovieToHistory({
//     required String token,
//     required int id,
//     required String title,
//     required double rating,
//     required String image,
//   }) async {
//     final prefs = await SharedPreferences.getInstance();
//     List<String> history = prefs.getStringList('movie_history$token') ?? [];
//
//     // حذف التكرار (لو الفيلم مضاف قبل كده)
//     history.removeWhere((item) {
//       final movie = jsonDecode(item);
//       return movie['id'] == id;
//     });
//
//     // تحويل الفيلم لـ JSON String
//     final movieMap = {
//       "token": token,
//       'id': id,
//       'title': title,
//       'rating': rating,
//       'image': image,
//     };
//     final movieJson = jsonEncode(movieMap);
//
//     // ضيفه في أول القائمة
//     history.insert(0, movieJson);
//
//     // حافظ على الحد الأقصى 40 فيلم
//     if (history.length > 20) {
//       history = history.sublist(0, 20);
//     }
//
//     await prefs.setStringList('movie_history$token', history);
//   }
// }
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class History {
  Future<void> saveMovieToHistory({
    required int id,
    required String title,
    required double rating,
    required String image,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('movie_history') ?? [];

    // حذف التكرار (لو الفيلم مضاف قبل كده)
    history.removeWhere((item) {
      final movie = jsonDecode(item);
      return movie['id'] == id;
    });

    // تحويل الفيلم لـ JSON String
    final movieMap = {
      'id': id,
      'title': title,
      'rating': rating,
      'image': image,
    };
    final movieJson = jsonEncode(movieMap);

    // ضيفه في أول القائمة
    history.insert(0, movieJson);

    // حافظ على الحد الأقصى 20 فيلم
    if (history.length > 20) {
      history = history.sublist(0, 20);
    }

    await prefs.setStringList('movie_history', history);
  }
}
