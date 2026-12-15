import 'dart:convert';

import 'package:fc_rapid/model/Post.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;

class PostsProvider extends StateNotifier<List<Post>> {
  PostsProvider() : super(List.empty());
  Future<void> getAllPosts(PostCategories? category) async {
    final uri = Uri.https(
      "rapid-forum.onrender.com",
      "/api/forum/getPosts",
      category != null ? {"category": category.name} : null,
    );
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      state = body.map((json) => Post.fromJson(json)).toList();
    }
  }

  Future<void> getUsersPosts(int id) async {
    final uri = Uri.https(
      "rapid-forum.onrender.com",
      "/api/forum/getUsersPosts",
      {"posterId": id.toString()},
    );
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      state = body.map((json) => Post.fromJson(json)).toList();
    }
  }

  Future<void> updatePosts(
    String newName,
    int posterId,
    String imageURL,
  ) async {
    final uri = Uri.https(
      "rapid-forum.onrender.com",
      "/api/forum/updatePosts",
      {
        'newName': newName,
        'posterId': posterId.toString(),
        'newImageUrl': imageURL,
      },
    );
    final response = await http.put(uri);
    if (response.statusCode == 200) {
      print("Modificarea a fost realizata cu succes");
    }
  }

  Future<bool> addPost(String imageURL, String posterName, int posterId, PostCategories category, String question) async {
    final uri = Uri.https("rapid-forum.onrender.com", "/api/forum/addPost");
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'imageURL': imageURL,
        'posterName': posterName,
        'posterId': posterId,
        'category': category.name,
        'question': question,
      }),
    );
    print('addPost status: ${response.statusCode}');
    print('addPost body: ${response.body}');
    if (response.statusCode == 200) {
      final Post newPost = Post.fromJson(jsonDecode(response.body));
      state = [...state, newPost];
      return true;
    }
    return false;
  }
}

final postsProvider = StateNotifierProvider<PostsProvider, List<Post>>(
  (ref) => PostsProvider(),
);
