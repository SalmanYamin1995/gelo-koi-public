import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_constants.dart';
import '../utils/money_formatter.dart';

/// Numeric keypad-friendly BDT amount input field.
class AmountTextField extends StatelessWidget {
  const AmountTextField({
    super.key,
    required this.controller,
    this.label = 'Amount',
    this.allowZero = false,
    this.allowNegative = false,
    this.autofocus = false,
    this.large = false,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final bool allowZero;
  final bool allowNegative;
  final bool autofocus;
  final bool large;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      autofocus: autofocus,
      keyboardType: TextInputType.numberWithOptions(
        decimal: true,
        signed: allowNegative,
      ),
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          allowNegative ? RegExp(r'[0-9.\-]') : RegExp(r'[0-9.]'),
        ),
      ],
      style: large
          ? Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              )
          : null,
      decoration: InputDecoration(
        labelText: label,
        prefixText: '${AppConstants.currencySymbol} ',
        prefixStyle: large
            ? Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                )
            : TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
        hintText: '0',
      ),
      onChanged: onChanged,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return allowZero ? null : 'Enter an amount';
        }
        final paisa = MoneyFormatter.parseToPaisa(
          value,
          allowNegative: allowNegative,
        );
        if (paisa == null) return 'Invalid amount';
        if (!allowZero && !allowNegative && paisa <= 0) {
          return 'Amount must be greater than 0';
        }
        return null;
      },
    );
  }
}
