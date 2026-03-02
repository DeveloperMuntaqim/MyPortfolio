import 'package:flutter/material.dart';
import 'package:flutter_portfolio/Helper/Helpers.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class InputText extends StatelessWidget {
  final String placeholder;

  final TextEditingController controller;
  final bool password;
  final Color? fillColor;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? hintColor;
  final Color? textColor;
  final Function(String)? onChanged;
  final TextInputType? keyboardType;
  final String? errorText;
  final String? FocusErrorText;
  final String? Function(String?)? validator;
  const InputText({
    super.key,
    required this.placeholder,
    this.prefixIcon,
    this.suffixIcon,
    this.fillColor = Colors.white,
    this.hintColor = Colors.black26,
    this.textColor = Colors.black87,
    required this.controller,
    this.password = false,
    this.onChanged,
    this.keyboardType,
    this.validator,
    this.errorText,
    this.FocusErrorText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: password,
      onChanged: onChanged,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        filled: true,
        errorText: errorText,
        fillColor: fillColor,
        hintText: placeholder,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Color(Helpers.primaryColor),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.red,
          ),
        ),
        errorStyle: GoogleFonts.roboto(),
        hintStyle: GoogleFonts.roboto(
          color: Colors.black38,
          fontSize: 12.sp,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Color(Helpers.primaryColor),
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.red,
          ),
        ),
        focusColor: Color(Helpers.primaryColor),
        contentPadding: EdgeInsets.symmetric(horizontal: 20),
      ),
      cursorColor: Color(Helpers.primaryColor),
      style: GoogleFonts.roboto(
        color: Colors.black87,
        fontSize: 14,
      ),
    );
  }
}
