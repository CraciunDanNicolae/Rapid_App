import 'dart:convert';

import 'package:fc_rapid/model/news.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class NewsProvider extends StateNotifier<List<News>> {
  NewsProvider() : super([]);

  Future<void> getNews() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString('news');
    final lastFetch = prefs.getInt('news_timestamp') ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch;

    if (cached != null && (now - lastFetch) < 3600000) {
      state = (jsonDecode(cached) as List).map((e) => News.fromJson(e)).toList();
      return;
    }

    final url = Uri.https('newsapi-7859.onrender.com', '/api/news');
    try {
      final response = await http.get(url).timeout(Duration(seconds: 120));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        prefs.setString('news', response.body);
        prefs.setInt('news_timestamp', now);
        state = (data as List).map((e) => News.fromJson(e)).toList();
      }
    } catch (e) {
      print('Error getNews: $e');
      state = [];
    }
  }
}

final newsProvider = StateNotifierProvider<NewsProvider, List<News>>(
  (ref) => NewsProvider(),
);
