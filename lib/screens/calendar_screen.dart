import 'package:fc_rapid/model/match.dart';
import 'package:fc_rapid/providers/calendar_provider.dart';
import 'package:fc_rapid/widgets/next_match_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  List<Matche> calendar = [];
  late Future function;
  @override
  void initState() {
    super.initState();
    function = ref.read(calendarProvider.notifier).getCalendar();
  }

  @override
  Widget build(BuildContext context) {
    calendar = ref.watch(calendarProvider);
    return ListView.builder(
      itemCount: calendar.length,
      itemBuilder: (context, index) => NextMatchCard(meci: calendar[index]),
    );
  }
}
