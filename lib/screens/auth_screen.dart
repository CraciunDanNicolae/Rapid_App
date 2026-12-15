import 'package:fc_rapid/providers/authentification_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum Authentification { login, register }

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  var loginKey = GlobalKey<FormState>();
  var registerKey = GlobalKey<FormState>();
  Authentification cardState = Authentification.login;
  String selectedName = "";
  String selectedEmail = "";
  String selectedPassword = "";
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final isLogin = cardState == Authentification.login;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Icon(Icons.shield, size: 72, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 12),
              Text(
                "FC RAPID",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(letterSpacing: 4),
              ),
              const SizedBox(height: 8),
              Text(
                isLogin ? "Autentifică-te" : "Creează cont",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 32),
              if (isLoading)
                const Center(child: CircularProgressIndicator())
              else if (isLogin)
                Form(
                  key: loginKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        maxLength: 50,
                        decoration: InputDecoration(
                          label: Text('Email'),
                          prefixIcon: Icon(Icons.email),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.length <= 1) {
                            return 'The email must be between 1 and 50 characters';
                          }
                          return null;
                        },
                        onSaved: (newValue) => selectedEmail = newValue!,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        obscureText: true,
                        maxLength: 50,
                        decoration: InputDecoration(
                          label: Text('Password'),
                          prefixIcon: Icon(Icons.lock),
                        ),
                        validator: (value) {
                          if (value == null || value.length <= 1) {
                            return 'The password must be between 1 and 50 characters';
                          }
                          return null;
                        },
                        onSaved: (newValue) => selectedPassword = newValue!,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () async {
                          if (!loginKey.currentState!.validate()) return;
                          loginKey.currentState!.save();
                          setState(() { isLoading = true; });
                          await ref.read(authentificationProvider.notifier).login(selectedEmail, selectedPassword);
                          if (!mounted) return;
                          final response = ref.read(authentificationProvider);
                          if (response != null) {
                            Navigator.of(context).pop();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Email sau parolă greșită!")),
                            );
                            setState(() { isLoading = false; });
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text("Login", style: TextStyle(fontSize: 16)),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => setState(() { cardState = Authentification.register; }),
                        child: Text("Nu ai cont? Înregistrează-te"),
                      ),
                    ],
                  ),
                )
              else
                Form(
                  key: registerKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        maxLength: 50,
                        decoration: InputDecoration(
                          label: Text('Username'),
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) {
                          if (value == null || value.length <= 1) {
                            return "The username must be between 1 and 50 characters";
                          }
                          return null;
                        },
                        onSaved: (value) => selectedName = value!,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        maxLength: 50,
                        decoration: InputDecoration(
                          label: Text('Email'),
                          prefixIcon: Icon(Icons.email),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Emailul nu poate fi gol';
                          }
                          if (!RegExp(r'^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                            return 'Introdu un email valid (ex: nume@domeniu.com)';
                          }
                          return null;
                        },
                        onSaved: (newValue) => selectedEmail = newValue!,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        obscureText: true,
                        maxLength: 50,
                        decoration: InputDecoration(
                          label: Text('Password'),
                          prefixIcon: Icon(Icons.lock),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return 'Parola trebuie să aibă minim 6 caractere';
                          }
                          if (!RegExp(r'\d').hasMatch(value)) {
                            return 'Parola trebuie să conțină cel puțin o cifră';
                          }
                          if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value)) {
                            return 'Parola trebuie să conțină cel puțin un caracter special';
                          }
                          return null;
                        },
                        onSaved: (newValue) => selectedPassword = newValue!,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () async {
                          if (!registerKey.currentState!.validate()) return;
                          registerKey.currentState!.save();
                          setState(() { isLoading = true; });
                          await ref.read(authentificationProvider.notifier).register(selectedName, selectedEmail, selectedPassword);
                          if (!mounted) return;
                          final response = ref.read(authentificationProvider);
                          if (response != null) {
                            Navigator.of(context).pop();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("A apărut o problemă cu crearea contului.")),
                            );
                            setState(() { isLoading = false; });
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text("Înregistrează-te", style: TextStyle(fontSize: 16)),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => setState(() { cardState = Authentification.login; }),
                        child: Text("Ai cont? Loghează-te"),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
