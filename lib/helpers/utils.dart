// debug_print.dart

import 'package:flutter/material.dart';

void logger(dynamic message) {

  debugPrint("DEBUG: $message");
}

void unFocus(BuildContext context){
  FocusScope.of(context).requestFocus(FocusNode());
}
