import 'dart:convert';
import 'package:fc_rapid/model/match.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;

class ResultsProvider extends StateNotifier<List<Matche>> {
  ResultsProvider() : super([]);
  Future<void> getResults() async {
    final url = Uri.https('rapidapi-leqa.onrender.com', '/api/last-matches');
    try {
      final response = await http.get(url).timeout(Duration(minutes: 5));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List<Matche> results = (data as List).map((element) {
          return Matche(
            team1: element['team1'],
            team2: element['team2'],
            team1URL: element['team1URL'],
            team2URL: element['team2URL'],
            date: element['date'],
            home: element['home'],
            matchType: element['matchType'],
            homeGoals: element['homeGoals'],
            awayGoals: element['awayGoals'],
          );
        }).toList();
        state = results;
      }
    } catch (e) {
      state = [];
    }
  }
}

final resultsProvider = StateNotifierProvider<ResultsProvider, List<Matche>>(
  (ref) => ResultsProvider(),
);
