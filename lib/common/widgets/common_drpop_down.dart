import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';

class CommonDropdownFormField<T> extends StatelessWidget {
  final List<T> items;
  final T? value;
  final String? hintText;
  final String? labelText;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final bool isValidate;
  final String? Function(T?)? validator;
  final ValueChanged<T?>? onChanged;

  CommonDropdownFormField({
    super.key,
    required this.items,
    this.value,
    this.hintText,
    this.labelText,
    this.prefixWidget,
    this.suffixWidget,
    this.validator,
    this.isValidate = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) Text(labelText!, style: textStyle_16_400_333333),
        DropdownButtonFormField<T>(
          value: value,
          items: items
              .map((item) => DropdownMenuItem<T>(
            value: item,
            child: Text(item.toString(), style: textStyle_16_400_333333),
          ))
              .toList(),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: textStyle_16_400_D3D3D3.copyWith(fontStyle: FontStyle.italic),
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
          onChanged: onChanged,
          validator: (value) {
            if (!isValidate) {
              return null;
            } else if (validator != null) {
              return validator!(value);
            } else if (value == null || value.toString().isEmpty) {
              return "Please select ${hintText ?? labelText ?? 'an option'}";
            }
            return null;
          },
        ),
      ],
    );
  }
}
