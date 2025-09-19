// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String hintText;
  final bool isPassword;
  final TextStyle? textStyle;
  final TextInputType keyboardType;
  final Function(String)? onChanged;
  final String? prefixText;
  final bool showButton;
  final VoidCallback? onButtonPressed;
  final String? buttonText;
  Color outlineBorderColorl;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final String? suffixImagePath;

  final List<TextInputFormatter>? inputFormatters;

  final VoidCallback? onSuffixIconPressed;
  final bool isEditable;
  CustomTextField({
    Key? key,
    this.controller,
    required this.hintText,
    this.isPassword = false,
    this.textStyle,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.prefixText,
    this.showButton = false,
    this.onButtonPressed,
    this.buttonText,
    this.validator,
    this.outlineBorderColorl = primaryColor,
    this.suffixIcon,
    this.suffixImagePath, // Optional image path
    this.inputFormatters,
    this.onSuffixIconPressed, // Optional suffix icon press callback
    this.isEditable = true, // Default is editable
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          cursorColor: appTheme,
          controller: widget.controller,
          enabled: widget.isEditable,
          validator: widget.validator,
          obscureText: widget.isPassword && _obscureText,
          keyboardType: widget.keyboardType,
          style: widget.textStyle ?? AppTextStyle.montserratSemiBoldGrey14N,
          onChanged: widget.onChanged,
          inputFormatters: widget.inputFormatters,
          decoration: _buildInputDecoration(),
        ),
        if (widget.showButton && widget.buttonText != null)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: widget.onButtonPressed,
              child: Text(
                widget.buttonText!,
                style:
                    (widget.textStyle ?? AppTextStyle.montserratSemiBoldDark14)
                        .copyWith(color: appTheme),
              ),
            ),
          ),
      ],
    );
  }

  InputDecoration _buildInputDecoration() {
    return InputDecoration(
      hintText: widget.hintText,
      hintStyle: AppTextStyle.montserratSemiBoldGrey12N,
      filled: true,
      fillColor: white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: _outlineBorder(appTheme, 1.0),
      enabledBorder:
          _outlineBorder(widget.outlineBorderColorl.withOpacity(0.5), 1.0),
      focusedBorder: _outlineBorder(widget.outlineBorderColorl, 1.5),
      errorBorder: _outlineBorder(Colors.red, 1.5),
      focusedErrorBorder: _outlineBorder(Colors.red, 1.5),
      errorStyle: const TextStyle(color: Colors.red, fontSize: 12.0),
      prefixText: widget.prefixText,
      prefixStyle: widget.textStyle ?? AppTextStyle.montserratSemiBoldGrey12N,
      suffixIcon: _buildSuffixIcon(), // Dynamic suffix icon logic
    );
  }

  OutlineInputBorder _outlineBorder(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.0),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  Widget _buildPasswordToggleIcon() {
    return IconButton(
      icon: Icon(
        _obscureText ? Icons.visibility_off : Icons.visibility,
        color: Colors.grey,
      ),
      onPressed: () => setState(() => _obscureText = !_obscureText),
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.isPassword) {
      return _buildPasswordToggleIcon();
    }
    if (widget.suffixImagePath != null) {
      return GestureDetector(
        onTap: widget.onSuffixIconPressed,
        child: Material(
          color: Colors.transparent, // Ensures only ripple effect is visible
          child: InkWell(
            onTap: widget.onSuffixIconPressed,
            borderRadius: BorderRadius.circular(10), // Adjust if needed
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                widget.suffixImagePath!,
                height: 20, // Set height
                width: 20, // Set width if needed
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      );
    }
    if (widget.suffixIcon != null) {
      return GestureDetector(
        onTap: widget.onSuffixIconPressed,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onSuffixIconPressed,
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding:
                  const EdgeInsets.only(right: 20, top: 8, bottom: 8, left: 8),
              child: SizedBox(
                height: 20, // Set height
                width: 20, // Set width if needed
                child: Center(child: widget.suffixIcon),
              ),
            ),
          ),
        ),
      );
    }
    return null;
  }
}
