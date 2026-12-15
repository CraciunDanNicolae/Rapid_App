import 'package:fc_rapid/model/Answer.dart';
import 'package:fc_rapid/model/AuthResponse.dart';
import 'package:fc_rapid/model/Post.dart';
import 'package:fc_rapid/providers/answers_provider.dart';
import 'package:fc_rapid/providers/authentification_provider.dart';
import 'package:fc_rapid/providers/posts_provider.dart';
import 'package:fc_rapid/widgets/answer_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ForumAnswers extends ConsumerStatefulWidget {
  const ForumAnswers({super.key, required this.forum});
  final Post forum;

  @override
  ConsumerState<ForumAnswers> createState() => _ForumAnswersState();
}

class _ForumAnswersState extends ConsumerState<ForumAnswers> {
  List<Answer> forumAnswers = [];
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(answersProvider.notifier).clearAnswers();
      ref.read(answersProvider.notifier).getPostsAnswers(widget.forum.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    forumAnswers = ref.watch(answersProvider);
    AuthResponse? user = ref.watch(authentificationProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Discussion"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        Row(
                          spacing: 10,
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundImage: widget.forum.imageURL.isNotEmpty
                                  ? NetworkImage(widget.forum.imageURL)
                                  : null,
                              child: widget.forum.imageURL.isEmpty
                                  ? Icon(Icons.account_circle)
                                  : null,
                            ),
                            Text(
                              widget.forum.posterName,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                widget.forum.category.name,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          widget.forum.question,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          "${forumAnswers.length} answers",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Divider(),
                  forumAnswers.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 32),
                          child: Center(
                            child: Column(
                              spacing: 8,
                              children: [
                                Icon(Icons.chat_bubble_outline, size: 48, color: Colors.grey),
                                Text(
                                  "No answers yet. Be the first!",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: forumAnswers.length,
                          itemBuilder: (context, index) =>
                              AnswerCard(answer: forumAnswers[index]),
                        ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: "Write an answer...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      ),
                    ),
                  ),
                  IconButton.filled(
                    onPressed: () async {
                      if (controller.text.trim().isEmpty) return;
                      final success = await ref.read(answersProvider.notifier).addAnswer(
                            user!.profileImageUrl,
                            user.username,
                            user.userId,
                            controller.text,
                            widget.forum.id,
                          );
                      controller.clear();
                      if (success) {
                        ref.read(postsProvider.notifier).getAllPosts(null);
                      }
                    },
                    icon: Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
