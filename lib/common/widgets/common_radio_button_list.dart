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
  final int? indexToShowOption;
  final Widget? showWidgetForSelectedIndex;

  const CommonRadioButtonList({
    required this.labels,
    required this.onSelected,
    this.indexToShowOption,
    this.showWidgetForSelectedIndex,
    Key? key,
  }) : super(key: key);

  @override
  _CommonRadioButtonListState createState() => _CommonRadioButtonListState();
}

class _CommonRadioButtonListState extends State<CommonRadioButtonList> {
  String? selectedValue;
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.labels.asMap().entries.map((entry) {
        int index = entry.key;
        String label = entry.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Theme(
              data: Theme.of(context).copyWith(
                visualDensity: VisualDensity.compact,
              ),
              child: RadioListTile<String>(
                contentPadding: EdgeInsets.zero,
                title: Text(label, style: textStyle_16_400_333333),
                value: label,
                groupValue: selectedValue,
                activeColor: AppColors.primaryColor,
                onChanged: (value) {
                  setState(() {
                    selectedValue = value;
                    selectedIndex = index;
                  });
                  widget.onSelected(SelectedOption(index: index, label: value!));
                },
              ),
            ),
            // Conditionally show the widget
            if (widget.indexToShowOption != null &&
                widget.showWidgetForSelectedIndex != null &&
                index == widget.indexToShowOption &&
                selectedIndex == widget.indexToShowOption)
              Padding(
                padding: const EdgeInsets.only(left: 40.0),
                child: widget.showWidgetForSelectedIndex!,
              ),
          ],
        );
      }).toList(),
    );
  }
}
