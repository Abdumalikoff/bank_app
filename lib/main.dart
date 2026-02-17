import 'package:bank_app/introduction/introduction_screen.dart';
import 'package:bank_app/login/login_screen.dart';
import 'package:bank_app/main_screen/main_screen.dart';
import 'package:bank_app/profile/profile_screen.dart';
import 'package:flutter/material.dart';

// Этот файл — входная точка приложения.
// Здесь запускается Flutter и настраиваются маршруты (какой экран по какому пути открывается).

// Функция main — стандартная точка входа в любое Dart/Flutter‑приложение.
void main() {
  // runApp "подвешивает" наш виджет MyApp на весь экран устройства.
  runApp(const MyApp());
}

// MyApp — корневой виджет всего приложения (здесь настраиваем MaterialApp).
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp — "обёртка" всего приложения:
    // - хранит тему
    // - маршруты (routes)
    // - начальный экран (initialRoute)
    return MaterialApp(
      routes: {
        // '/' — стартовый маршрут (первый экран, который увидит пользователь).
        '/': (context) => const IntroductionScreen(),
        // '/': (context) => const MainScreen(),
        // 'login' — маршрут для экрана регистрации/логина.
        'login': (context) => const LoginScreenWidget(),
        'profile': (context) => const ProfileScreen(),
      },
      // Говорим, что при запуске нужно открыть маршрут '/' (экран-интро).
      initialRoute: '/',
    );
  }
}
