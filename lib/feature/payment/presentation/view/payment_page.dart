import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:powerbank_webapp/core/di/injection.dart';
import 'package:powerbank_webapp/core/router/router.gr.dart';
import 'package:powerbank_webapp/core/theme/app_styles.dart';
import 'package:powerbank_webapp/core/theme/app_theme.dart';
import 'package:powerbank_webapp/core/util/money_formatter.dart';
import 'package:powerbank_webapp/core/util/screen_size.dart';
import 'package:powerbank_webapp/feature/payment/domain/models/card_form_data.dart';
import 'package:powerbank_webapp/feature/payment/presentation/bloc/payment_bloc.dart';
import 'package:powerbank_webapp/feature/payment/presentation/view/card_form.dart';
import 'package:powerbank_webapp/gen/assets.gen.dart';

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
            backgroundColor: context.theme.appColors.appBackground,
            body: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxCardWidth),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: _buildBody(size),
                ),
              ),
            ),
          );
        });
      },
    );
  }

  Widget _buildBody(ScreenSize size) {
    switch (size) {
      case ScreenSize.mobile:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(),
            const SizedBox(height: 48),
            _PaymentOptions(),
            _Separator(),
            const SizedBox(height: 30),
            const _ApplePayButton(),
            const SizedBox(height: 18),
            _Separator(),
            const SizedBox(height: 18),
            const _SelectCardButton(),
            Spacer(),
            Center(child: _SupportButton()),
          ],
        );
      case ScreenSize.tablet:
        return Column(
          children: [
            _Header(),
            const SizedBox(height: 16),
            _PaymentOptions(),
            const Spacer(),
            _BottomBar(),
          ],
        );
      case ScreenSize.desktop:
        return Column(
          children: [
            _Header(),
            const SizedBox(height: 16),
            _PaymentOptions(),
            const Spacer(),
            _BottomBar(),
          ],
        );
    }
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final st = context.watch<PaymentBloc>().state;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [SvgPicture.asset(Assets.icons.icLogo)],
    );
  }
}

class _PaymentOptions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<PaymentBloc>();
    final st = context.watch<PaymentBloc>().state;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Monthly Subscription",
          style: AppStyles.titleM.copyWith(
            color: context.theme.appColors.textPrimary,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Text(
              "\$${MoneyFormatter.getFormattedValue(4.99)}",
              style: AppStyles.titleL.copyWith(
                color: context.theme.appColors.textPrimary,
              ),
            ),
            const SizedBox(width: 13),
            Text(
              "\$${MoneyFormatter.getFormattedValue(9.99)}",
              style: AppStyles.titleM.copyWith(
                color: context.theme.appColors.textSecondary,
                decoration: TextDecoration.lineThrough,
                decorationColor: context.theme.appColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          "First month only",
          style: AppStyles.textS.copyWith(
            color: context.theme.appColors.textSecondary,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
    // return Wrap(
    //   spacing: 12,
    //   runSpacing: 12,
    //   children: [
    //     ElevatedButton.icon(
    //       onPressed: st.applePayAvailable && !st.isSubmitting
    //           ? () => bloc.add(const PaymentEvent.chooseApplePay())
    //           : null,
    //       icon: const Icon(Icons.phone_iphone),
    //       label: const Text('Apple Pay'),
    //     ),
    //     ElevatedButton.icon(
    //       onPressed: st.isSubmitting ? null : () => _openCardForm(context),
    //       icon: const Icon(Icons.credit_card),
    //       label: const Text('Оплата картой'),
    //     ),
    //     if (st.chosenMethod != null)
    //       Chip(
    //         label: Text(_methodLabel(st)),
    //         avatar: const Icon(Icons.check_circle),
    //       ),
    //   ],
    // );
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

class _ApplePayButton extends StatefulWidget {
  const _ApplePayButton({super.key});

  @override
  State<_ApplePayButton> createState() => _ApplePayButtonState();
}

class _ApplePayButtonState extends State<_ApplePayButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.all(
        Radius.circular(14),
      ),
      child: Ink(
        decoration: BoxDecoration(
          color: context.theme.appColors.applePayButton,
          borderRadius: BorderRadius.all(
            Radius.circular(14),
          ),
        ),
        padding: EdgeInsets.symmetric(vertical: 14),
        child: Center(
          child: SvgPicture.asset(Assets.icons.icAppleLogo),
        ),
      ),
    );
  }
}

class _SelectCardButton extends StatelessWidget {
  const _SelectCardButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        padding: EdgeInsets.symmetric(vertical: 18),
        child: Row(
          children: [
            SvgPicture.asset(Assets.icons.icCard),
            const SizedBox(width: 12),
            Text(
              "Debit or credit card",
              style: AppStyles.text.copyWith(
                color: context.theme.appColors.textPrimary,
              ),
            ),
            Spacer(),
            Icon(
              Icons.chevron_right_rounded,
              color: context.theme.appColors.textPrimary,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportButton extends StatelessWidget {
  const _SupportButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        padding: EdgeInsets.symmetric(vertical: 14),
        width: 200,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Nothing happened? ",
              style: AppStyles.textS.copyWith(
                color: context.theme.appColors.textSecondary,
              ),
            ),
            Text(
              "Contact support",
              style: AppStyles.textS.copyWith(
                color: context.theme.appColors.textSecondary,
                decoration: TextDecoration.underline,
                decorationColor: context.theme.appColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Separator extends StatelessWidget {
  const _Separator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      color: context.theme.appColors.separator,
    );
  }
}
