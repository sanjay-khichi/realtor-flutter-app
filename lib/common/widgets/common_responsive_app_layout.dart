import 'package:flutter/material.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';

class ResponsiveAppLayout extends StatelessWidget {
  final Widget mobileView;
  final Widget? webView;

  ResponsiveAppLayout({super.key, this.webView, required this.mobileView});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isWeb = kIsWeb;
        bool isMobile = !isWeb && Platform.isAndroid || Platform.isIOS;
        bool isLargeScreen = constraints.maxWidth > 800;

        if (isWeb || isLargeScreen) {
          return webView ?? mobileView;
        } else if (isMobile) {
          return mobileView;
        } else {
          return mobileView;
        }
      },
    );
  }
}
