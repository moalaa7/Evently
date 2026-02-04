import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color? backgroundColor;
  final Color? borderColorSide;
  final bool hasIcon;
  final Widget? prifxIconWidget;
  final Widget? sufixIconWidget;
  final TextStyle? textStyle;
  final double borderRadius;
  final MainAxisAlignment? mainAxisAlignment;
  final Size size;

  CustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor = AppColor.primaryLightColor,
    this.hasIcon = false,
    this.prifxIconWidget,
    this.sufixIconWidget,
    this.textStyle,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.borderColorSide,
    this.borderRadius = 16,
    this.size = const Size(double.infinity, 60),
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: size,
        backgroundColor: backgroundColor,
        elevation: 0,
        padding: EdgeInsets.symmetric(vertical: height * 0.02),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(
            width: 1,
            color: borderColorSide ?? AppColor.transparentColor,
          ),
        ),
      ),
      onPressed: onPressed,
      child: hasIcon
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              child: Row(
                mainAxisAlignment: mainAxisAlignment!,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  prifxIconWidget!,
                  SizedBox(width: width * 0.04),
                  Expanded(child: Text(text, style: textStyle)),
                  sufixIconWidget??SizedBox(),
                ],
              ),
            )
          : Text(text, style: textStyle??AppStyle.bold20white),
    );
  }
}
