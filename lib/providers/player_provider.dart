import 'dart:convert';

import 'package:fc_rapid/model/player.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class PlayerProvider extends StateNotifier<List<Player>> {
  PlayerProvider() : super([]);

  Future<void> getPlayers() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString('players');
    final lastFetch = prefs.getInt('players_timestamp') ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch;

  if(cached != null && (now - lastFetch) < 3600000){
   state = (jsonDecode(cached) as List).map((e) => Player.fromJson(e)).toList();
    return; 
  }
    final url = Uri.https('rapidapi-leqa.onrender.com', '/api/players');
    
     try {
      final response = await http.get(url).timeout(const Duration(seconds: 120));
      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);
        prefs.setString('players', response.body);
        prefs.setInt('players_timestamp', now);
        List<Player> players = (data as List)
            .map((element) => Player(
                  imageURL: element["imageURL"] ?? '',
                  nume: element["name"] ?? '',
                ))
            .toList();
        state = players;
      }
    } catch (e) {
      print('Error getPlayers: $e');
      state = [];
    }
  }
}

final playerProvider = StateNotifierProvider<PlayerProvider, List<Player>>(
  (ref) => PlayerProvider(),
);
