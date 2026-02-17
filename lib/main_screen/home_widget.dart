import 'dart:ui';
import 'package:bank_app/main_screen/card_widget.dart';
import 'package:bank_app/main_screen/model/bank_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key, required this.card});
  final BankCardModel? card;

  static const double _radius = 24;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ListView(
        children: [
          const SizedBox(height: 30),
          if (card != null) ...[
            GlassCard(card: card!),
            const SizedBox(height: 30),
          ],
          ActionsWidget(),
          SizedBox(height: 30),
          Row(
            children: [
              Text(
                'Transaction',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacer(),
              Text(
                'Sell All',
                style: TextStyle(fontSize: 16, color: Color(0xFF0066FF)),
              ),
            ],
          ),
          SizedBox(height: 10),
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

class GlassCard extends StatelessWidget {
  GlassCard({super.key, required this.card});
  final BankCardModel card;

  static const double radius = HomeWidget._radius;

  String formatNumber(String input) {
    final digits = input.replaceAll(RegExp(r'\D'), ''); // оставили только цифры
    final buf = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      buf.write(digits[i]);
      final isGroupEnd = (i + 1) % 4 == 0;
      final isNotLast = i + 1 != digits.length;
      if (isGroupEnd && isNotLast) buf.write(' ');
    }

    return buf.toString();
  }

  TextStyle get numberStyle => const TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 1.6,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  TextStyle get nameStyle => TextStyle(
    fontSize: 15,
    color: Colors.white.withOpacity(0.90),
    fontWeight: FontWeight.w500,
  );

  TextStyle get labelStyle => TextStyle(
    fontSize: 12,
    color: Colors.white.withOpacity(0.55),
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
  );

  TextStyle get valueStyle => const TextStyle(
    fontSize: 15,
    color: Colors.white,
    fontWeight: FontWeight.w500,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  String brandName(CardBrand b) {
    switch (b) {
      case CardBrand.visa:
        return '';
      case CardBrand.uzcard:
        return 'Uzcard';
      case CardBrand.mastercard:
        return 'Mastercard';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF2A2F55).withOpacity(0.55),
                const Color(0xFF14162B).withOpacity(0.45),
              ],
            ),
            border: Border.all(color: Colors.white.withOpacity(0.20)),
          ),
          child: Stack(
            children: [
              // 1) карта точками (лучше PNG с прозрачностью; JPG может показать “шахматку”)
              Positioned.fill(
                child: Opacity(
                  opacity: 0.12,
                  child: ColorFiltered(
                    // тонируем в холодный цвет, чтобы попадало в стиль
                    colorFilter: const ColorFilter.mode(
                      Color(0xFF8FA2FF),
                      BlendMode.modulate,
                    ),
                    child: Image.asset(
                      'images/map.jpg',
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
              ),

              // 2) glow справа снизу
              Positioned(
                right: -80,
                bottom: -120,
                child: Container(
                  width: 360,
                  height: 360,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.16),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // 3) верхний “блик” (делает стекло объемнее)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                      colors: [
                        Colors.white.withOpacity(0.10),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // 4) контент
              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          'images/icons/sim.svg',
                          width: 28,
                          height: 28,
                          colorFilter: ColorFilter.mode(
                            Colors.white.withOpacity(0.75),
                            BlendMode.srcIn,
                          ),
                        ),
                        const Spacer(),
                        SvgPicture.asset(
                          'images/icons/wifi.svg',
                          width: 26,
                          height: 26,
                          colorFilter: ColorFilter.mode(
                            Colors.white.withOpacity(0.75),
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),

                    // номер карты: фиксированный gap (выглядит “дороже”, чем spaceEvenly)
                    Row(
                      children: [
                        Text(formatNumber(card.cardNumber), style: numberStyle),
                        // const SizedBox(width: 18),
                        // Text('1122', style: numberStyle),
                        // const SizedBox(width: 18),
                        // Text('4595', style: numberStyle),
                        // const SizedBox(width: 18),
                        // Text('7852', style: numberStyle),
                      ],
                    ),

                    const SizedBox(height: 18),
                    Text(card.cardName, style: nameStyle),
                    const SizedBox(height: 14),

                    Row(
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Expire Date', style: labelStyle),
                            const SizedBox(height: 6),
                            Text(card.date, style: valueStyle),
                          ],
                        ),
                        const SizedBox(width: 26),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('CVV', style: labelStyle),
                            const SizedBox(height: 6),
                            Text(card.cardCVV, style: valueStyle),
                          ],
                        ),
                        const Spacer(),
                        SvgPicture.asset(
                          brandAsset(card.cardBrand),
                          width: 22,
                          height: 22,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          brandName(card.cardBrand),
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.85),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ActionsWidget extends StatelessWidget {
  ActionsWidget({super.key});

  final TextStyle styleText = TextStyle(
    color: Colors.white.withOpacity(0.55),
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _item('images/icons/sent.svg', 'Sent'),
        _item('images/icons/receive.svg', 'Receive'),
        _item('images/icons/dollar.svg', 'Loan'),
        _item('images/icons/topup.svg', 'Topup'),
      ],
    );
  }

  Widget _item(String asset, String label) {
    return SizedBox(
      width: 82, // чтобы всё было ровно по ширине как в шаблоне
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              // объём вместо плоского цвета
              gradient: RadialGradient(
                center: const Alignment(-0.35, -0.45),
                radius: 1.1,
                colors: [
                  const Color(0xFF2B2F44).withOpacity(0.70),
                  const Color(0xFF1E1E2D).withOpacity(0.70),
                ],
              ),
            ),
            child: Center(
              child: SvgPicture.asset(
                asset,
                width: 28,
                height: 28,
                colorFilter: ColorFilter.mode(
                  Colors.white.withOpacity(0.92),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12), // в шаблоне больше воздуха
          Text(label, style: styleText),
        ],
      ),
    );
  }
}

class TransactionWidget extends StatelessWidget {
  final String svgImage;
  final String title;
  final String subtitle;
  final String price;
  const TransactionWidget({
    super.key,
    required this.svgImage,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10),
        Row(
          children: [
            SizedBox(
              width: 82, // чтобы всё было ровно по ширине как в шаблоне
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      // объём вместо плоского цвета
                      gradient: RadialGradient(
                        center: const Alignment(-0.35, -0.45),
                        radius: 1.1,
                        colors: [
                          const Color(0xFF2B2F44).withOpacity(0.70),
                          const Color(0xFF1E1E2D).withOpacity(0.70),
                        ],
                      ),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        svgImage,
                        width: 28,
                        height: 28,
                        colorFilter: ColorFilter.mode(
                          Colors.white.withOpacity(0.92),
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Color(0xFF8B8B91)),
                ),
              ],
            ),
            Spacer(),
            Text(
              price,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
