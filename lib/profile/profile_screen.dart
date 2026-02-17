import 'package:bank_app/main_screen/settings_widget.dart';
import 'package:bank_app/main_screen/ui/circle_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF161622),
      appBar: AppBar(
        backgroundColor: const Color(0xFF161622),
        centerTitle: true,
        title: const Text(
          'Profile',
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
              asset: 'images/icons/userEdit.svg',
              onTap: () {},
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(height: 20),
            UserInfo(),
            SizedBox(height: 20),
            CustomListTile(
              firstText: 'Personal Information',
              secondText: '',
              leading: SvgPicture.asset(
                'images/icons/person.svg',
                width: 30,
                height: 30,
                color: Colors.white,
              ),
            ),
            CustomListTile(
              firstText: 'Payment Preferences',
              secondText: '',
              leading: SvgPicture.asset(
                'images/icons/card.svg',
                width: 30,
                height: 30,
                color: Colors.white,
              ),
            ),
            CustomListTile(
              firstText: 'Banks and Cards',
              secondText: '',
              leading: SvgPicture.asset(
                'images/icons/cards.svg',
                width: 30,
                height: 30,
                color: Colors.white,
              ),
            ),
            CustomListTile(
              firstText: 'Notifications',
              secondText: '',
              leading: SvgPicture.asset(
                'images/icons/bell.svg',
                width: 30,
                height: 30,
                color: Colors.white,
              ),
            ),
            CustomListTile(
              firstText: 'Message Center',
              secondText: '',
              leading: SvgPicture.asset(
                'images/icons/chat.svg',
                width: 30,
                height: 30,
                color: Colors.white,
              ),
            ),
            CustomListTile(
              firstText: 'Adress',
              secondText: '',
              leading: SvgPicture.asset(
                'images/icons/location.svg',
                width: 30,
                height: 30,
                color: Colors.white,
              ),
            ),
            CustomListTile(
              firstText: 'Settings',
              secondText: '',
              leading: SvgPicture.asset(
                'images/icons/settings.svg',
                width: 30,
                height: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UserInfo extends StatelessWidget {
  const UserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: const Color(0xFF161622),
          backgroundImage: const AssetImage('images/it.png'),
        ),
        SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Behzod Abdumalikov',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              'flutter developer',
              style: TextStyle(color: Color(0xFF7E848D), fontSize: 16),
            ),
          ],
        ),
      ],
    );
  }
}
