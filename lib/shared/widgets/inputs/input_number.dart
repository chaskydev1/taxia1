// import 'package:my_app/shared/widgets/inputs/input_number.dart';
// lib/shared/widgets/inputs/input_number.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Controller que expone el valor numérico ya parseado.
class NumberEditingController extends TextEditingController {
  final bool allowDecimal;
  final int decimalPlaces;
  final bool allowNegative;

  NumberEditingController({
    String? text,
    this.allowDecimal = true,
    this.decimalPlaces = 2,
    this.allowNegative = false,
  }) : super(text: text);

  /// Lee el valor numérico del texto (tolera coma o punto).
  num? get numberValue {
    final t = this.text.trim();
    if (t.isEmpty) return null;
    final normalized = t.replaceAll(',', '.');
    if (!allowDecimal) return int.tryParse(normalized);
    return num.tryParse(normalized);
  }

  /// Asigna un valor numérico y lo refleja en el texto.
  set numberValue(num? v) {
    if (v == null) {
      text = '';
      return;
    }
    if (!allowDecimal) {
      text = v.toInt().toString();
      return;
    }
    // Si es entero, evita decimales; si no, fija decimales.
    final isIntLike = (v is int) || (v == v.roundToDouble());
    text = isIntLike ? v.toString() : (v.toDouble()).toStringAsFixed(decimalPlaces);
  }
}

class NumberInput extends StatelessWidget {
  /// Recomendado: usa NumberEditingController para poder leer numberValue
  final TextEditingController controller;
  final String label;
  final int? maxDigits;
  final IconData? prefixIcon;
  final IconData? suffixIcon;

  /// Flags de formato/validación
  final bool allowDecimal;
  final int decimalPlaces;
  final bool allowNegative;

  const NumberInput({
    super.key,
    required this.controller,
    required this.label,
    this.maxDigits,
    this.prefixIcon,
    this.suffixIcon,
    this.allowDecimal = false,
    this.decimalPlaces = 2,
    this.allowNegative = false,
  });

  @override
  Widget build(BuildContext context) {
    // Regex dinámico según configuración
    final decimalPart = allowDecimal ? '([.,]\\d{0,$decimalPlaces})?' : '';
    final sign = allowNegative ? '-?' : '';
    final pattern = '^$sign\\d*$decimalPart\$';
    final reg = RegExp(pattern);

    return TextField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(
        decimal: allowDecimal,
        signed: allowNegative,
      ),
      inputFormatters: [
        FilteringTextInputFormatter.allow(reg),
        if (maxDigits != null) LengthLimitingTextInputFormatter(maxDigits!),
      ],
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        suffixIcon: suffixIcon != null ? Icon(suffixIcon) : null,
      ),
    );
  }
}


/* Ejemplo de uso:
late final NumberEditingController _nightPctCtrl;

@override
void initState() {
  super.initState();
  _nightPctCtrl = NumberEditingController(allowDecimal: true, decimalPlaces: 2);
}

@override
void dispose() {
  _nightPctCtrl.dispose();
  super.dispose();
}

NumberInput(
  controller: _nightPctCtrl,
  label: 'Recargo nocturno (%)',
  prefixIcon: Icons.nightlight_round,
  suffixIcon: Icons.percent,
  maxDigits: 3,
  allowDecimal: true, decimalPlaces: 2, // permite decimales
),
*/