import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final bool obscureText;
  final TextInputType keyboardType;
  final Function(String?) onSaved;

  const CustomTextField({
    super.key,
    required this.label,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    required this.onSaved,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: (value) => (value == null || value.isEmpty) ? "Enter $label" : null,
      onSaved: onSaved,
    );
  }
}
