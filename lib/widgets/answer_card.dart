import 'package:fc_rapid/model/Answer.dart';
import 'package:fc_rapid/model/AuthResponse.dart';
import 'package:fc_rapid/providers/authentification_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AnswerCard extends ConsumerWidget {
  const AnswerCard({super.key, required this.answer});
  final Answer answer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    AuthResponse? user = ref.watch(authentificationProvider);
    final isOwn = answer.userName == user!.username;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Row(
              spacing: 10,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: answer.imageURL.isNotEmpty
                      ? NetworkImage(answer.imageURL)
                      : null,
                  child: answer.imageURL.isEmpty
                      ? Icon(Icons.account_circle)
                      : null,
                ),
                Text(
                  isOwn ? "You" : answer.userName,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                if (isOwn)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "your answer",
                      style: TextStyle(
                        fontSize: 11,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                const Spacer(),
                Text(
                  "${answer.createdAt.day}/${answer.createdAt.month}/${answer.createdAt.year}",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            Text(answer.content),
          ],
        ),
      ),
    );
  }
}
