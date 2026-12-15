import 'dart:io';

import 'package:fc_rapid/model/AuthResponse.dart';
import 'package:fc_rapid/providers/answers_provider.dart';
import 'package:fc_rapid/providers/authentification_provider.dart';
import 'package:fc_rapid/providers/posts_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class AccountChange extends ConsumerStatefulWidget {
  const AccountChange({super.key});

  @override
  ConsumerState<AccountChange> createState() => _AccountChangeState();
}

class _AccountChangeState extends ConsumerState<AccountChange> {
  final formKey = GlobalKey<FormState>();
  String selectedUsername = "";
  String selectedEmail = "";
  String? selectedImageUrl;
  File? selectedImageFile;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    final account = ref.read(authentificationProvider);
    if (account != null) {
      selectedUsername = account.username;
      selectedEmail = account.email;
      selectedImageUrl = account.profileImageUrl.isNotEmpty ? account.profileImageUrl : null;
    }
  }

  Future<void> pickAndUploadImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (picked == null) return;

    setState(() => isLoading = true);

    final file = File(picked.path);
    final url = await ref.read(authentificationProvider.notifier).uploadProfileImage(file);

    if (!mounted) return;

    if (url != null) {
      setState(() {
        selectedImageFile = file;
        selectedImageUrl = url;
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Eroare la upload imagine.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    AuthResponse? user = ref.read(authentificationProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Change details")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: formKey,
                child: Column(
                    children: [
                      const SizedBox(height: 32),
                      GestureDetector(
                        onTap: pickAndUploadImage,
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 55,
                              backgroundImage: selectedImageFile != null
                                  ? FileImage(selectedImageFile!)
                                  : (selectedImageUrl != null
                                      ? NetworkImage(selectedImageUrl!) as ImageProvider
                                      : null),
                              child: (selectedImageFile == null && selectedImageUrl == null)
                                  ? Icon(Icons.account_circle, size: 70)
                                  : null,
                            ),
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: Theme.of(context).colorScheme.primary,
                              child: Icon(Icons.edit, size: 18, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      TextFormField(
                        initialValue: selectedUsername,
                        decoration: InputDecoration(
                          label: Text("Username"),
                          prefixIcon: Icon(Icons.person),
                        ),
                        maxLength: 50,
                        validator: (value) {
                          if (value == null || value.length <= 1) {
                            return "Username-ul trebuie să aibă minim 2 caractere";
                          }
                          return null;
                        },
                        onSaved: (value) => selectedUsername = value!,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        initialValue: selectedEmail,
                        decoration: InputDecoration(
                          label: Text("Email"),
                          prefixIcon: Icon(Icons.email),
                        ),
                        maxLength: 50,
                        validator: (value) {
                          if (value == null || value.length <= 1) {
                            return "Email-ul trebuie să aibă minim 2 caractere";
                          }
                          return null;
                        },
                        onSaved: (value) => selectedEmail = value!,
                      ),
                      const Spacer(),
                      SafeArea(
                        top: false,
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              if (!formKey.currentState!.validate()) return;
                              formKey.currentState!.save();
                              setState(() => isLoading = true);

                              await ref.read(authentificationProvider.notifier)
                                  .updateUser(selectedUsername, selectedEmail, selectedImageUrl ?? "");
                              await ref.read(postsProvider.notifier).updatePosts(selectedUsername, user!.userId, selectedImageUrl ?? "");
                              await ref.read(answersProvider.notifier).updateAnswers(selectedUsername, user.userId, selectedImageUrl ?? "");

                              if (!mounted) return;

                              final updated = ref.read(authentificationProvider);
                              if (updated != null) {
                                Navigator.of(context).pop();
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("A apărut o eroare. Încearcă din nou.")),
                                );
                                setState(() => isLoading = false);
                              }
                            },
                            icon: Icon(Icons.save),
                            label: Text("Salvează"),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
              ),
            ),
    );
  }
}
