import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';

class CommonElevatedButton extends StatelessWidget {
  final String btnText;
  final void Function()? onPressed;
  const CommonElevatedButton({super.key, required this.onPressed, required this.btnText});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        maximumSize: Size(350, 50),
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      ),
      child: Text(btnText, style: elevButtonTextStyle_16_700_white),
    );
  }
}
