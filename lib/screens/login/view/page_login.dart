import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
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
  late final loginViewModel;
  @override
  void initState() {
    loginViewModel = LoginViewModel();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginViewModel>(
      create: (context) => loginViewModel,
      child: ResponsiveAppLayout(
        mobileView: GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: Padding(
              padding: const EdgeInsets.all(18.0),
              child: SingleChildScrollView(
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
                        controller: loginViewModel.userNameController,
                        hintText: AppStrings.password,
                        isValidate: true,
                        suffixWidget: InkWell(
                            onTap: () {},
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: SvgPicture.asset(AppSvgImage.eye),
                            )),
                        prefixWidget: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 0),
                            child: SvgPicture.asset(AppSvgImage.lock))),
                    4.hs,
                    Align(
                      alignment: Alignment.bottomRight,
                      child: InkWell(
                          onTap: () {},
                          child: Text(
                            AppStrings.forgotPassword,
                            style: textStyle_12_400_333333.copyWith(
                              decoration: TextDecoration.underline,
                            ),
                          )),
                    ),
                    18.hs,
                    CommonElevatedButton(
                      onPressed: () {},
                      btnText: AppStrings.login,
                    ),
                    8.hs,
                    CommonOutlinedButton(
                      onPressed: () {},
                      btnText: AppStrings.signInWithGoogle,
                      childWidget: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(PngImages.google, width: 18, height: 18),
                          6.ws,
                          Text(AppStrings.signInWithGoogle, style: outLinedButtonTextStyle_16_700_black),
                        ],
                      ),
                    ),
                    8.hs,
                    CommonOutlinedButton(
                      onPressed: () {},
                      btnText: AppStrings.signInWithApple,
                      childWidget: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(PngImages.apple, width: 18, height: 18),
                          6.ws,
                          Text(AppStrings.signInWithApple, style: outLinedButtonTextStyle_16_700_black),
                        ],
                      ),
                    ),
                    22.hs,
                    Center(
                      child: InkWell(
                          onTap: () {},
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
        webView: SizedBox(),
      ),
    );
  }
}
