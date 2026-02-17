import 'package:bank_app/main_screen/model/bank_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/services.dart';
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
Future<BankCardModel?> showAddCardSheet(BuildContext context) {
  return showModalBottomSheet<BankCardModel>(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color(0xFF161622),
    builder: (_) => const AddCardSheet(),
  );
}

class MyCardWidget extends StatelessWidget {
  const MyCardWidget({super.key, required this.card});
  final BankCardModel? card;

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

  final numberCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  final dateCtrl = TextEditingController();
  final cvvCtrl = TextEditingController();

  @override
  void dispose() {
    numberCtrl.dispose();
    nameCtrl.dispose();
    dateCtrl.dispose();
    cvvCtrl.dispose();
    super.dispose();
  }

  String? validateCardNumber(String text) {
    final digits = text.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 16) return 'Card number must be 16 digits';
    return null;
  }

  String? validateExpire(String text) {
    // ожидаем MM/YY
    final m = RegExp(r'^(\d{2})/(\d{2})$').firstMatch(text);
    if (m == null) return 'Use format MM/YY';

    final month = int.tryParse(m.group(1)!) ?? 0;
    if (month < 1 || month > 12) return 'Month must be 01..12';

    return null;
  }

  String? validateCvv(String text) {
    if (!RegExp(r'^\d{4}$').hasMatch(text)) return 'CVV must be 4 digits';
    return null;
  }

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
                  style: TextStyle(color: Colors.white),
                  controller: nameCtrl,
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
                            keyboardType: TextInputType.number,
                            inputFormatters: [ExpireDateFormatter()],
                            style: TextStyle(color: Colors.white),
                            controller: dateCtrl,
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
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(4),
                            ],
                            style: TextStyle(color: Colors.white),
                            controller: cvvCtrl,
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
                  inputFormatters: [CardNumberFormatter(maxDigits: 16)],
                  keyboardType: TextInputType.number,
                  style: TextStyle(color: Colors.white),
                  controller: numberCtrl,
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
                    onTap: () {
                      final err1 = validateCardNumber(numberCtrl.text);
                      final err2 = validateExpire(dateCtrl.text);
                      final err3 = validateCvv(cvvCtrl.text);

                      if (err1 != null || err2 != null || err3 != null) {
                        final msg = [
                          err1,
                          err2,
                          err3,
                        ].whereType<String>().join('\n');
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                msg,
                                style: const TextStyle(color: Colors.white),
                              ),
                              backgroundColor: Colors.red,
                              duration: const Duration(seconds: 5),
                              behavior: SnackBarBehavior
                                  .floating, // чуть выше от низа
                            ),
                          );

                        return;
                      }

                      // ок — создаём BankCardModel и pop

                      final bankCard = BankCardModel(
                        cardNumber: numberCtrl.text,
                        cardName: nameCtrl.text,
                        date: dateCtrl.text,
                        cardCVV: cvvCtrl.text,
                        cardBrand: _brand,
                      );

                      Navigator.pop(context, bankCard);
                    },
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

class CardNumberFormatter extends TextInputFormatter {
  CardNumberFormatter({this.maxDigits = 16});
  final int maxDigits;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // оставляем только цифры
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');

    // режем до maxDigits
    if (digits.length > maxDigits) digits = digits.substring(0, maxDigits);

    // собираем с пробелами по 4
    final buf = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      buf.write(digits[i]);
      final isGroupEnd = (i + 1) % 4 == 0;
      final isNotLast = i + 1 != digits.length;
      if (isGroupEnd && isNotLast) buf.write(' ');
    }

    final text = buf.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class ExpireDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 4) digits = digits.substring(0, 4);

    String text;
    if (digits.length <= 2) {
      text = digits;
    } else {
      text = '${digits.substring(0, 2)}/${digits.substring(2)}';
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
