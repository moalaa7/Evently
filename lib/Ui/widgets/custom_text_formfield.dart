import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:flutter/material.dart';

typedef OnValidator = String? Function(String? value)?;
typedef OnChanged = void Function(String? value)?;

class CustomTextFormField extends StatelessWidget {
  final Color colorBorderSide;
  final Color? cursorColor;
 final  String? hintText;
 final  TextStyle? hintStyle;
  final String? labelText;
  final TextStyle? labelStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
   final TextEditingController controller;

  final TextInputType? keyboardType;
  final bool obscureText;
  final String? obscuringCharacter;
  final int? maxLines;
  final OnValidator? validator;
  final OnChanged? onChanged;

  CustomTextFormField({
    super.key,
    this.colorBorderSide = AppColor.grayColor,
    this.cursorColor,
    this.hintText,
    this.hintStyle,
    this.labelText,
    this.labelStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
    required this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.obscuringCharacter,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: Theme.of(context).textTheme.displayMedium,
      onTapUpOutside: (event) => FocusScope.of(context).unfocus(),
      maxLines: maxLines ?? 1,
      decoration: InputDecoration(
        enabledBorder: builtDecorationBorder(colorBorderSide: colorBorderSide),
        focusedBorder: builtDecorationBorder(colorBorderSide: colorBorderSide),
        errorBorder: builtDecorationBorder(colorBorderSide: AppColor.redColor),
        focusedErrorBorder: builtDecorationBorder(
          colorBorderSide: AppColor.redColor,
        ),
        hintText: hintText,
        hintStyle: hintStyle ?? AppStyle.bold16gray,
        labelText: labelText,
        labelStyle: labelStyle ?? AppStyle.bold16gray,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        errorStyle: AppStyle.bold16gray.copyWith(color: AppColor.redColor),
      ),
      cursorColor: cursorColor,
      controller: controller,

      keyboardType: keyboardType,
      obscureText: obscureText,
      obscuringCharacter: obscuringCharacter ?? '.',
      validator: validator,
      onChanged: onChanged,
    );
  }

  OutlineInputBorder builtDecorationBorder({required Color colorBorderSide}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colorBorderSide, width: 1),
    );
  }
}
