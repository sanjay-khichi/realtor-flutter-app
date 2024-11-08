import 'package:flutter/material.dart';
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
      style: ElevatedButton.styleFrom(
        maximumSize: Size(350, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      ),
      child: childWidget ?? Text(btnText, style: outLinedButtonTextStyle_16_700_black),
    );
  }
}
