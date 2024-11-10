import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_app_bar.dart';
import 'package:realtordirectory/common/widgets/common_drpop_down.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/app_strings.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/helpers/utils.dart';
import 'package:realtordirectory/resources/images/app_png_images.dart';
import 'package:realtordirectory/resources/images/app_svg_images.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/forgot_password/view_model-forgot_password.dart';
import 'package:realtordirectory/screens/sign_up/view_model/view_model_signup.dart';

class SetNewPasswordPage extends StatefulWidget {
  const SetNewPasswordPage({super.key});

  @override
  State<SetNewPasswordPage> createState() => _SetNewPasswordPageState();
}

class _SetNewPasswordPageState extends State<SetNewPasswordPage> {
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
                            Text(AppStrings.setNewPassword, style: textStyle_24_700_333333),
                            18.hs,
                            Text(
                              AppStrings.createANewPassword,
                              style: textStyle_16_400_333333.copyWith(fontSize: 14),
                            ),
                            18.hs,
                            Text(
                              AppStrings.minimumOfCharacters,
                              style: textStyle_16_400_333333.copyWith(fontSize: 14),
                            ),
                            22.hs,
                            CommonTextFormField(
                              controller: viewModel.password,
                              hintText: AppStrings.newPassword,
                              obSecureText: viewModel.isPasswordObsecure,
                              isValidate: true,
                              suffixWidget: InkWell(
                                onTap: () => viewModel.toggleObSecure(),
                                child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: viewModel.isPasswordObsecure
                                        ? SvgPicture.asset(AppSvgImage.eye)
                                        : Image.asset(PngImages.eyeCut, width: 12, height: 12)),
                              ),
                            ),
                            12.hs,
                            CommonTextFormField(
                              controller: viewModel.confirmPassword,
                              hintText: AppStrings.confirmNewPassword,
                              obSecureText: viewModel.isPasswordObsecure,
                              isValidate: true,
                              suffixWidget: InkWell(
                                onTap: () => viewModel.toggleConfirmObSecure(),
                                child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: viewModel.isConfirmPasswordObsecure
                                        ? SvgPicture.asset(AppSvgImage.eye)
                                        : Image.asset(PngImages.eyeCut, width: 12, height: 12)),
                              ),
                            ),
                            22.hs,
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
