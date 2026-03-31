import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:powerbank_webapp/core/theme/app_styles.dart';
import 'package:powerbank_webapp/core/theme/app_theme.dart';
import 'package:powerbank_webapp/feature/payment/domain/models/card_form_data.dart';
import 'package:powerbank_webapp/feature/payment/presentation/view/gradient_button.dart';
import 'package:powerbank_webapp/gen/assets.gen.dart';

class CardForm extends StatefulWidget {
  final void Function(CardFormData data) onSubmit;

  const CardForm({super.key, required this.onSubmit});

  @override
  State<CardForm> createState() => _CardFormState();
}

class _CardFormState extends State<CardForm> {
  final _formKey = GlobalKey<FormState>();
  final _cardholder = TextEditingController();
  final _number = TextEditingController();
  final _exp = TextEditingController();
  final _cvc = TextEditingController();

  final cardMask = MaskTextInputFormatter(
    mask: '#### #### #### ####',
    filter: {'#': RegExp(r'\d')},
  );

  final dateMask = MaskTextInputFormatter(
    mask: '##/##',
    filter: {'#': RegExp(r'\d')},
  );

  final cvvMask = MaskTextInputFormatter(
    mask: '###',
    filter: {'#': RegExp(r'\d')},
  );

  @override
  void dispose() {
    _cardholder.dispose();
    _number.dispose();
    _exp.dispose();
    _cvc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 6,
            width: 100,
            decoration: BoxDecoration(
              color: context.theme.appColors.bottomSheetToggle,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "Enter your card details",
            style: AppStyles.titleS.copyWith(
              color: context.theme.appColors.textPrimary,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(
                color: context.theme.appColors.cardsBackground,
                borderRadius: BorderRadius.circular(16)),
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      Assets.icons.icCard,
                      color: context.theme.appColors.textPrimary,
                      width: 24,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "Debit or credit card",
                      style: AppStyles.titleS.copyWith(
                        color: context.theme.appColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        key: const ValueKey('cardholder'),
                        controller: _cardholder,
                        decoration: InputDecoration(
                          labelText: 'Держатель карты',
                          filled: true,
                          fillColor: context.theme.appColors.appBackground,
                          focusColor: context.theme.appColors.appBackground,
                          hoverColor: context.theme.appColors.appBackground,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Укажите имя' : null,
                      ),
                      SizedBox(height: 6),
                      TextFormField(
                        key: const ValueKey('number'),
                        controller: _number,
                        keyboardType: TextInputType.number,
                        inputFormatters: [cardMask],
                        decoration: InputDecoration(
                          labelText: 'Номер карты',
                          filled: true,
                          fillColor: context.theme.appColors.appBackground,
                          focusColor: context.theme.appColors.appBackground,
                          hoverColor: context.theme.appColors.appBackground,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => (v == null || v.replaceAll(' ', '').length < 12)
                            ? 'Некорректный номер'
                            : null,
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              key: const ValueKey('exp'),
                              controller: _exp,
                              keyboardType: TextInputType.number,
                              inputFormatters: [dateMask],
                              decoration: InputDecoration(
                                labelText: 'MM/YY',
                                filled: true,
                                fillColor: context.theme.appColors.appBackground,
                                focusColor: context.theme.appColors.appBackground,
                                hoverColor: context.theme.appColors.appBackground,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              validator: (v) => (v == null || !RegExp(r'^\d\d/\d\d$').hasMatch(v))
                                  ? 'Формат MM/YY'
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TextFormField(
                              key: const ValueKey('cvc'),
                              controller: _cvc,
                              keyboardType: TextInputType.number,
                              inputFormatters: [cvvMask],
                              decoration: InputDecoration(
                                labelText: 'CVC',
                                filled: true,
                                fillColor: context.theme.appColors.appBackground,
                                focusColor: context.theme.appColors.appBackground,
                                hoverColor: context.theme.appColors.appBackground,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              validator: (v) =>
                                  (v == null || v.length < 3) ? 'Некорректный CVC' : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      GradientButton(
                        onTap: () {},
                        child: Text(
                          "Continue",
                          style: AppStyles.button.copyWith(
                            color: context.theme.appColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final parts = _exp.text.split('/');
    widget.onSubmit(
      CardFormData(
        cardholder: _cardholder.text.trim(),
        number: _number.text.trim(),
        expMonth: parts[0],
        expYear: parts[1],
        cvc: _cvc.text.trim(),
      ),
    );
  }
}
