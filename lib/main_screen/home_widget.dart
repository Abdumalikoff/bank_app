import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  static const double _radius = 24;

  TextStyle get _numberStyle => const TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 1.6,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  TextStyle get _nameStyle => TextStyle(
    fontSize: 15,
    color: Colors.white.withOpacity(0.90),
    fontWeight: FontWeight.w500,
  );

  TextStyle get _labelStyle => TextStyle(
    fontSize: 12,
    color: Colors.white.withOpacity(0.55),
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
  );

  TextStyle get _valueStyle => const TextStyle(
    fontSize: 15,
    color: Colors.white,
    fontWeight: FontWeight.w500,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ListView(
        children: [
          _GlassCard(),
          SizedBox(height: 30),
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

class _GlassCard extends StatelessWidget {
  const _GlassCard();

  static const double radius = HomeWidget._radius;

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
                        Text('4562', style: numberStyle),
                        const SizedBox(width: 18),
                        Text('1122', style: numberStyle),
                        const SizedBox(width: 18),
                        Text('4595', style: numberStyle),
                        const SizedBox(width: 18),
                        Text('7852', style: numberStyle),
                      ],
                    ),

                    const SizedBox(height: 18),
                    Text('abdumalikov behzod', style: nameStyle),
                    const SizedBox(height: 14),

                    Row(
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Expire Date', style: labelStyle),
                            const SizedBox(height: 6),
                            Text('10/23', style: valueStyle),
                          ],
                        ),
                        const SizedBox(width: 26),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('CVV', style: labelStyle),
                            const SizedBox(height: 6),
                            Text('1234', style: valueStyle),
                          ],
                        ),
                        const Spacer(),
                        SvgPicture.asset(
                          'images/icons/master.svg',
                          width: 22,
                          height: 22,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Mastercard',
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
