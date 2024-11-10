import 'package:flutter/material.dart';

class ForgotPasswordViewModel extends ChangeNotifier {
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final TextEditingController ontTIMEPIN = TextEditingController();
  final TextEditingController verificationCode = TextEditingController();
  final bool isLoading = false;
  bool isPasswordObsecure = true;
  bool isConfirmPasswordObsecure = true;

  void toggleObSecure() {
    isPasswordObsecure = !isPasswordObsecure;
    notifyListeners();
  }

  void toggleConfirmObSecure() {
    isConfirmPasswordObsecure = !isConfirmPasswordObsecure;
    notifyListeners();
  }
}
