import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/common/colors.dart';
import 'package:lingoacademy/src/common/constant.dart';
import 'package:lingoacademy/src/utilities/debouncer.dart';

enum TextFieldType { alphabet, email, text, password, phoneNumber, number }

class CustomTextFormField extends StatelessWidget {
  final _debouncer = Debouncer(milliseconds: 500);

  CustomTextFormField({
    super.key,
    this.controller,
    this.textFieldType = TextFieldType.text,
    this.hintText,
    this.helperText,
    this.onChanged,
    this.maxLength,
    this.labelText,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText = false,
    this.maxLines = 1,
    this.helperMaxLines,
    this.textAlign = TextAlign.left,
    this.inputFormatters,
    this.enabled = true,
    this.textInputAction,
    this.textInputType,
    this.minLength = 1,
    this.minline = 1,
  });

  final TextEditingController? controller;
  final TextFieldType textFieldType;
  final String? hintText;
  final String? labelText;
  final String? helperText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? obscureText;
  final int? maxLines;
  final int? helperMaxLines;
  final int? maxLength;
  final TextAlign? textAlign;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  final int minLength;
  final int minline;

  String? validator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a value';
    }
    switch (textFieldType) {
      case TextFieldType.alphabet:
        final regex = RegExp(r'^[A-Za-z_ .,]+$');
        if (!regex.hasMatch(value)) return 'Invalid data format';
        break;
      case TextFieldType.email:
        final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
        if (!regex.hasMatch(value)) return 'Invalid email address format';
        break;
      case TextFieldType.password:
        if (value.length < 6) return 'Password must be more than 6 characters';
        break;
      case TextFieldType.phoneNumber:
        final regex = RegExp(r'^[0-9]+$');
        if (value.length < 7 || !regex.hasMatch(value)) {
          return 'Invalid phone number format';
        }
        break;
      case TextFieldType.number:
        final regex = RegExp(r'^[0-9]+$');
        if (!regex.hasMatch(value)) return 'Invalid number format';
        break;
      case TextFieldType.text:
        if (value.length < minLength) return 'Data is too short';
        break;
    }

    return null;
  }

  TextInputType keyboardType(TextFieldType textFieldType) {
    switch (textFieldType) {
      case TextFieldType.alphabet:
        return TextInputType.text;
      case TextFieldType.email:
        return TextInputType.emailAddress;
      case TextFieldType.number:
        return TextInputType.number;
      case TextFieldType.password:
        return TextInputType.text;
      case TextFieldType.phoneNumber:
        return TextInputType.phone;
      case TextFieldType.text:
        return TextInputType.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      children: [
        TextFormField(
          controller: controller,
          onChanged: (text) => _debouncer.run(() {
            onChanged?.call(text);
          }),
          textAlign: textAlign ?? TextAlign.left,
          obscureText: obscureText ?? false,
          style: theme.textTheme.labelLarge,
          inputFormatters: inputFormatters ?? [],
          keyboardType: textInputType ?? keyboardType(textFieldType),
          validator: validator,
          textInputAction: textInputAction,
          minLines: minline,
          enabled: enabled,
          decoration: InputDecoration(
            floatingLabelBehavior: FloatingLabelBehavior.always,
            hintText: hintText,
            hintStyle: theme.textTheme.labelLarge
                ?.copyWith(color: theme.primaryColorDark),
            enabled: enabled,
            suffix: suffixIcon,
            helperMaxLines: helperMaxLines,
            helperText: helperText,
            helperStyle:
                theme.textTheme.labelSmall?.copyWith(color: ColorLight.error),
            errorStyle:
                theme.textTheme.labelSmall?.copyWith(color: ColorLight.error),
            fillColor: Theme.of(context).dividerColor,
            filled: true,
            contentPadding: EdgeInsets.only(
                left: SPACE20.w, right: SPACE20.w, bottom: SPACE12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(RADIUS20),
              borderSide: BorderSide(color: ColorLight.filled, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(RADIUS20),
              borderSide: BorderSide(color: theme.primaryColor, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(RADIUS20),
              borderSide: BorderSide(color: ColorLight.error, width: 2),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(RADIUS20),
              borderSide: BorderSide(color: ColorLight.error, width: 2),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(RADIUS20),
              borderSide: BorderSide(color: ColorLight.filled, width: 2),
            ),
          ),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: EdgeInsets.only(left: SPACE20.w, top: SPACE10),
            child: Text(
              labelText ?? "",
              style: theme.textTheme.labelSmall,
            ),
          ),
        ),
      ],
    );
  }
}
