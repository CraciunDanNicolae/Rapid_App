import 'package:fc_rapid/screens/start_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'theme/rapid_theme.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://cxczqpgausoceixdsbek.supabase.co',
    publishableKey: 'sb_publishable_7fsCSiGItO31yFWqBuV0uQ_O4AaRxhK',
  );

  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FC Rapid',
      debugShowCheckedModeBanner: false,
      theme: RapidTheme.dark,
      home: StartScreen(),
    );
  }
}
