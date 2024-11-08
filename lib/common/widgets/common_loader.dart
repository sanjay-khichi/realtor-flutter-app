import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';

class CommonLoader extends StatelessWidget {
  const CommonLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: CircularProgressIndicator(
      color: AppColors.primaryColor,
    ));
  }
}
