import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_app_bar.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_routes/app_route_name.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/app_strings.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/images/app_png_images.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/sign_up/view/page_verify_account.dart';
import 'package:realtordirectory/screens/sign_up/view_model/view_model_signup.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  late final SignUpViewModel signUpViewModel;
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    signUpViewModel = SignUpViewModel();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SignUpViewModel>(
      create: (context) => signUpViewModel,
      child: Consumer<SignUpViewModel>(
        builder: (context, viewModel, child) => ResponsiveAppLayout(
            mobileView: SafeArea(
          child: GestureDetector(
            onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
            child: Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(18.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonAppBar(),
                      SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                      Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(AppStrings.createLogin, style: textStyle_24_700_333333),
                            18.hs,
                            CommonTextFormField(
                                controller: signUpViewModel.emailController,
                                hintText: 'Enter Email Address',
                                isValidate: true,
                                labelText: AppStrings.enterEmailAddress),
                            12.hs,
                            CommonElevatedButton(
                              onPressed: viewModel.isLoading
                                  ? null
                                  : () async {
                                      if (formKey.currentState!.validate()) {
                                        FocusScope.of(context).requestFocus(FocusNode());
                                        context.push(AppRouteName.VERIFY_ACCOUNT);
                                      }
                                    },
                              btnText: AppStrings.next,
                            ),
                            32.hs,
                            CommonOutlinedButton(
                              onPressed: viewModel.isLoading
                                  ? null
                                  : () async {
                                      // if (await viewModel.signInWithGoogle()) {
                                      //   // Navigate to home page
                                      //   // Navigator.pushReplacement(...);
                                      // }
                                    },
                              btnText: 'Sign up with Google',
                              childWidget: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(PngImages.google, width: 18, height: 18),
                                  6.ws,
                                  Text('Sign up with Google', style: outLinedButtonTextStyle_16_700_black),
                                ],
                              ),
                            ),
                            8.hs,
                            if (Platform.isIOS)
                              CommonOutlinedButton(
                                onPressed: viewModel.isLoading
                                    ? null
                                    : () async {
                                        // if (await viewModel.signInWithApple()) {
                                        //   // Navigate to home page
                                        //   // Navigator.pushReplacement(...);
                                        // }
                                      },
                                btnText: 'Sign up with Apple',
                                childWidget: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(PngImages.apple, width: 18, height: 18),
                                    6.ws,
                                    Text('Sign up with Apple', style: outLinedButtonTextStyle_16_700_black),
                                  ],
                                ),
                              ),
                            22.hs,
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: Padding(
                padding: EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(AppStrings.alreadyHaveAnAccount,
                            style: textStyle_24_700_333333.copyWith(fontSize: 16)),
                        InkWell(
                          onTap: () {},
                          child: Text('Sign in here',
                              style: txtButtonTextStyle_16_400_B2581F.copyWith(fontWeight: FontWeight.w700)),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        )),
      ),
    );
  }
}
