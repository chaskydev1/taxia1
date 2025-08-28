// validators/input_phone.dart

String? validateBolivianPhone(String value) {
  if (value.isEmpty) return null;

  if (!RegExp(r'^[67]').hasMatch(value)) {
    return 'Numero incorrecto 6-7';
  }

  if (value.length != 8) {
    return 'Debe tener 8 dígitos';
  }

  return null;
}
