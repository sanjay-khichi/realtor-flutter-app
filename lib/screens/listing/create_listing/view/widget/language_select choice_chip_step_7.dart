import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';

class ChoiceChipLanguageSelectWidget extends StatefulWidget {
  @override
  _ChoiceChipLanguageSelectWidgetState createState() =>
      _ChoiceChipLanguageSelectWidgetState();
}

class _ChoiceChipLanguageSelectWidgetState
    extends State<ChoiceChipLanguageSelectWidget> {
  List<String> selectedLanguages = [];

  final List<String> languages = ['English', 'Korean'];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10.0,
      children: languages.map((language) {
        final isSelected = selectedLanguages.contains(language);
        return ChoiceChip(
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(language),
              Icon(Icons.clear,color: Colors.white)
            ],
          ),
          selected: isSelected,
          checkmarkColor: Colors.transparent,
          selectedColor: Color(0xFFCB6F2C),
          onSelected: (selected) {
            setState(() {
              if (selected) {
                selectedLanguages.add(language);
              } else {
                selectedLanguages.remove(language);
              }
            });
          },
        );
      }).toList(),
    );
  }
}

