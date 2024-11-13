
import 'package:flutter/material.dart';

class ListingViewModel extends ChangeNotifier{
  /// Step One
  TextEditingController firstNameController= TextEditingController();
  TextEditingController lastNameController= TextEditingController();
  TextEditingController tagLineController = TextEditingController();

  /// Step Two
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController messagesController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController twitterController = TextEditingController();
  TextEditingController instaController = TextEditingController();
  TextEditingController facebookController = TextEditingController();


  bool isSwitchOfStep1On=true;

  void toggleStepOneSwitch(){
    isSwitchOfStep1On =!isSwitchOfStep1On;
    notifyListeners();
  }
  List<String> stateList=['A','B',"C"];
}