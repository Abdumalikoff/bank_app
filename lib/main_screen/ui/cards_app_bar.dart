import 'package:bank_app/main_screen/ui/circle_icon_button.dart';
import 'package:flutter/material.dart';

class CardsAppBar extends StatelessWidget implements PreferredSizeWidget {
  CardsAppBar({super.key, required this.onAddPressed});
  final VoidCallback onAddPressed;
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF161622),
      centerTitle: true,
      title: const Text(
        'My Cards',
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),

      // слева
      leadingWidth: 72, // место слева под кнопку + отступ
      leading: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: CircleIconButton(
          iconSize: 28,
          asset: 'images/icons/back.svg',
          onTap: () => Navigator.of(context).maybePop(),
        ),
      ),

      // справа
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: CircleIconButton(
            iconSize: 22,
            asset: 'images/icons/plus.svg',
            onTap: onAddPressed,
          ),
        ),
      ],
    );
  }
}
