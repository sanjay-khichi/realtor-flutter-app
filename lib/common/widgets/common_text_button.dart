import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';

class CommonTextButton extends StatelessWidget {
  final void Function()? onTap;
  final String label;
  const CommonTextButton({super.key, required this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(label, style: txtButtonTextStyle_16_400_B2581F.copyWith(fontWeight: FontWeight.w700)),
    );
  }
}
