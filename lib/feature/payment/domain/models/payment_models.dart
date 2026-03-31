import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_models.freezed.dart';
part 'payment_models.g.dart';

@freezed
class PaymentMethod with _$PaymentMethod {
  const factory PaymentMethod.applePay() = ApplePay;
  const factory PaymentMethod.card({
    required String cardholder,
    required String cardNumber, // masked in UI; keep raw here for demo
    required String expMonth,
    required String expYear,
    required String cvc,
  }) = CardMethod;

  factory PaymentMethod.fromJson(Map<String, dynamic> json) => _$PaymentMethodFromJson(json);
}

@freezed
class RentalRequest with _$RentalRequest {
  const factory RentalRequest({
    required String stationId,
    required PaymentMethod paymentMethod,
  }) = _RentalRequest;

  factory RentalRequest.fromJson(Map<String, dynamic> json) => _$RentalRequestFromJson(json);
}

@freezed
class RentalResult with _$RentalResult {
  const factory RentalResult({
    required String rentalId,
    required DateTime issuedAt,
  }) = _RentalResult;

  factory RentalResult.fromJson(Map<String, dynamic> json) => _$RentalResultFromJson(json);
}