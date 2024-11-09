import 'package:flutter/material.dart';
import 'package:realtordirectory/common/widgets/common_app_bar.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveAppLayout(
        mobileView: Scaffold(
      body: Column(
        children: [
          CommonAppBar(),
          Column(
            children: [

            ],
          )
        ],
      ),
    ));
  }
}
