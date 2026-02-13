import 'package:flutter/material.dart';

enum NavAnim { fade, slideRight }

extension NavX on BuildContext {
  /// Переход на ЛЮБОЙ экран с анимацией.
  void go(
    Widget page, {
    NavAnim anim = NavAnim.fade,
    Duration duration = const Duration(milliseconds: 200),
  }) {
    Navigator.of(this).push(_route(page, anim, duration));
  }

  /// Заменить текущий экран (назад вернуться нельзя).
  void replace(
    Widget page, {
    NavAnim anim = NavAnim.fade,
    Duration duration = const Duration(milliseconds: 200),
  }) {
    Navigator.of(this).pushReplacement(_route(page, anim, duration));
  }

  /// Перейти на экран и очистить весь стек.
  void clearStackTo(
    Widget page, {
    NavAnim anim = NavAnim.fade,
    Duration duration = const Duration(milliseconds: 200),
  }) {
    Navigator.of(
      this,
    ).pushAndRemoveUntil(_route(page, anim, duration), (route) => false);
  }

  PageRoute _route(Widget page, NavAnim anim, Duration duration) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionDuration: duration,
      transitionsBuilder: (_, animation, __, child) {
        switch (anim) {
          case NavAnim.fade:
            return FadeTransition(opacity: animation, child: child);

          case NavAnim.slideRight:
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
