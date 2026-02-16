import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:bank_app/main_screen/home_widget.dart'; // тут у тебя GlassCard и TransactionWidget

enum CardBrand { mastercard, visa, uzcard }

String brandAsset(CardBrand b) {
  switch (b) {
    case CardBrand.visa:
      return 'images/icons/visa.svg';
    case CardBrand.uzcard:
      return 'images/icons/uzcard.svg';
    case CardBrand.mastercard:
      return 'images/icons/master.svg';
  }
}

/// Вызывай эту функцию при нажатии на плюс.
/// Она откроет шит и вернёт выбранный бренд (или null, если закрыли).
Future<CardBrand?> showAddCardSheet(BuildContext context) {
  return showModalBottomSheet<CardBrand>(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color(0xFF161622),
    builder: (_) => const AddCardSheet(),
  );
}

class MyCardWidget extends StatelessWidget {
  const MyCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ListView(
        children: const [
          SizedBox(height: 30),
          GlassCard(),
          SizedBox(height: 30),

          TransactionWidget(
            svgImage: 'images/icons/apple.svg',
            title: 'Apple',
            subtitle: 'Entertainment',
            price: '- \$5.99',
          ),
          SizedBox(height: 10),
          TransactionWidget(
            svgImage: 'images/icons/spotify.svg',
            title: 'Spotify',
            subtitle: 'Music',
            price: '- \$12.50',
          ),
          SizedBox(height: 10),
          TransactionWidget(
            svgImage: 'images/icons/transfer.svg',
            title: 'Money Transfer',
            subtitle: 'Transaction',
            price: '\$300',
          ),
          SizedBox(height: 10),
          TransactionWidget(
            svgImage: 'images/icons/korzina.svg',
            title: 'Grocery',
            subtitle: 'Shopping',
            price: '- \$80',
          ),
        ],
      ),
    );
  }
}

class AddCardSheet extends StatefulWidget {
  const AddCardSheet({super.key});

  @override
  State<AddCardSheet> createState() => _AddCardSheetState();
}

class _AddCardSheetState extends State<AddCardSheet> {
  CardBrand _brand = CardBrand.mastercard;

  @override
  Widget build(BuildContext context) {
    final keyboard = MediaQuery.of(context).viewInsets.bottom;
    final heightFactor = keyboard > 0 ? 0.85 : 0.5;

    return FractionallySizedBox(
      heightFactor: heightFactor,
      widthFactor: 1,
      child: Padding(
        padding: EdgeInsets.only(bottom: keyboard),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 6),

                // Заголовок + выбор бренда
                Row(
                  children: [
                    SizedBox(width: 40),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Add Card',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),

                    // чтобы кнопка не прилипала к краю
                    PopupMenuButton<CardBrand>(
                      color: const Color(0xFF27273A),
                      onSelected: (v) => setState(() => _brand = v),
                      itemBuilder: (ctx) => [
                        PopupMenuItem(
                          value: CardBrand.visa,
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                brandAsset(CardBrand.visa),
                                width: 24,
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'Visa',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: CardBrand.uzcard,
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                brandAsset(CardBrand.uzcard),
                                width: 24,
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'Uzcard',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: CardBrand.mastercard,
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                brandAsset(CardBrand.mastercard),
                                width: 24,
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'Mastercard',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      child: SvgPicture.asset(
                        brandAsset(_brand),
                        width: 44,
                        height: 28,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  'Cardholder Name',
                  style: TextStyle(fontSize: 16, color: Color(0xFFA2A2A7)),
                ),
                TextField(
                  cursorColor: Colors.white,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    prefixIcon: Icon(Icons.person),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF7E848D)),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Expire Date',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFFA2A2A7),
                            ),
                          ),
                          TextField(
                            cursorColor: Colors.white,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFF7E848D),
                                ),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'CVV',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFFA2A2A7),
                            ),
                          ),
                          TextField(
                            cursorColor: Colors.white,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFF7E848D),
                                ),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  'Card Number',
                  style: TextStyle(fontSize: 16, color: Color(0xFFA2A2A7)),
                ),
                TextField(
                  cursorColor: Colors.white,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    prefixIcon: Icon(Icons.wallet_outlined),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF7E848D)),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: GradientButton(
                    text: 'Save',
                    onTap: () => Navigator.pop(context, _brand),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  const GradientButton({
    super.key,
    required this.text,
    required this.onTap,
    this.height = 52,
  });

  final String text;
  final VoidCallback onTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: RadialGradient(
              center: const Alignment(-0.35, -0.45),
              radius: 1.1,
              colors: [
                const Color(0xFF2B2F44).withOpacity(0.70),
                const Color(0xFF1E1E2D).withOpacity(0.70),
              ],
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Center(
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
