import 'package:bank_app/main_screen/card_widget.dart';

class BankCardModel {
  final String cardNumber;
  final String cardName;
  final String date;
  final String cardCVV;
  final CardBrand cardBrand;

  BankCardModel({
    required this.cardNumber,
    required this.cardName,
    required this.date,
    required this.cardCVV,
    required this.cardBrand,
  });
}
