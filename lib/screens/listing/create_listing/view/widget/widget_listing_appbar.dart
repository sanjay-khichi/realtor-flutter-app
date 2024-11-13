import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';


class ListingAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  ListingAppBar(this.title);
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.color_333333, width: 0.3), // Bottom border
        ),
      ),
      child: AppBar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 18.0),
            child: Icon(Icons.arrow_back_ios, size: 18, color: AppColors.color_333333),
          ),
          title: Text(title, style: textStyle_20_700_B2581F, textAlign: TextAlign.left)),
    );
  }
}


