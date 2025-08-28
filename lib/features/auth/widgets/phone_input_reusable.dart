import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:my_app/features/auth/config/country_config.dart';
import 'package:my_app/shared/theme/app_input_styles.dart';
import '../validators/input_phonevalidators.dart';

class PhoneNumberField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final void Function(String)? onChanged;
  final void Function(String)? onCountryChanged;
  final bool readOnly;
  final bool showCursor;

  const PhoneNumberField({
    super.key,
    required this.controller,
    this.focusNode,
    this.onChanged,
    this.onCountryChanged,
    this.readOnly = false,
    this.showCursor = true,
  });

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  String? error;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_validate);
  }

  void _validate() {
    setState(() {
      error = validateBolivianPhone(widget.controller.text);
    });
  }

  @override
  void dispose() {
    widget.controller.removeListener(_validate);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CountryCodePicker(
          onChanged: (country) {
            if (widget.onCountryChanged != null) {
              widget.onCountryChanged!(country.dialCode ?? '');
            }
          },
          initialSelection: defaultCountryCode,
          favorite: favoriteCountries,
          showCountryOnly: false,
          showOnlyCountryWhenClosed: false,
          textStyle: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.w400, color: Colors.black),
        ),
        Expanded(
          child: TextField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            keyboardType: TextInputType.phone,
            readOnly: widget.readOnly,
            showCursor: widget.showCursor,
            decoration: InputDecoration(
              labelText: 'Número de teléfono',
              border: const OutlineInputBorder(),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              //errorText: error,
            ),
            style: InputStyles.inputTextStyle,
            onChanged: widget.onChanged,
          ),
        ),
      ],
    );
  }
}
