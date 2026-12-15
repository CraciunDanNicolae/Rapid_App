import 'package:fc_rapid/providers/authentification_provider.dart';
import 'package:fc_rapid/providers/posts_provider.dart';
import 'package:fc_rapid/screens/auth_screen.dart';
import 'package:fc_rapid/screens/calendar_screen.dart';
import 'package:fc_rapid/screens/forum_creation_screen.dart';
import 'package:fc_rapid/screens/forum_screen.dart';
import 'package:fc_rapid/screens/main_screen.dart';
import 'package:fc_rapid/screens/results_screen.dart';
import 'package:fc_rapid/widgets/ProfileButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class StartScreen extends ConsumerStatefulWidget {
  const StartScreen({super.key});

  @override
  ConsumerState<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends ConsumerState<StartScreen> {
  int index = 0;
  Widget content = CircularProgressIndicator();

  @override
  Widget build(BuildContext context) {
    if (index == 0) {
      content = MainScreen();
    } else if (index == 1) {
      content = ResultsScreen();
    } else if (index == 2) {
      content = CalendarScreen();
    } else if (index == 3) {
      content = ForumScreen();
    }
    return Scaffold(
      appBar: AppBar(title: Text("FC RAPID"), actions: [Profilebutton()]),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) async {
          if (value == 3 && ref.read(authentificationProvider) == null) {
            await Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => AuthScreen()));
            return;
          }
          setState(() {
            index = value;
          });
        },
        currentIndex: index,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_soccer),
            label: "Results",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Fixtures",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.forum), label: "Forum"),
        ],
      ),
      floatingActionButton: index == 3
          ? FloatingActionButton(
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => ForumCreationScreen(),
                  ),
                );
                ref.read(postsProvider.notifier).getAllPosts(null);
              },
              child: Icon(Icons.add),
            )
          : null,
      body: content,
    );
  }
}
