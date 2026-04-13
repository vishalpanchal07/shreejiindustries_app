import 'package:flutter/services.dart';

class RestrictedTextInputFormatter extends TextInputFormatter {
  final RegExp _regExp;

  RestrictedTextInputFormatter(this._regExp);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (_regExp.hasMatch(newValue.text)) {
      return oldValue;
    }
    return newValue;
  }
}