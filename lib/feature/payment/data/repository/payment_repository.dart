import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:powerbank_webapp/feature/payment/domain/models/payment_models.dart';

@Injectable()
class PaymentRepository {
  Future<RentalResult> createRental(RentalRequest req) async {
    await Future.delayed(const Duration(seconds: 2));
    return RentalResult(rentalId: 'rental_${DateTime.now().millisecondsSinceEpoch}', issuedAt: DateTime.now());
  }

  Future<bool> isApplePayAvailable() async {
    return true;
  }
}