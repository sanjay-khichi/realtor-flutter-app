import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_app_bar.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/common_text_button.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_routes/app_route_name.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/app_strings.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/images/app_png_images.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/sign_up/view_model/view_model_signup.dart';

class VerifyAccountPage extends StatefulWidget {
  const VerifyAccountPage({super.key});

  @override
  State<VerifyAccountPage> createState() => _VerifyAccountPageState();
}

class _VerifyAccountPageState extends State<VerifyAccountPage> {
  late final SignUpViewModel signUpViewModel;
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    signUpViewModel = Provider.of<SignUpViewModel>(context, listen: false);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SignUpViewModel>(
      builder: (context, viewModel, child) => ResponsiveAppLayout(
          mobileView: SafeArea(
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonAppBar(),
                SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(AppStrings.verifyAccount, style: textStyle_24_700_333333),
                        18.hs,
                        RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '${AppStrings.pleaseEnterTheVerificationCode} ',
                                style: textStyle_16_400_333333,
                              ),
                              TextSpan(
                                text: signUpViewModel.emailController.text,
                                style: textStyle_16_400_333333.copyWith(
                                  color: Colors.blue, // Adjust color as needed
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              TextSpan(
                                text: ' ${AppStrings.ifYouDoNotSeeITInYOurInBox}',
                                style: textStyle_16_400_333333,
                              ),
                            ],
                          ),
                        ),
                        18.hs,
                        InkWell(
                            onTap: () {},
                            child: Text(
                              AppStrings.didNotReceiveTheCode,
                              style: txtButtonTextStyle_16_400_B2581F.copyWith(
                                  decoration: TextDecoration.underline,
                                  color: AppColors.textFieldBorderColor_333333),
                            )),
                        18.hs,
                        CommonTextFormField(controller: signUpViewModel.otpController, isValidate: true),
                        12.hs,
                        CommonElevatedButton(
                          onPressed: viewModel.isLoading
                              ? null
                              : () async {
                                  if (formKey.currentState!.validate()) {
                                    FocusScope.of(context).requestFocus(FocusNode());
                                    context.go(AppRouteName.CREATE_ACCOUNT);
                                  }
                                },
                          btnText: AppStrings.submit,
                        ),
                      ],
                    ),
                  ),
                )
              ],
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
      )),
    );
  }
}
