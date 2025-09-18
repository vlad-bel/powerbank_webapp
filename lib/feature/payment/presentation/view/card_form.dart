import 'package:flutter/material.dart';
import 'package:powerbank_webapp/feature/payment/domain/models/card_form_data.dart';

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
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _cardholder,
                decoration: const InputDecoration(labelText: 'Держатель карты'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Укажите имя' : null,
              ),
              TextFormField(
                controller: _number,
                decoration: const InputDecoration(labelText: 'Номер карты'),
                keyboardType: TextInputType.number,
                validator: (v) => (v == null || v.replaceAll(' ', '').length < 12) ? 'Некорректный номер' : null,
              ),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _exp,
                      decoration: const InputDecoration(labelText: 'MM/YY'),
                      keyboardType: TextInputType.number,
                      validator: (v) => (v == null || !RegExp(r'^\d\d/\d\d$').hasMatch(v)) ? 'Формат MM/YY' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _cvc,
                      decoration: const InputDecoration(labelText: 'CVC'),
                      keyboardType: TextInputType.number,
                      validator: (v) => (v == null || v.length < 3) ? 'Некорректный CVC' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _submit,
                  child: const Text('Сохранить'),
                ),
              ),
            ],
          ),
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.all(12),
      child: content,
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