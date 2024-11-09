import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_routes/app_route_name.dart';
import 'package:realtordirectory/constant/app_strings.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/images/app_png_images.dart';
import 'package:realtordirectory/resources/images/app_svg_images.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/login/view_model/view_model_login.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final LoginViewModel loginViewModel;
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    loginViewModel = LoginViewModel();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginViewModel>(
      create: (context) => loginViewModel,
      child: Consumer<LoginViewModel>(
        builder: (context, viewModel, _) {
          return ResponsiveAppLayout(
            mobileView: GestureDetector(
              onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
              child: Scaffold(
                resizeToAvoidBottomInset: true,
                body: Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: SingleChildScrollView(
                          child: Form(
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                                Image.asset(PngImages.login_logo),
                                CommonTextFormField(
                                    controller: loginViewModel.userNameController,
                                    hintText: AppStrings.userNameEmail,
                                    isValidate: true,
                                    prefixWidget: Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 0),
                                        child: SvgPicture.asset(AppSvgImage.person))),
                                12.hs,
                                CommonTextFormField(
                                  controller: loginViewModel.passwordController,
                                  hintText: AppStrings.password,
                                  obSecureText: viewModel.isPasswordObsecure,
                                  isValidate: true,
                                  suffixWidget: InkWell(
                                    onTap: () => viewModel.toggleObSecure(),
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: viewModel.isPasswordObsecure
                                          ? Image.asset(PngImages.eyeCut, width: 12, height: 12)
                                          : SvgPicture.asset(AppSvgImage.eye),
                                    ),
                                  ),
                                  prefixWidget: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 0),
                                      child: SvgPicture.asset(AppSvgImage.lock)),
                                ),
                                4.hs,
                                Align(
                                  alignment: Alignment.bottomRight,
                                  child: InkWell(
                                      onTap: () {
                                      },
                                      child: Text(
                                        AppStrings.forgotPassword,
                                        style: textStyle_12_400_333333.copyWith(
                                          decoration: TextDecoration.underline,
                                        ),
                                      )),
                                ),
                                18.hs,
                                CommonElevatedButton(
                                  onPressed: viewModel.isLoading
                                      ? null
                                      : () async {

                                          if (formKey.currentState!.validate()) {
                                            FocusScope.of(context).requestFocus(FocusNode());
                                            await viewModel.signInWithEmailPassword();
                                          }
                                        },
                                  btnText: AppStrings.login,
                                ),
                                8.hs,
                                CommonOutlinedButton(
                                  onPressed: viewModel.isLoading
                                      ? null
                                      : () async {
                                          if (await viewModel.signInWithGoogle()) {
                                            // Navigate to home page
                                            // Navigator.pushReplacement(...);
                                          }
                                        },
                                  btnText: AppStrings.signInWithGoogle,
                                  childWidget: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(PngImages.google, width: 18, height: 18),
                                      6.ws,
                                      Text(AppStrings.signInWithGoogle,
                                          style: outLinedButtonTextStyle_16_700_black),
                                    ],
                                  ),
                                ),
                                8.hs,
                                if (Platform.isIOS)
                                  CommonOutlinedButton(
                                    onPressed: viewModel.isLoading
                                        ? null
                                        : () async {
                                            if (await viewModel.signInWithApple()) {
                                              // Navigate to home page
                                              // Navigator.pushReplacement(...);
                                            }
                                          },
                                    btnText: AppStrings.signInWithApple,
                                    childWidget: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(PngImages.apple, width: 18, height: 18),
                                        6.ws,
                                        Text(AppStrings.signInWithApple,
                                            style: outLinedButtonTextStyle_16_700_black),
                                      ],
                                    ),
                                  ),
                                22.hs,
                                Center(
                                  child: InkWell(
                                      onTap: () {
                                        context.goNamed(AppRouteName.SIGNUP);
                                      },
                                      child: Text(
                                        AppStrings.notHaveAccount,
                                        style: txtButtonTextStyle_16_400_B2581F.copyWith(
                                          decoration: TextDecoration.underline,
                                        ),
                                      )),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
              ),
            ),
            webView: SizedBox(),
          );
        },
      ),
    );
  }
}
