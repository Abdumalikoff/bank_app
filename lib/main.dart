import 'package:bank_app/introduction/introduction_screen.dart';
import 'package:bank_app/login/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (context) => const IntroductionScreen(),
        'login': (context) => const LoginScreenWidget(),
      },
      initialRoute: '/',
    );
  }
}
