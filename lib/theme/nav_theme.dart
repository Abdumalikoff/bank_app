import 'package:flutter/material.dart';

// В этом файле мы описываем "удобную" навигацию по экранам приложения.
// Вместо длинных вызовов Navigator.of(context)... будем вызывать короткие методы:
// context.go(...), context.replace(...), context.clearStackTo(...).

// Перечисление (enum) со способами анимации между экранами.
// fade       — плавное появление/исчезновение.
// slideRight — выезд экрана справа налево.
enum NavAnim { fade, slideRight }

// extension NavX on BuildContext — добавляем к BuildContext новые методы:
// go, replace, clearStackTo. Теперь любой context может "уметь" навигацию.
extension NavX on BuildContext {
  /// Переход НА НОВЫЙ экран с анимацией (push).
  /// Пример: context.go(const LoginScreenWidget());
  void go(
    Widget page, {
    NavAnim anim = NavAnim.fade,
    Duration duration = const Duration(milliseconds: 200),
  }) {
    Navigator.of(this).push(_route(page, anim, duration));
  }

  /// Заменить текущий экран (pushReplacement) — назад вернуться нельзя.
  /// Пример: context.replace(const MainScreen());
  void replace(
    Widget page, {
    NavAnim anim = NavAnim.fade,
    Duration duration = const Duration(milliseconds: 200),
  }) {
    Navigator.of(this).pushReplacement(_route(page, anim, duration));
  }

  /// Перейти на экран и очистить весь стек (pushAndRemoveUntil).
  /// То есть удалить ВСЕ предыдущие экраны, чтобы нельзя было вернуться назад.
  /// Пример: после онбординга/логина -> context.clearStackTo(const MainScreen());
  void clearStackTo(
    Widget page, {
    NavAnim anim = NavAnim.fade,
    Duration duration = const Duration(milliseconds: 200),
  }) {
    Navigator.of(
      this,
    ).pushAndRemoveUntil(_route(page, anim, duration), (route) => false);
  }

  // Внутренний метод, который создаёт PageRoute с нужной анимацией.
  PageRoute _route(Widget page, NavAnim anim, Duration duration) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page, // какую страницу показывать
      transitionDuration: duration, // длительность анимации
      transitionsBuilder: (_, animation, __, child) {
        // Здесь выбираем, какую анимацию применить.
        switch (anim) {
          case NavAnim.fade:
            // Простая анимация прозрачности.
            return FadeTransition(opacity: animation, child: child);

          case NavAnim.slideRight:
            // Сдвиг экрана с края (Offset(1, 0) — это "справа за экраном").
            final tween =
                Tween<Offset>(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOut),
                );
            return SlideTransition(position: tween, child: child);
        }
      },
    );
  }
}
