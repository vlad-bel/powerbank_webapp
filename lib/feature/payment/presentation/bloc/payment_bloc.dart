import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:powerbank_webapp/core/di/injection.dart';
import 'package:powerbank_webapp/feature/payment/data/repository/payment_repository.dart';
import 'package:powerbank_webapp/feature/payment/domain/models/payment_models.dart';

part 'payment_bloc.freezed.dart';

@freezed
class PaymentEvent with _$PaymentEvent {
  const factory PaymentEvent.started({required String stationId}) = _Started;

  const factory PaymentEvent.chooseApplePay() = _ChooseApplePay;

  const factory PaymentEvent.openCardForm() = _OpenCardForm;

  const factory PaymentEvent.submitCard({
    required String cardholder,
    required String number,
    required String expMonth,
    required String expYear,
    required String cvc,
  }) = _SubmitCard;

  const factory PaymentEvent.performPayment() = _PerformPayment;
}

@freezed
class PaymentState with _$PaymentState {
  const factory PaymentState({
    required String stationId,
    @Default(false) bool applePayAvailable,
    PaymentMethod? chosenMethod,
    @Default(false) bool isSubmitting,
    String? errorMessage,
    RentalResult? result,
  }) = _PaymentState;

  factory PaymentState.initial() => const PaymentState(stationId: '');
}

@Injectable()
class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository repo = getIt.get<PaymentRepository>();

  PaymentBloc() : super(PaymentState.initial()) {
    on<_Started>((e, emit) async {
      final supported = await repo.isApplePayAvailable();
      emit(state.copyWith(stationId: e.stationId, applePayAvailable: supported));
    });

    on<_ChooseApplePay>((e, emit) {
      emit(state.copyWith(chosenMethod: const PaymentMethod.applePay()));
    });

    on<_OpenCardForm>((e, emit) {
// только открывает форму - обработка в UI
    });

    on<_SubmitCard>((e, emit) {
      emit(state.copyWith(
        chosenMethod: PaymentMethod.card(
          cardholder: e.cardholder,
          cardNumber: e.number,
          expMonth: e.expMonth,
          expYear: e.expYear,
          cvc: e.cvc,
        ),
      ));
    });

    on<_PerformPayment>((e, emit) async {
      final method = state.chosenMethod;
      if (method == null) {
        emit(state.copyWith(errorMessage: 'Выберите способ оплаты.'));
        return;
      }
      emit(state.copyWith(isSubmitting: true, errorMessage: null));
      try {
        final result = await repo.createRental(
          RentalRequest(stationId: state.stationId, paymentMethod: method),
        );
        emit(state.copyWith(isSubmitting: false, result: result));
      } catch (err) {
        emit(state.copyWith(isSubmitting: false, errorMessage: 'Не удалось выполнить оплату.'));
      }
    });
  }
}
