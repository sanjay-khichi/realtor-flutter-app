import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/images/app_png_images.dart';

class CommonAppBar extends StatelessWidget {
  final Widget? leading;
  final Widget? center;
  final Widget? trailing;
  final MainAxisAlignment? mainAxisAlignment;
  const  CommonAppBar({super.key, this.leading, this.center, this.trailing, this.mainAxisAlignment});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
      children: [
        leading ??
            InkWell(
              child: Icon(Icons.arrow_back_ios,size: 18),
              onTap: () {
                Navigator.pop(context);
              },
            ),
        center ?? SizedBox(),
        trailing ?? SizedBox()
      ],
    );
  }
}
