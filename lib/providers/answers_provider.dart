import 'dart:convert';

import 'package:fc_rapid/model/Answer.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;

class AnswersProvider extends StateNotifier<List<Answer>>{
  AnswersProvider() : super(List.empty());

  void clearAnswers() {
    state = [];
  }

  Future<void> getPostsAnswers(int postId) async{
    final uri = Uri.https("rapid-forum.onrender.com", "/api/forum/getAnswers", {"postId":postId.toString()});
    final response = await http.get(uri);
    if(response.statusCode == 200){
      List<dynamic> data = jsonDecode(response.body);
      state = data.map((answer) => Answer.fromJson(answer)).toList();
    }
  }

  Future<bool> addAnswer(String imageURL, String userName, int userId, String content, int postId) async {
    final uri = Uri.https("rapid-forum.onrender.com", "/api/forum/addAnswer");
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'imageURL': imageURL,
        'userName': userName,
        'userId': userId,
        'content': content,
        'postId': postId,
      }),
    );
    if (response.statusCode == 200) {
      final Answer newAnswer = Answer.fromJson(jsonDecode(response.body));
      state = [...state, newAnswer];
      return true;
    }
    return false;
  }

  Future<void> updateAnswers(
    String newName,
    int userId,
    String imageURL,
  ) async {
    final uri = Uri.https(
      "rapid-forum.onrender.com",
      "/api/forum/updateAnswers",
      {
        'newName': newName,
        'userId': userId.toString(),
        'newImageUrl': imageURL,
      },
    );
    final response = await http.put(uri);
    if (response.statusCode == 200) {
      print("Modificarea a fost realizata cu succes");
    }
  }
}

final answersProvider = StateNotifierProvider<AnswersProvider,List<Answer>>(
  (ref) => AnswersProvider(),
);