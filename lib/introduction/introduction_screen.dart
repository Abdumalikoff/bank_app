import 'package:bank_app/theme/nav_theme.dart';
import 'package:flutter/material.dart';
import 'package:bank_app/login/login_screen.dart';

/// ✅ 1) Это твой экран-интро (onboarding):
/// - сверху/по центру: картинка
/// - под картинкой: точки-индикаторы текущей страницы
/// - ниже: заголовок и подзаголовок
/// - снизу экрана: кнопка "Next"/"Start"
///
/// ЛОГИКА:
/// - PageController управляет PageView (какая страница показана сейчас)
/// - _currentPageIndex хранит индекс текущей страницы
/// - onPageChanged обновляет _currentPageIndex при свайпе
/// - нижняя кнопка:
///     если мы НЕ на последней странице -> листаем дальше
///     если МЫ на последней -> идём на экран логина
class IntroductionScreen extends StatefulWidget {
  const IntroductionScreen({super.key});

  @override
  State<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  // Контроллер для PageView: через него мы программно листаем страницы
  // (nextPage, animateToPage и т.п.).
  late final PageController _pageController;

  // Индекс текущей страницы (0, 1, 2 ...).
  // Нужен, чтобы:
  // - подсветить нужную точку
  // - понять, что написать на кнопке (Next / Start)
  int _currentPageIndex = 0;

  // ✅ Список "моделек" для каждой страницы.
  // Если захочешь добавить/убрать страницу — просто меняй этот список.
  final List<_IntroData> _pages = const [
    _IntroData(
      imageAsset: 'images/img1.png',
      title: 'Fastest Payment in the world',
      subtitle:
          'Integrate multiple payment methoods to help you up the process quickly',
    ),
    _IntroData(
      imageAsset: 'images/img2.png',
      title: 'The most Secoure Platfrom for Customer',
      subtitle:
          'Built-in Fingerprint, face recognition and more, keeping you completely safe',
    ),
    _IntroData(
      imageAsset: 'images/img3.png',
      title: 'Paying for Everything is Easy and Convenient',
      subtitle: 'Paying for Everything is Easy and Convenient',
    ),
  ];

  // Последний индекс (например, если 3 страницы, то _lastIndex = 2).
  int get _lastIndex => _pages.length - 1;

  @override
  void initState() {
    super.initState();
    // Создаём контроллер, когда виджет впервые появляется.
    _pageController = PageController(); // ✅ контроллер листалки
  }

  @override
  void dispose() {
    // Очищаем контроллер, когда виджет уничтожается (чтобы не было утечек памяти).
    _pageController.dispose(); // ✅ обязательно
    super.dispose();
  }

  // ✅ Вызывается, когда пользователь свайпнул страницу вручную.
  void _handlePageChanged(int index) {
    // setState говорит Flutter: "состояние изменилось, перерисуй UI".
    setState(
      () => _currentPageIndex = index,
    ); // ✅ обновили индекс -> обновятся точки/кнопка
  }

  // ✅ Обработчик нажатия на нижнюю кнопку.
  // Если мы ещё не на последней странице — листаем вперёд.
  // Если уже на последней — переходим на экран логина.
  void _onBottomButton() {
    if (_currentPageIndex < _lastIndex) {
      // Листаем страницу вперёд с анимацией.
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
    } else {
      // Тут логический "конец онбординга" — идём на login.
      // clearStackTo очищает все предыдущие экраны, чтобы нельзя было вернуться назад свайпом.
      context.clearStackTo(const LoginScreenWidget(), anim: NavAnim.fade);
    }
  }

  // Дополнительный метод: прыжок на страницу по индексу (используем для клика по точкам).
  void _jumpTo(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Берём "модельку" текущей страницы по индексу,
    // чтобы не писать _pages[_currentPageIndex] везде по коду ниже.
    final page = _pages[_currentPageIndex];

    return Scaffold(
      backgroundColor: const Color(0xFF161622),
      appBar: AppBar(backgroundColor: const Color(0xFF161622)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SafeArea(
          child: Column(
            // Вся вертикальная разметка экрана:
            // - сверху: PageView (растягиваем на всё доступное пространство)
            // - снизу: фиксированная кнопка.
            children: [
              // ✅ 2) PageView занимает почти весь экран
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  // Сколько всего страниц отображать.
                  itemCount: _pages.length,
                  // Когда пользователь долистал до другой страницы — обновляем индекс.
                  onPageChanged: _handlePageChanged,
                  // Строим содержимое каждой страницы по index.
                  itemBuilder: (context, index) {
                    final data = _pages[index];

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 50),

                          // ✅ Блок с картинкой.
                          // Можно заменить на любую другую картинку/виджет.
                          Image.asset(
                            data.imageAsset,
                            height: 260,
                            fit: BoxFit.contain,
                          ),

                          const SizedBox(height: 40),

                          // ✅ Точки ПОД фото (индикатор текущей страницы).
                          _DotsIndicator(
                            count: _pages.length,
                            index: _currentPageIndex,
                            // можно включить клики по точкам (мы передаём _jumpTo).
                            onDotTap: _jumpTo,
                          ),

                          const SizedBox(height: 40),

                          // ✅ Заголовок
                          Text(
                            data.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 12),

                          // ✅ Подзаголовок (второй текст)
                          Text(
                            data.subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF7E848D),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              // ✅ 3) Нижняя кнопка (всегда на месте)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 50),
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    // Нажимаем — вызываем нашу логику из _onBottomButton().
                    onPressed: _onBottomButton,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0066FF),
                      foregroundColor: const Color(0xFFFFFFFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      // Если это последняя страница — пишем "Start", иначе "Next".
                      _currentPageIndex == _lastIndex ? 'Start' : 'Next',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ✅ "Модель" данных одной страницы онбординга.
/// Чтобы не дублировать кучу параметров, мы описываем их один раз в этом классе,
/// а потом создаём несколько экземпляров (_pages).
class _IntroData {
  // Путь до картинки в assets.
  final String imageAsset;

  // Заголовок страницы.
  final String title;

  // Описание/подзаголовок.
  final String subtitle;
  const _IntroData({
    required this.imageAsset,
    required this.title,
    required this.subtitle,
  });
}

/// ✅ Индикатор “точки” (делаем сами, без TabController).
/// МЕХАНИЗМ:
/// - count  = сколько всего страниц
/// - index  = какая страница активна сейчас
/// - рисуем Row кружков/палочек, активный делаем шире и ярче
class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({
    required this.count,
    required this.index,
    this.onDotTap,
  });

  // Сколько всего точек рисовать.
  final int count;

  // Текущая активная точка (по индексу страницы).
  final int index;

  // Коллбек при нажатии на точку (может быть null, тогда точки не кликабельны).
  final void Function(int i)? onDotTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        // active = true, если эта точка соответствует текущей странице.
        final bool active = i == index;

        return GestureDetector(
          // Если onDotTap == null — кликов нет, иначе вызываем переданный коллбек.
          onTap: onDotTap == null ? null : () => onDotTap!(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 8,
            // Для активной точки делаем ширину больше (получается "палочка").
            width: active ? 22 : 8, // ✅ активная “палочка”, неактивная “точка”
            decoration: BoxDecoration(
              // Активная точка — синяя, остальные полупрозрачные.
              color: active ? const Color(0xFF0066FF) : Colors.white24,
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        );
      }),
    );
  }
}
