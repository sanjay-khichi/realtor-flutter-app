import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:io' show Platform;
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/screens/realtorapp.dart';

final context = appRouter.router.routerDelegate.navigatorKey.currentContext;
showLoader() {
  Widget progressIndicator;

  if (kIsWeb) {
    progressIndicator = CircularProgressIndicator();
  } else {
    progressIndicator = Platform.isAndroid
        ? CircularProgressIndicator(
            color: AppColors.primaryColor,
          )
        : CupertinoActivityIndicator(
            radius: 14,
            color: AppColors.primaryColor,
          );
  }

  return showDialog(
    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.2),
    context: context!,
    builder: (_) => Center(child: progressIndicator),
  );
}

closeLoader() {
  CustomNavigation.pop();
}

class NavigationService {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}

class CustomNavigation {
  static pop({bool closeOverlay = false, dynamic data}) async {
    return Navigator.pop(context!);
  }
}
