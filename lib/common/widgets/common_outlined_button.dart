import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';

class CommonOutlinedButton extends StatelessWidget {
  final String btnText;
  final Widget? childWidget;
  final void Function()? onPressed;
  const CommonOutlinedButton({super.key, required this.onPressed, required this.btnText, this.childWidget});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        maximumSize: Size(350, 50),
        side: BorderSide(color: AppColors.color_333333, width: 0.3),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.0),
            side: BorderSide(color: AppColors.color_333333, width: 0.3)),
        padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      ),
      child: childWidget ?? Text(btnText, style: outLinedButtonTextStyle_16_700_black),
    );
  }
}
