import 'package:fc_rapid/model/news.dart';
import 'package:fc_rapid/providers/news_provider.dart';
import 'package:fc_rapid/widgets/news_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NewsList extends ConsumerStatefulWidget {
  const NewsList({super.key});

  @override
  ConsumerState<NewsList> createState() => _NewsListState();
}

class _NewsListState extends ConsumerState<NewsList> {
  List<News> news = [];
  late Future<void> func;

  @override
  void initState() {
    super.initState();
    func = ref.read(newsProvider.notifier).getNews();
  }

  @override
  Widget build(BuildContext context) {
    news = ref.watch(newsProvider);

    return FutureBuilder(
      future: func,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: news.length,
          itemBuilder: (context, index) => NewsCard(news: news[index]),
        );
      },
    );
  }
}
