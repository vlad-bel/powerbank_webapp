import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbank_webapp/core/di/injection.dart';
import 'package:powerbank_webapp/core/router/router.gr.dart';
import 'package:powerbank_webapp/core/util/screen_size.dart';
import 'package:powerbank_webapp/feature/payment/domain/models/card_form_data.dart';
import 'package:powerbank_webapp/feature/payment/presentation/bloc/payment_bloc.dart';
import 'package:powerbank_webapp/feature/payment/presentation/view/card_form.dart';

@RoutePage()
class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key, @pathParam required this.stationId});

  final String stationId;

  @override
  Widget build(BuildContext context) {
    final bloc = getIt.get<PaymentBloc>();

    return BlocProvider(
      create: (_) => bloc..add(PaymentEvent.started(stationId: stationId)),
      child: const _PaymentView(),
    );
  }
}

class _PaymentView extends StatelessWidget {
  const _PaymentView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaymentBloc, PaymentState>(
      listener: (context, state) {
        if (state.result != null) {
          context.router.replace(const SuccessRoute());
        } else if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      builder: (context, state) {
        return LayoutBuilder(builder: (context, constraints) {
          final size = screenSizeFor(constraints.maxWidth);
          final verticalPad = switch (size) {
            ScreenSize.mobile => 16.0,
            ScreenSize.tablet => 24.0,
            ScreenSize.desktop => 32.0,
          };
          final maxCardWidth = switch (size) {
            ScreenSize.mobile => 560.0,
            ScreenSize.tablet => 720.0,
            ScreenSize.desktop => 900.0,
          };

          return Scaffold(
            appBar: AppBar(title: const Text('Аренда павербанка')),
            body: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxCardWidth),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: verticalPad),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Header(),
                      const SizedBox(height: 16),
                      _PaymentOptions(),
                      const Spacer(),
                      _BottomBar(),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final st = context.watch<PaymentBloc>().state;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.ev_station),
            const SizedBox(width: 12),
            Expanded(
              child:
              Text('Станция: ${st.stationId}', style: Theme.of(context).textTheme.titleMedium),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentOptions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<PaymentBloc>();
    final st = context.watch<PaymentBloc>().state;

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        ElevatedButton.icon(
          onPressed: st.applePayAvailable && !st.isSubmitting
              ? () => bloc.add(const PaymentEvent.chooseApplePay())
              : null,
          icon: const Icon(Icons.phone_iphone),
          label: const Text('Apple Pay'),
        ),
        ElevatedButton.icon(
          onPressed: st.isSubmitting ? null : () => _openCardForm(context),
          icon: const Icon(Icons.credit_card),
          label: const Text('Оплата картой'),
        ),
        if (st.chosenMethod != null)
          Chip(
            label: Text(_methodLabel(st)),
            avatar: const Icon(Icons.check_circle),
          ),
      ],
    );
  }

  String _methodLabel(PaymentState st) {
    return st.chosenMethod!.map(
      applePay: (_) => 'Выбрано: Apple Pay',
      card: (c) =>
      'Карта: ${c.cardNumber.isNotEmpty ? _mask(c.cardNumber) : '***'} / ${c.expMonth}/${c.expYear}',
    );
  }

  String _mask(String n) {
    final clean = n.replaceAll(' ', '');
    if (clean.length < 4) return '**** **** **** ****';
    return '**** **** **** ${clean.substring(clean.length - 4)}';
  }

  Future<void> _openCardForm(BuildContext context) async {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;
    final bloc = context.read<PaymentBloc>();

    Future<void> handleSubmit(CardFormData data) async {
      bloc.add(PaymentEvent.submitCard(
        cardholder: data.cardholder,
        number: data.number,
        expMonth: data.expMonth,
        expYear: data.expYear,
        cvc: data.cvc,
      ));
      Navigator.of(context).pop();
    }

    if (isMobile) {
      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: CardForm(onSubmit: handleSubmit),
        ),
      );
    } else {
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Данные карты'),
          content: SizedBox(width: 420, child: CardForm(onSubmit: handleSubmit)),
        ),
      );
    }
  }
}

class _BottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final st = context.watch<PaymentBloc>().state;
    final bloc = context.read<PaymentBloc>();

    return SizedBox(
      height: 56,
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed:
              st.isSubmitting ? null : () => bloc.add(const PaymentEvent.performPayment()),
              child: st.isSubmitting
                  ? const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  SizedBox(width: 12),
                  Text('Оплата...'),
                ],
              )
                  : const Text('Оплатить и получить павербанк'),
            ),
          ),
        ],
      ),
    );
  }
}