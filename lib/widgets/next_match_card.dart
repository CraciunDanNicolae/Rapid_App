import 'package:fc_rapid/theme/rapid_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fc_rapid/model/match.dart';

class NextMatchCard extends ConsumerStatefulWidget {
  const NextMatchCard({super.key,required this.meci});
  final Matche? meci;
  @override
  ConsumerState<NextMatchCard> createState() => _NextMatchCardState();
}

class _NextMatchCardState extends ConsumerState<NextMatchCard> {
  

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return SizedBox(
      height: 250,
      width: double.infinity,
      child: Card(
        borderOnForeground: true,
        child: widget.meci != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Titlu
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: RapidColors.bordeaux,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        "URMĂTOR MECI",
                        style: theme.labelMedium?.copyWith(letterSpacing: 2),
                      ),
                    ),
                    const Spacer(),
                    // Row echipe
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 60,
                          width: 60,
                          child: Image.network(
                            widget.meci!.team1URL,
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
                          widget.meci!.team1,
                          style: theme.titleMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Spacer(),
                        Text(
                          "VS",
                          style: theme.headlineSmall?.copyWith(
                            color: RapidColors.bordeaux,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          widget.meci!.team2,
                          style: theme.titleMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          height: 60,
                          width: 60,
                          child: Image.network(
                            widget.meci!.team2URL,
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
                              widget.meci!.home ? Icons.home_rounded : Icons.flight_takeoff_rounded,
                              size: 14,
                              color: RapidColors.auriu,
                            ),
                            Text(
                              widget.meci!.home ? "Acasă" : "Deplasare",
                              style: theme.bodySmall?.copyWith(color: RapidColors.auriu),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 4,
                          children: [
                            Icon(Icons.calendar_today_rounded, size: 12, color: RapidColors.textMuted),
                            Text(widget.meci!.date, style: theme.bodySmall),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              )
            : const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
