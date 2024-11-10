import 'package:flutter/cupertino.dart';

class SignUpViewModel extends ChangeNotifier{
  bool isLoading=false;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController firstNAMEController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController mobileNUmberController = TextEditingController();
  final TextEditingController iAmController = TextEditingController();
  final TextEditingController realStateLicenceController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
}