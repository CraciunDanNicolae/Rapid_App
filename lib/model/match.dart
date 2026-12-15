class Matche {
  final String team1;
  final String team2;
  final int? homeGoals;
  final int? awayGoals;
  final String team1URL;
  final String team2URL;
  final bool home;
  final String date;
  final String matchType;
  Matche({
    required this.team1,
    required this.team2,
    this.homeGoals,
    this.awayGoals,
    required this.team1URL,
    required this.team2URL,
    required this.date,
    required this.home,
    required this.matchType,
  });

  factory Matche.fromJson(Map<String, dynamic> json) {
    return Matche(
      team1: json["team1"],
      team2: json["team2"],
      homeGoals: json["homeGoals"],
      awayGoals: json["awayGoals"],
      team1URL: json["team1URL"],
      team2URL: json["team2URL"],
      date: json["date"],
      home: json["home"],
      matchType: json["matchType"],
    );
  }
}
