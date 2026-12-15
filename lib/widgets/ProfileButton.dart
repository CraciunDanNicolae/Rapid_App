import 'package:fc_rapid/model/AuthResponse.dart';
import 'package:fc_rapid/providers/authentification_provider.dart';
import 'package:fc_rapid/screens/account_screen.dart';
import 'package:fc_rapid/screens/auth_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Profilebutton extends ConsumerStatefulWidget {
  const Profilebutton({super.key});

  @override
  ConsumerState<Profilebutton> createState() => _ProfilebuttonState();
}

class _ProfilebuttonState extends ConsumerState<Profilebutton> {
  AuthResponse? profile;
  @override
  Widget build(BuildContext context) {
    profile = ref.watch(authentificationProvider);
    return IconButton(
      onPressed: () async {
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => profile != null ? AccountScreen() : AuthScreen(),
          ),
        );
      },
      icon: CircleAvatar(
        radius: 16,
        backgroundImage: (profile != null && profile!.profileImageUrl.isNotEmpty)
            ? NetworkImage(profile!.profileImageUrl)
            : null,
        child: (profile == null || profile!.profileImageUrl.isEmpty)
            ? Icon(Icons.account_circle, size: 28)
            : null,
      ),
    );
  }
}
