import 'package:fc_rapid/model/AuthResponse.dart';
import 'package:fc_rapid/providers/authentification_provider.dart';
import 'package:fc_rapid/screens/account_change.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends ConsumerState<AccountScreen> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    AuthResponse? account = ref.watch(authentificationProvider);
    return Scaffold(
      appBar: AppBar(title: Text("MY ACCOUNT")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    backgroundImage: (account != null && account.profileImageUrl.isNotEmpty)
                        ? NetworkImage(account.profileImageUrl)
                        : null,
                    child: (account == null || account.profileImageUrl.isEmpty)
                        ? Icon(Icons.account_circle, size: 70, color: Colors.white)
                        : null,
                  ),
                  const SizedBox(height: 24),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(Icons.person),
                            title: Text("Username"),
                            subtitle: Text(account?.username ?? ""),
                          ),
                          Divider(),
                          ListTile(
                            leading: Icon(Icons.email),
                            title: Text("Email"),
                            subtitle: Text(account?.email ?? ""),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  SafeArea(
                    top: false,
                    child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () async {
                          await Navigator.of(context).push(MaterialPageRoute(builder: (context)=>AccountChange()));
                        },
                        icon: Icon(Icons.edit),
                        label: Text("Edit"),
                      ),
                      const SizedBox(width: 16),
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() { isLoading = true; });
                          ref.read(authentificationProvider.notifier).logout();
                          setState(() { isLoading = false; });
                          Navigator.of(context).pop();
                        },
                        icon: Icon(Icons.logout),
                        label: Text("Logout"),
                      ),
                    ],
                  ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
    );
  }
}
