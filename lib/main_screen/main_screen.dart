import 'package:bank_app/main_screen/home_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Главный экран приложения с нижней навигацией (bottom navigation bar).
// Здесь мы показываем 4 "страницы" (Home, My Cards, Statistics, Settings)
// и даём пользователю переключаться между ними через NavigationBar.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Текущий выбранный таб (индекс страницы).
  int _index = 0;

  // Контроллер для PageView — управляет, какая страница сейчас показана.
  late final PageController _controller = PageController();

  @override
  void dispose() {
    // Не забываем очищать контроллер, когда виджет уничтожается.
    _controller.dispose();
    super.dispose();
  }

  // Обработчик нажатия на пункт нижнего меню.
  void _onItemTapped(int i) {
    // обновляем индекс + анимируем страницу
    setState(() => _index = i);
    _controller.animateToPage(
      i,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF161622),
      // PageView — перелистываемый "контейнер" для страниц,
      // связан с тем же индексом, что и нижняя панель.
      body: PageView(
        controller: _controller,
        // Когда пользователь листает пальцем, мы обновляем _index,
        // чтобы подсветка в нижнем меню соответствовала текущей странице.
        onPageChanged: (i) => setState(() => _index = i),
        children: [
          // Пока что вместо реальных экранов — просто текст-заглушки.
          HomeWidget(),
          const Center(
            child: Text('My Cards', style: TextStyle(color: Colors.white)),
          ),
          const Center(
            child: Text('Statistics', style: TextStyle(color: Colors.white)),
          ),
          const Center(
            child: Text('Settings', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      // Оформление нижней панели навигации.
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          height: 92,
          backgroundColor: const Color(0xFF27273A),
          indicatorColor: Colors.transparent,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

          // Настройка стиля иконок (цвет и размер, зависят от selected/не selected).
          iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              size: 32,
              color: selected
                  ? const Color(0xFF0066FF)
                  : const Color(0xFF8B8B94),
            );
          }),

          // Настройка стиля подписей под иконками.
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 16,
              color: selected
                  ? const Color(0xFF0066FF)
                  : const Color(0xFF8B8B94),
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            );
          }),
        ),
        child: NavigationBar(
          // Сообщаем, какой пункт сейчас выбран.
          selectedIndex: _index,
          // При выборе пункта вызываем наш обработчик.
          onDestinationSelected: _onItemTapped,
          destinations: [
            // Каждый NavigationDestination — это одна кнопка в нижнем меню.
            NavigationDestination(
              label: 'Home',
              // Обычная (невыбранная) иконка.
              icon: SvgPicture.asset(
                'images/icons/home.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF8B8B94),
                  BlendMode.srcIn,
                ),
              ),
              // Иконка, когда пункт выбран.
              selectedIcon: SvgPicture.asset(
                'images/icons/home.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF0066FF),
                  BlendMode.srcIn,
                ),
              ),
            ),
            NavigationDestination(
              label: 'My Cards',
              icon: SvgPicture.asset(
                'images/icons/wallet.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF8B8B94),
                  BlendMode.srcIn,
                ),
              ),
              selectedIcon: SvgPicture.asset(
                'images/icons/wallet.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF0066FF),
                  BlendMode.srcIn,
                ),
              ),
            ),
            NavigationDestination(
              label: 'Statistics',
              icon: SvgPicture.asset(
                'images/icons/statistic.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF8B8B94),
                  BlendMode.srcIn,
                ),
              ),
              selectedIcon: SvgPicture.asset(
                'images/icons/statistic.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF0066FF),
                  BlendMode.srcIn,
                ),
              ),
            ),
            NavigationDestination(
              label: 'Settings',
              icon: SvgPicture.asset(
                'images/icons/settings.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF8B8B94),
                  BlendMode.srcIn,
                ),
              ),
              selectedIcon: SvgPicture.asset(
                'images/icons/settings.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF0066FF),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
