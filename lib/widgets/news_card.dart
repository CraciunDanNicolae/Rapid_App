import 'package:fc_rapid/model/news.dart';
import 'package:fc_rapid/theme/rapid_theme.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsCard extends StatelessWidget {
  const NewsCard({super.key, required this.news});
  final News news;

  Future<void> visitLink() async {
    final Uri url = Uri.parse(news.link);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Nu s-a putut deschide link-ul");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 0,
        children: [
          // Imagine
          SizedBox(
            height: 200,
            width: double.infinity,
            child: Image.network(
              news.imageURL,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: RapidColors.suprafataRidicata,
                child: const Center(
                  child: Icon(Icons.image_not_supported, size: 48, color: RapidColors.textMuted),
                ),
              ),
            ),
          ),
          // Conținut text
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                // Titlu
                Text(
                  news.title,
                  style: theme.titleLarge,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                // Conținut
                Text(
                  news.content,
                  style: theme.bodyMedium,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                // Dată
                Row(
                  spacing: 4,
                  children: [
                    Icon(Icons.calendar_today_rounded, size: 12, color: RapidColors.textMuted),
                    Text(news.time, style: theme.bodySmall),
                  ],
                ),
              ],
            ),
          ),
          // Buton
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  try {
                    visitLink();
                  } catch (e) {
                    print(e);
                  }
                },
                child: const Text("CITEȘTE MAI MULT"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
