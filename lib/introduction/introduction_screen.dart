import 'package:bank_app/theme/nav_theme.dart';
import 'package:flutter/material.dart';
import 'package:bank_app/login/login_screen.dart';

/// ✅ 1) Это твой экран-интро: 3 страницы (фото + 2 текста), точки под фото, снизу кнопка.
/// МЕХАНИЗМ:
/// - PageController управляет PageView (какая страница показана)
/// - _currentPageIndex хранит “где мы сейчас” (для точек и текста кнопки)
/// - onPageChanged обновляет _currentPageIndex
/// - кнопка снизу делает nextPage() или “finish”
class IntroductionScreen extends StatefulWidget {
  const IntroductionScreen({super.key});

  @override
  State<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  late final PageController _pageController;
  int _currentPageIndex = 0;

  // ✅ тут меняешь количество страниц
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

  int get _lastIndex => _pages.length - 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(); // ✅ контроллер листалки
  }

  @override
  void dispose() {
    _pageController.dispose(); // ✅ обязательно
    super.dispose();
  }

  // ✅ вызывается, когда пользователь свайпнул
  void _handlePageChanged(int index) {
    setState(
      () => _currentPageIndex = index,
    ); // ✅ обновили индекс -> обновятся точки/кнопка
  }

  // ✅ кнопка снизу: если не последняя страница -> листаем, иначе -> завершаем
  void _onBottomButton() {
    if (_currentPageIndex < _lastIndex) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
    } else {
      // TODO: тут твой переход дальше
      context.clearStackTo(const LoginScreenWidget(), anim: NavAnim.fade);
    }
  }

  // ✅ если захочешь клик по точке (не обязательно) — можно прыгать на страницу
  void _jumpTo(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_currentPageIndex];

    return Scaffold(
      backgroundColor: const Color(0xFF161622),
      appBar: AppBar(backgroundColor: const Color(0xFF161622)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SafeArea(
          child: Column(
            children: [
              // ✅ 2) PageView занимает почти весь экран
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: _handlePageChanged,
                  itemBuilder: (context, index) {
                    final data = _pages[index];

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 50),

                          // ✅ Фото
                          // (можно Image.asset / Image.network — как нужно)
                          Image.asset(
                            data.imageAsset,
                            height: 260,
                            fit: BoxFit.contain,
                          ),

                          const SizedBox(height: 40),

                          // ✅ Точки ПОД фото (как ты хотел)
                          _DotsIndicator(
                            count: _pages.length,
                            index: _currentPageIndex,
                            // можно включить клики по точкам:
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
                    onPressed: _onBottomButton,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0066FF),
                      foregroundColor: const Color(0xFFFFFFFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      _currentPageIndex == _lastIndex ? 'Старт' : 'Далее',
                      style: const TextStyle(fontWeight: FontWeight.w700),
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

/// ✅ данные одной страницы (чтобы не городить 3 разных виджета)
class _IntroData {
  final String imageAsset;
  final String title;
  final String subtitle;
  const _IntroData({
    required this.imageAsset,
    required this.title,
    required this.subtitle,
  });
}

/// ✅ индикатор “точки” (своими руками, без TabController)
/// МЕХАНИЗМ:
/// - count = сколько страниц
/// - index = какая активная
/// - рисуем Row кружков, активный делаем шире/ярче
class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({
    required this.count,
    required this.index,
    this.onDotTap,
  });

  final int count;
  final int index;
  final void Function(int i)? onDotTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final bool active = i == index;

        return GestureDetector(
          onTap: onDotTap == null ? null : () => onDotTap!(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 8,
            width: active ? 22 : 8, // ✅ активная “палочка”, неактивная “точка”
            decoration: BoxDecoration(
              color: active ? const Color(0xFF0066FF) : Colors.white24,
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        );
      }),
    );
  }
}
