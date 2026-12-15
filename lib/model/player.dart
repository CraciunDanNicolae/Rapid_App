class Player {
  final String nume;
  final String imageURL;
  Player({
    required this.imageURL,
    required this.nume,
  });

  @override
  String toString() => 'Player(nume: $nume, imageURL: $imageURL)';

  factory Player.fromJson(Map<String, dynamic> json){
      return Player(imageURL: json["imageURL"], nume: json["name"]);
  }
}
