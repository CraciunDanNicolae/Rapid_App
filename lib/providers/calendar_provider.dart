import 'dart:convert';

import 'package:fc_rapid/model/match.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;

class CalendarProvider extends StateNotifier<List<Matche>>{
  CalendarProvider(): super([]);
  Future getCalendar() async{
    final uri = Uri.https('rapidapi-leqa.onrender.com', '/api/calendar');
    try{
        final response = await http.get(uri).timeout(Duration(minutes: 5));
        if(response.statusCode == 200){
          final data = jsonDecode(response.body);
          List<Matche> calendar = (data as List).map((element){
            return Matche(
            team1: element['team1'], 
            team2: element['team2'], 
            team1URL: element['team1URL'], 
            team2URL: element['team2URL'], 
            date: element['date'], 
            home: element['home'], 
            matchType: element["matchType"]);
          }).toList();
        state = calendar;
        }
    }
    catch(e){
      state = [];
    }
  }
}

final calendarProvider = StateNotifierProvider<CalendarProvider, List<Matche>>(
  (ref) => CalendarProvider(),
);