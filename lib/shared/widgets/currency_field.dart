import 'package:flutter/material.dart';

class CurrencyField extends StatelessWidget {
  const CurrencyField({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText = '0.00',
    this.onChanged,
    this.validator,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final String? labelText;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final bool autofocus;

  static int toMinorUnits(String text) {
    final cleaned = text.trim().replaceAll(',', '');
    final value = double.tryParse(cleaned);
    if (value == null || value < 0) return 0;
    return (value * 100).round();
  }

  static String fromMinorUnits(int minorUnits) {
    final major = minorUnits ~/ 100;
    final minor = minorUnits % 100;
    return '$major.${minor.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      autofocus: autofocus,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        border: const OutlineInputBorder(),
        prefixText: '\u00a0 ',
      ),
      onChanged: onChanged,
      validator: validator,
    );
  }
}
