import 'package:fc_rapid/model/Post.dart';
import 'package:fc_rapid/providers/posts_provider.dart';
import 'package:fc_rapid/widgets/post_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ForumScreen extends ConsumerStatefulWidget {
  const ForumScreen({super.key});

  @override
  ConsumerState<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends ConsumerState<ForumScreen> {
  List<Post> posts = [];
  PostCategories? selectedCategory;
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    setState(() {
      isLoading = true;
    });
    ref.read(postsProvider.notifier).getAllPosts(null);
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    posts = ref.watch(postsProvider);
    return isLoading == true ? Center(child: CircularProgressIndicator()) : SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Text(
              "RAPID FORUM",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              "${posts.length} posts",
              style: TextStyle(color: Colors.grey),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 8,
                children: [
                  _categoryChip(null, "All"),
                  _categoryChip(PostCategories.TICKETS, "Tickets"),
                  _categoryChip(PostCategories.STAFF_AND_PLAYERS, "Staff & Players"),
                  _categoryChip(PostCategories.GAMES, "Games"),
                ],
              ),
            ),
            posts.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: Column(
                        spacing: 12,
                        children: [
                          Icon(Icons.forum_outlined, size: 60, color: Colors.grey),
                          Text(
                            "Be the first to create a post!",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: posts.length,
                    itemBuilder: (context, index) => PostCard(post: posts[index]),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _categoryChip(PostCategories? category, String label) {
    final isSelected = selectedCategory == category;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {
        setState(() => selectedCategory = category);
        ref.read(postsProvider.notifier).getAllPosts(category);
      },
    );
  }
}
