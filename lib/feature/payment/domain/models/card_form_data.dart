class CardFormData {
  final String cardholder;
  final String number;
  final String expMonth;
  final String expYear;
  final String cvc;

  CardFormData({
    required this.cardholder,
    required this.number,
    required this.expMonth,
    required this.expYear,
    required this.cvc,
  });
}