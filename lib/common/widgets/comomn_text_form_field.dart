import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';

class CommonTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? labelText;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final bool? isValidate;
  final bool? obSecureText;
  final bool? isItalic;
  final String? errorMsg;
  final String? Function(String?)? validator;
  CommonTextFormField(
      {super.key,
      required this.controller,
      this.hintText,
      this.labelText,
      this.prefixWidget,
      this.suffixWidget,
      this.validator,
      this.errorMsg,
      this.isItalic = false,
      this.obSecureText = false,
      this.isValidate = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) Text(labelText!, style: textStyle_16_400_333333),
        TextFormField(
          controller: controller,
          obscureText: obSecureText!,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: isItalic!
                ? textStyle_16_400_D3D3D3.copyWith(fontStyle: FontStyle.italic)
                : textStyle_16_400_D3D3D3,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.0),
              borderSide: BorderSide(color: AppColors.textFieldBorderColor_333333, width: 0.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.0),
              borderSide: BorderSide(color: AppColors.textFieldBorderColor_333333, width: 0.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.0),
              borderSide: BorderSide(color: AppColors.primaryColor, width: 0.5),
            ),
            prefixIcon: prefixWidget,
            suffixIcon: suffixWidget,
          ),
          validator: (value) {
            if (!isValidate!) {
              return null;
            } else {
              if (validator == null) {
                if (value != null && value.isEmpty) {
                  return "Please enter ${errorMsg ?? hintText ?? labelText ?? 'This Field can not be empty'}";
                } else {
                  return null;
                }
              } else {
                validator!(value);
              }
            }
            return null;
          },
        ),
      ],
    );
  }
}

class CommonMultiLineTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? labelText;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final bool? isValidate;
  final bool? obSecureText;
  final String? Function(String?)? validator;
  CommonMultiLineTextFormField(
      {super.key,
      required this.controller,
      this.hintText,
      this.labelText,
      this.prefixWidget,
      this.suffixWidget,
      this.validator,
      this.obSecureText = false,
      this.isValidate = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) Text(labelText!, style: textStyle_16_400_333333),
        TextFormField(
          controller: controller,
          obscureText: obSecureText!,
          keyboardType: TextInputType.multiline,
          maxLines: null,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 50),
            hintText: hintText,
            hintStyle: textStyle_16_400_D3D3D3,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.0),
              borderSide: BorderSide(color: AppColors.textFieldBorderColor_333333, width: 0.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.0),
              borderSide: BorderSide(color: AppColors.textFieldBorderColor_333333, width: 0.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.0),
              borderSide: BorderSide(color: AppColors.primaryColor, width: 0.5),
            ),
            prefixIcon: prefixWidget,
            suffixIcon: suffixWidget,
          ),
          validator: (value) {
            if (!isValidate!) {
              return null;
            } else {
              if (validator == null) {
                if (value != null && value.isEmpty) {
                  return "Please enter ${hintText ?? labelText ?? 'This Field can not be empty'}";
                } else {
                  return null;
                }
              } else {
                validator!(value);
              }
            }
            return null;
          },
        ),
      ],
    );
  }
}
