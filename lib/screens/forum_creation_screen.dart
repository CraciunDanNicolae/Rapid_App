import 'package:fc_rapid/model/AuthResponse.dart';
import 'package:fc_rapid/model/Post.dart';
import 'package:fc_rapid/providers/authentification_provider.dart';
import 'package:fc_rapid/providers/posts_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ForumCreationScreen extends ConsumerStatefulWidget {
  const ForumCreationScreen({super.key});

  @override
  ConsumerState<ForumCreationScreen> createState() =>
      _ForumCreationScreenState();
}

class _ForumCreationScreenState extends ConsumerState<ForumCreationScreen> {
  GlobalKey<FormState> localkey = GlobalKey<FormState>();
  String selectedQuestion = "";
  bool isLoading = false;
  PostCategories questionCategory = PostCategories.GAMES;
  bool? postAdded = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Ask the community"),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Form(
                  key: localkey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20,
                    children: [
                      Text(
                        "New post",
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Question",
                          hintText: "What would you like to ask?",
                          prefixIcon: Icon(Icons.help_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        maxLength: 200,
                        maxLines: 3,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Intrebarea trebuie sa contina text";
                          }
                          if (value.contains(" pula ") ||
                              value.contains(" muie ") ||
                              value.contains(" nigga ") ||
                              value.contains(" nigger ") ||
                              value.contains(" tigani ") ||
                              value.contains(" fut ")) {
                            return "Cuvintele obscene sau insultere rasiale nu sunt permise";
                          }
                          if (value.length <= 5) {
                            return "Intrebarea trebuie sa aiba macar 5 caractere";
                          }
                          return null;
                        },
                        onChanged: (value) => selectedQuestion = value,
                      ),
                      DropdownButtonFormField<PostCategories>(
                        value: questionCategory,
                        decoration: InputDecoration(
                          labelText: "Category",
                          prefixIcon: Icon(Icons.category_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        items: PostCategories.values
                            .map((cat) => DropdownMenuItem(
                                  value: cat,
                                  child: Text(cat.name),
                                ))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) setState(() => questionCategory = value);
                        },
                      ),
                      SafeArea(
                        top: false,
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              if (!localkey.currentState!.validate()) return;
                              setState(() => isLoading = true);
                              AuthResponse? user = ref.read(authentificationProvider);
                              if (user != null) {
                                postAdded = await ref
                                    .read(postsProvider.notifier)
                                    .addPost(
                                      user.profileImageUrl,
                                      user.username,
                                      user.userId,
                                      questionCategory,
                                      selectedQuestion,
                                    );
                                if (!mounted) return;
                                setState(() => isLoading = false);
                                if (postAdded == true) {
                                  Navigator.of(context).pop();
                                } else {
                                  ScaffoldMessenger.of(context).clearSnackBars();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Eroare la adaugarea postarii")),
                                  );
                                }
                              }
                            },
                            icon: Icon(Icons.send),
                            label: Text("Post question"),
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
