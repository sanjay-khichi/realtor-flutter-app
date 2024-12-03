import 'package:flutter/material.dart';
import 'package:realtordirectory/common/widgets/common_radio_button_list.dart';

class ListingViewModel extends ChangeNotifier {
  /// Step One
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController tagLineController = TextEditingController();

  /// Step Two
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController messagesController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController twitterController = TextEditingController();
  TextEditingController instaController = TextEditingController();
  TextEditingController facebookController = TextEditingController();

  /// Step Three
  TextEditingController aboutMeController = TextEditingController();
  TextEditingController currentBrokrageController = TextEditingController();
  TextEditingController professonalExperinceController = TextEditingController();
  TextEditingController areaOneController = TextEditingController();
  TextEditingController areaTwoController = TextEditingController();
  TextEditingController areaThreeController = TextEditingController();

  /// Step Six
  TextEditingController additionalExplanationController = TextEditingController();
  TextEditingController flatFeeController = TextEditingController();
  TextEditingController additionalExplanationTwoController = TextEditingController();

  /// Step Seven
  List<String> selectedLanguageList = [];

  /// Step Eight




  bool isSwitchOfStep1On = true;

  void toggleStepOneSwitch() {
    isSwitchOfStep1On = !isSwitchOfStep1On;
    notifyListeners();
  }

  ///
  SelectedOption? agreementRadioButtonSelectOption;
  SelectedOption? flatFeesRadioButtonSelectOption;
  SelectedOption? perkRadioButtonSelection;

  void onChangedAgreementRadioButtonSelectOption(SelectedOption selectOption) {
    agreementRadioButtonSelectOption = selectOption;
    notifyListeners();
  }

  ///onChangedFlatFeesRadioButtonSelectOption
  void onChangedFlatFeesRadioButtonSelectOption(SelectedOption selectOption) {
    flatFeesRadioButtonSelectOption = selectOption;
    notifyListeners();
  }

  void onChangedPerkRadioButtonSelection(SelectedOption selectOption) {
    perkRadioButtonSelection = selectOption;
    notifyListeners();
  }

  /// On select language
  void onSelectLanguage(List<String> languageList) {
    selectedLanguageList = languageList;
    print("____________________> language");
    print(selectedLanguageList);
    notifyListeners();
  }
}
