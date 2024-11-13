import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';

class SelectedOption {
  final int index;
  final String label;

  SelectedOption({required this.index, required this.label});
}

class CommonRadioButtonList extends StatefulWidget {
  final List<String> labels;
  final Function(SelectedOption) onSelected;

  const CommonRadioButtonList({
    required this.labels,
    required this.onSelected,
    Key? key,
  }) : super(key: key);

  @override
  _CommonRadioButtonListState createState() => _CommonRadioButtonListState();
}

class _CommonRadioButtonListState extends State<CommonRadioButtonList> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.labels.asMap().entries.map((entry) {
        int index = entry.key;
        String label = entry.value;

        return Theme(
          data: Theme.of(context).copyWith(
            visualDensity: VisualDensity.compact,
          ),
          child: RadioListTile<String>(
            contentPadding: EdgeInsets.zero, // Remove left padding
            title: Text(label, style: textStyle_16_400_333333),
            value: label,
            groupValue: selectedValue,
            activeColor: AppColors.primaryColor,
            onChanged: (value) {
              setState(() {
                selectedValue = value;
              });
              widget.onSelected(SelectedOption(index: index, label: value!));
            },
          ),
        );
      }).toList(),
    );
  }
}
