import 'package:bank_app/main_screen/card_widget.dart';
import 'package:bank_app/main_screen/home_widget.dart';
import 'package:bank_app/main_screen/model/bank_card_model.dart';
import 'package:bank_app/main_screen/settings_widget.dart';
import 'package:bank_app/main_screen/statistic_widget.dart';
import 'package:bank_app/main_screen/ui/cards_app_bar.dart';
import 'package:bank_app/main_screen/ui/home_app_bar.dart';
import 'package:bank_app/main_screen/ui/settings_app_bar.dart';
import 'package:bank_app/main_screen/ui/stats_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;
  late final PageController _controller = PageController();
  BankCardModel? lastCard;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  PreferredSizeWidget? _appBarFor(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return const HomeAppBar();
      case 1:
        // если CardsAppBar принимает VoidCallback:
        return CardsAppBar(onAddPressed: () => openAddCardSheet());
      case 2:
        return const StatsAppBar();
      case 3:
        return const SettingsAppBar();
      default:
        return null;
    }
  }

  void _onItemTapped(int i) {
    setState(() => _index = i);
    _controller.animateToPage(
      i,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> openAddCardSheet() async {
    final BankCardModel? result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF161622),
      builder: (_) => const AddCardSheet(),
    );
    if (result != null) {
      setState(() => lastCard = result);
    }

    // TODO: если result != null -> сохранить карту/обновить список
    // print(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF161622),

      // Важно: НЕ фиксируем высоту, чтобы HomeAppBar (72) не обрезался
      appBar: _appBarFor(_index),

      body: PageView(
        controller: _controller,
        onPageChanged: (i) => setState(() => _index = i),
        children: [
          HomeWidget(card: lastCard),
          MyCardWidget(card: lastCard),
          StatisticWidget(),
          SettingsWidget(),
        ],
      ),

      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          height: 92,
          backgroundColor: const Color(0xFF27273A),
          indicatorColor: Colors.transparent,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              size: 32,
              color: selected
                  ? const Color(0xFF0066FF)
                  : const Color(0xFF8B8B94),
            );
          }),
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
          selectedIndex: _index,
          onDestinationSelected: _onItemTapped,
          destinations: [
            NavigationDestination(
              label: 'Home',
              icon: SvgPicture.asset(
                'images/icons/home.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF8B8B94),
                  BlendMode.srcIn,
                ),
              ),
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
