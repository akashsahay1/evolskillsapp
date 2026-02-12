import 'package:flutter/material.dart';

// Screens
import 'screens/auth/auth_gate.dart';
import 'screens/welcome.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Evolskill Application',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),

      initialRoute: '/',

      routes: {
        '/': (context) => const AuthGate(),
        '/welcome': (context) => const Welcome(),
        '/home': (context) => const MainScreen(),
      },
    );
  }
}
