import 'dart:convert';
import 'package:fc_rapid/model/match.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class NextMatchProvider extends StateNotifier<Matche?> {
  NextMatchProvider() : super(null);

  Future<void> getNextMatch() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString('next_match');
    final lastFetch = prefs.getInt('next_match_timestamp') ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch;

    if (cached != null && (now - lastFetch) < 3600000) {
      state = Matche.fromJson(jsonDecode(cached));
      return;
    }

    final url = Uri.https('rapidapi-leqa.onrender.com', '/api/next-match');
    try {
      final response = await http.get(url).timeout(Duration(seconds: 120));
      if (response.statusCode == 200) {
        prefs.setString('next_match', response.body);
        prefs.setInt('next_match_timestamp', now);
        state = Matche.fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      state = null;
    }
  }
}

final nextMatchProvider = StateNotifierProvider<NextMatchProvider, Matche?>(
  (ref) => NextMatchProvider(),
);
