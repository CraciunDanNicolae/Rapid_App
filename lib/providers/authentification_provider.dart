import 'dart:convert';
import 'dart:io';

import 'package:fc_rapid/model/AuthResponse.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;

class AuthentificationProvider extends StateNotifier<AuthResponse?> {
  AuthentificationProvider() : super(null);

  Future<void> login(String email, String password) async {
    final uri = Uri.https("fcrapid-auth.onrender.com", "/api/auth/login");
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      state = AuthResponse.fromJson(jsonDecode(response.body));
    }
  }

  void logout() {
    state = null;
  }

  void updateState(AuthResponse updated) {
    state = updated;
  }

  Future<String?> uploadProfileImage(File imageFile) async {
    final uri = Uri.https("fcrapid-auth.onrender.com", "/api/auth/uploadPicture");
    final request = http.MultipartRequest('POST', uri);
    request.headers['Authorization'] = 'Bearer ${state!.token}';
    request.files.add(await http.MultipartFile.fromPath('image', imageFile.path));

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      print('uploadProfileImage status: ${response.statusCode}');
      print('uploadProfileImage body: ${response.body}');
      if (response.statusCode == 200) {
        return response.body;
      }
      return null;
    } catch (e) {
      print('uploadProfileImage error: $e');
      return null;
    }
  }

  Future<void> updateUser(String newUsername, String newEmail, String imageUrl) async {
    final uri = Uri.https("fcrapid-auth.onrender.com", "/api/auth/update");
    final response = await http.put(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${state!.token}',
      },
      body: jsonEncode({'username': newUsername, 'email': newEmail, 'imageURL': imageUrl}),
    );
    print('updateUser status: ${response.statusCode}');
    print('updateUser body: ${response.body}');
    if (response.statusCode == 200) {
      state = AuthResponse.fromJson(jsonDecode(response.body));
    }
  }

  Future<void> register(String username, String email, String password) async {
    final uri = Uri.https("fcrapid-auth.onrender.com", "/api/auth/register");
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
        'username': username,
      }),
    );

    if (response.statusCode == 200) {
      state = AuthResponse.fromJson(jsonDecode(response.body));
    }
  }
}

final authentificationProvider =
    StateNotifierProvider<AuthentificationProvider, AuthResponse?>(
      (ref) => AuthentificationProvider(),
    );
