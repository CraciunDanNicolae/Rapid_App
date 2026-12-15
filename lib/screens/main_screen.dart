import 'package:fc_rapid/model/match.dart';
import 'package:fc_rapid/providers/next_match_provider.dart';
import 'package:fc_rapid/widgets/news_list.dart';
import 'package:fc_rapid/widgets/next_match_card.dart';
import 'package:fc_rapid/widgets/players_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  Matche? meci;
  late Future<void> func;

  @override
  void initState() {
    super.initState();
    func = ref.read(nextMatchProvider.notifier).getNextMatch();
  }

  @override
  Widget build(BuildContext context) {
    meci = ref.watch(nextMatchProvider);
    return SingleChildScrollView(
        child: Column(
          spacing: 15,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [PlayersTab(), NextMatchCard(meci: meci,), NewsList()],
        ),
      );
  }
}