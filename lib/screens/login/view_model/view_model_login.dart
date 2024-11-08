import 'package:flutter/material.dart';
import 'package:realtordirectory/helpers/utils.dart';

class LoginViewModel extends ChangeNotifier {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Login Btn Click

  Future<void> onClickLoginBtn() async {
    try {

    } catch (e) {
      logger(e);
    }
  }
}
