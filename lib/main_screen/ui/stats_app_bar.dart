import 'package:flutter/material.dart';
import 'circle_icon_button.dart';

class StatsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const StatsAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF161622),
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,

      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          height: kToolbarHeight,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircleIconButton(
                  asset: 'images/icons/back.svg',
                  onTap: () => Navigator.of(context).maybePop(),
                  size: 55,
                  iconSize: 28,
                ),
              ),
              const Text(
                'Statistics',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: CircleIconButton(
                  asset: 'images/icons/bell.svg',
                  onTap: () {},
                  size: 55,
                  iconSize: 28,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
