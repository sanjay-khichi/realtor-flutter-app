import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_app_bar.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/app_strings.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/forgot_password/view_model-forgot_password.dart';

class ForgotPasswordVerificationCodePage extends StatefulWidget {
  const ForgotPasswordVerificationCodePage({super.key});

  @override
  State<ForgotPasswordVerificationCodePage> createState() => _ForgotPasswordVerificationCodePageState();
}

class _ForgotPasswordVerificationCodePageState extends State<ForgotPasswordVerificationCodePage> {
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Consumer<ForgotPasswordViewModel>(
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
                        Text(AppStrings.enterVerificationCode, style: textStyle_24_700_333333),
                        18.hs,
                        RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            style: textStyle_16_400_333333.copyWith(fontSize: 14),
                            children: [
                              TextSpan(
                                text: '${AppStrings.pleaseEnterTheVerificationCode} ',
                              ),
                              TextSpan(
                                text: "example@gmail.com",
                                style: textStyle_16_400_333333.copyWith(
                                  color: AppColors.primaryColor,
                                  fontSize: 14,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              TextSpan(
                                text: ' ${AppStrings.ifYouDoNotSeeITInYOurInBox}',
                              ),
                            ],
                          ),
                        ),
                        48.hs,
                        CommonTextFormField(controller: viewModel.verificationCode, isValidate: true),
                        12.hs,
                        CommonElevatedButton(
                          onPressed: viewModel.isLoading
                              ? null
                              : () async {
                                  if (formKey.currentState!.validate()) {
                                    FocusScope.of(context).requestFocus(FocusNode());
                                    context.go(AppRouteName.SET_NEW_PASSWORD);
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
        ),
      )),
    );
  }
}
