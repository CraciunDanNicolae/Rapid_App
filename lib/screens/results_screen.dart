import 'package:fc_rapid/model/match.dart';
import 'package:fc_rapid/providers/results_provider.dart';
import 'package:fc_rapid/widgets/result_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResultsScreen extends ConsumerStatefulWidget {
  const ResultsScreen({super.key});

  @override
  ConsumerState<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends ConsumerState<ResultsScreen> {
  List<Matche> results = [];
  late Future<void> function;

  @override
  void initState() {
    super.initState();
    function = ref.read(resultsProvider.notifier).getResults();
  }

  @override
  Widget build(BuildContext context) {
    results = ref.watch(resultsProvider);
    return results.isEmpty
        ? Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: results.length,
            itemBuilder: (context, index) => ResultCard(game: results[index]),
          );
  }
}
