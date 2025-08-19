import 'package:flutter/services.dart';

class PriceInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text;

    if (text.isEmpty) {
      return newValue;
    }

    final regex = RegExp(r'^\d+(\.\d{0,2})?$');
    if (regex.hasMatch(text)) {
      return newValue;
    }

    return oldValue;
  }
}

class SKUInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text.toUpperCase();

    if (text.length > 8) {
      text = text.substring(0, 8);
    }

    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      final char = text[i];

      if (i >= 4 && i <= 6) {
        if (RegExp(r'[0-9]').hasMatch(char)) {
          buffer.write(char);
        }
      } else {
        if (RegExp(r'[A-Z]').hasMatch(char)) {
          buffer.write(char);
        }
      }
    }

    final filteredText = buffer.toString();
    return TextEditingValue(
      text: filteredText,
      selection: TextSelection.collapsed(offset: filteredText.length),
    );
  }
}

class BarcodeInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.length > 10) {
      digits = digits.substring(0, 10);
    }

    String formatted;
    if (digits.length <= 5) {
      formatted = digits;
    } else {
      formatted = '${digits.substring(0, 5)}-${digits.substring(5)}';
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
