import 'package:fc_rapid/model/match.dart';
import 'package:fc_rapid/theme/rapid_theme.dart';
import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.game});
  final Matche game;

  Color getColor() {
    int? rapidGoals = 0;
    int? oponentGoals = 0;
    if (game.team1 == "RAP") {
      rapidGoals = game.homeGoals;
      oponentGoals = game.awayGoals;
    } else {
      rapidGoals = game.awayGoals;
      oponentGoals = game.homeGoals;
    }

    if (rapidGoals == null || oponentGoals == null) {
      return Colors.grey;
    } else if (rapidGoals > oponentGoals) {
      return Colors.green;
    } else if (rapidGoals == oponentGoals) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return SizedBox(
      height: 250,
      width: double.infinity,
      child:Card(
        borderOnForeground: false,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              Row(
                children: [
                  Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(70),
                      color: getColor(),
                    ),
                    height: 40,
                    width: 40,
                    child: Center(
                      child: Text(
                        getColor() == Colors.green
                            ? "W"
                            : getColor() == Colors.red
                            ? "L"
                            : getColor() == Colors.orange
                            ? "D"
                            : "N",
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 60,
                    width: 60,
                    child: Image.network(
                      game!.team1URL,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.shield,
                        size: 40,
                        color: RapidColors.bordeaux,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    game!.team1,
                    style: theme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Text(
                    "${game.homeGoals ?? '?'} - ${game.awayGoals ?? '?'}",
                    style: theme.headlineSmall?.copyWith(
                      color: RapidColors.bordeaux,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    game!.team2,
                    style: theme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    height: 60,
                    width: 60,
                    child: Image.network(
                      game!.team2URL,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.shield,
                        size: 40,
                        color: RapidColors.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Row info jos
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    spacing: 4,
                    children: [
                      Icon(
                        game!.home
                            ? Icons.home_rounded
                            : Icons.flight_takeoff_rounded,
                        size: 14,
                        color: RapidColors.auriu,
                      ),
                      Text(
                        game!.home ? "Acasă" : "Deplasare",
                        style: theme.bodySmall?.copyWith(
                          color: RapidColors.auriu,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    spacing: 4,
                    children: [
                      Icon(
                        Icons.calendar_today_rounded,
                        size: 12,
                        color: RapidColors.textMuted,
                      ),
                      Text(game!.date, style: theme.bodySmall),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
