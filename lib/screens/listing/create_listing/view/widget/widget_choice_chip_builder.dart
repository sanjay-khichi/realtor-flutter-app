import 'package:flutter/material.dart';
import 'package:realtordirectory/common/widgets/common_success_page.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';

class ChoiceChipBuilderWidget extends StatefulWidget {
  final Function(List<String>) onSelectionChanged;
  final List<String> options;

  ChoiceChipBuilderWidget({required this.onSelectionChanged, required this.options});

  @override
  _ChoiceChipBuilderWidgetState createState() => _ChoiceChipBuilderWidgetState();
}

class _ChoiceChipBuilderWidgetState extends State<ChoiceChipBuilderWidget> {
  final List<String> selectedOptions = [];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: widget.options.map((option) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0), // Adjusted padding
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 24.0,
                height: 24.0,
                child: Checkbox(
                  value: selectedOptions.contains(option),
                  onChanged: (bool? isSelected) {
                    setState(() {
                      if (isSelected == true) {
                        selectedOptions.add(option);
                      } else {
                        selectedOptions.remove(option);
                      }
                    });

                    // Call the callback function with the updated list of selected options
                    widget.onSelectionChanged(selectedOptions);
                  },
                  activeColor: AppColors.primaryColor, // Assuming AppColors.primaryColor exists
                  checkColor: Colors.white,
                ),
              ),
              4.ws,
              Text(option,style: textStyle_14_400_333333),
            ],
          ),
        );
      }).toList(),
    );
  }
}
