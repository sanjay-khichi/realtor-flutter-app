import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_app_bar.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_strings.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/helpers/utils.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/forgot_password/view_model-forgot_password.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Consumer<ForgotPasswordViewModel>(
      builder: (context, viewModel, child) => ResponsiveAppLayout(
          mobileView: SafeArea(
            child: GestureDetector(
              onTap: () => unFocus(context),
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
                        child: Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(AppStrings.forgotPassword, style: textStyle_24_700_333333),
                                18.hs,
                                Text(
                                  AppStrings.pleaseEnterTheEmailAddress,
                                  style: textStyle_16_400_333333.copyWith(fontSize: 14),
                                ),
                                18.hs,
                                Text(
                                  AppStrings.weWillSendAOneTimePinForVerification,
                                  style: textStyle_16_400_333333.copyWith(fontSize: 14),
                                ),
                                CommonTextFormField(
                                  controller: viewModel.ontTIMEPIN,
                                  isValidate: true,
                                ),
                                22.hs,
                                CommonElevatedButton(
                                  onPressed: viewModel.isLoading
                                      ? null
                                      : () async {
                                    if (formKey.currentState!.validate()) {
                                      FocusScope.of(context).requestFocus(FocusNode());

                                    }
                                  },
                                  btnText: AppStrings.sendVerification,
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          )),
    );
  }
}
