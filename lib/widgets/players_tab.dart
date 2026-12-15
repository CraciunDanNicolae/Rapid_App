import 'package:fc_rapid/model/player.dart';
import 'package:fc_rapid/providers/player_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlayersTab extends ConsumerStatefulWidget {
  const PlayersTab({super.key});

  @override
  ConsumerState<PlayersTab> createState() => _PlayersTabState();
}

class _PlayersTabState extends ConsumerState<PlayersTab> {
  List<Player> players = [];
  late Future<void> func;
  @override
  void initState() {
    super.initState();
    func = ref.read(playerProvider.notifier).getPlayers();
  }

  @override
  Widget build(BuildContext context) {
    players = ref.watch(playerProvider);
    return FutureBuilder(
      future: func,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }
        return SizedBox(
          height: 120,
          width: double.infinity,
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 15),
          
            scrollDirection: Axis.horizontal,
            itemCount: players.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                spacing: 5,
                children: [
                  CircleAvatar(
                    backgroundImage: players[index].imageURL.isNotEmpty
                        ? NetworkImage(players[index].imageURL)
                        : null,
                    child: players[index].imageURL.isEmpty
                        ? Icon(Icons.person)
                        : null,
                  ),
                  Text(players[index].nume),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
