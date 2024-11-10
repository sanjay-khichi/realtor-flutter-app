import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/images/app_svg_images.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';

class CommonSuccessPage extends StatelessWidget {
  final String label;
  final String btnText;
  final  void Function()? onPressed;

  const CommonSuccessPage({super.key,required this.label,required this.btnText,required this.onPressed});

  @override
  Widget build(BuildContext context) {

    return ResponsiveAppLayout(mobileView: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
             SvgPicture.asset(AppSvgImage.success),
              32.hs,
              Text(label,style: textStyle_24_700_333333,textAlign: TextAlign.center),
              32.hs,
              CommonElevatedButton(onPressed: onPressed, btnText: btnText)
            ],
          ),
        ),
      ),
    ));
  }
}
