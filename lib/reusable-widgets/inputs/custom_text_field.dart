import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData prefixIcon;
  final bool isPassword;
  final bool? obscureText;
  final VoidCallback? onToggleObscure;
  final ValueChanged<String>? onChangeText;
  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.prefixIcon,
    this.isPassword = false,
    this.obscureText = true,
    this.onToggleObscure,
    this.onChangeText,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isPassword ? obscureText! : false,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(prefixIcon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(obscureText! ? Icons.visibility_off : Icons.visibility),
          onPressed: onToggleObscure,
        )
            : null,
      ),
      validator: validator,
      onChanged: onChangeText,
    );
  }
}