import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SettingsWidget extends StatefulWidget {
  SettingsWidget({super.key});

  @override
  State<SettingsWidget> createState() => _SettingsWidgetState();
}

class _SettingsWidgetState extends State<SettingsWidget> {
  final TextStyle firstTextStyle = TextStyle(color: Colors.white, fontSize: 18);

  final TextStyle secondTextStyle = TextStyle(
    color: Color.fromRGBO(162, 162, 167, 1),
    fontSize: 16,
  );

  bool switchState = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Text('General', style: secondTextStyle),
          CustomListTile(firstText: 'Language', secondText: 'English'),
          Material(
            color: Colors.transparent,
            child: Ink(
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, 'profile');
                },
                child: CustomListTile(firstText: 'My Profile', secondText: ''),
              ),
            ),
          ),
          CustomListTile(firstText: 'Contact Us', secondText: ''),
          SizedBox(height: 20),
          Text('Security', style: secondTextStyle),
          CustomListTile(firstText: 'Change Password', secondText: ''),
          CustomListTile(firstText: 'Privacy Policy', secondText: ''),
          SizedBox(height: 10),
          Text(
            'Choose what data you share with us',
            style: TextStyle(
              color: Color.fromRGBO(162, 162, 167, 1),
              fontSize: 14,
            ),
          ),
          SizedBox(height: 20),
          Row(
            // mainAxisSize: MainAxisSize.min,
            children: [
              Text('Biometric', style: firstTextStyle),
              Spacer(),
              CupertinoSwitch(
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Color(0xFFAAAFB7),
                value: switchState,
                onChanged: (value) {
                  setState(() {
                    switchState = value;
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CustomListTile extends StatelessWidget {
  CustomListTile({
    super.key,
    required this.firstText,
    required this.secondText,
    this.leading,
  });
  final Widget? leading;
  final String? firstText;
  final String? secondText;
  final TextStyle secondTextStyle = TextStyle(
    color: Color.fromRGBO(162, 162, 167, 1),
    fontSize: 16,
  );
  final TextStyle firstTextStyle = TextStyle(color: Colors.white, fontSize: 18);
  final Widget chevronIcon = const Icon(
    Icons.chevron_right,
    color: Color(0xFFA2A2A7),
    size: 26,
  );
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        Row(
          children: [
            if (leading != null) ...[leading!, SizedBox(width: 20)],

            Text(firstText ?? '', style: firstTextStyle),
            Spacer(),
            Text(secondText ?? '', style: secondTextStyle),
            SizedBox(width: 20),
            chevronIcon,
          ],
        ),
        SizedBox(height: 10),
        Divider(color: Color(0xFF232533)),
      ],
    );
  }
}
