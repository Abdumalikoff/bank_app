import 'package:flutter/material.dart';
import 'circle_icon_button.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF161622),
      elevation: 0,
      toolbarHeight: preferredSize.height,

      // одинаковые отступы как в остальных
      leadingWidth: 72,
      leading: const Padding(
        padding: EdgeInsets.only(left: 16),
        child: CircleAvatar(
          radius: 22,
          child: Icon(Icons.person, color: Colors.black, size: 28),
        ),
      ),

      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back',
              style: TextStyle(fontSize: 14, color: Color(0xFF7E848D)),
            ),
            SizedBox(height: 6),
            Text(
              'Behzod Abdumalikov',
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
        ),
      ),

      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: CircleIconButton(
            asset: 'images/icons/search.svg',
            onTap: () {},
            size: 55,
            iconSize: 28,
          ),
        ),
      ],
    );
  }
}
