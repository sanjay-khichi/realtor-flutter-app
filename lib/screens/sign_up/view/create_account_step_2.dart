import 'package:flutter/material.dart';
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
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/sign_up/view_model/view_model_signup.dart';

class CreateAccountFormPage2 extends StatefulWidget {
  const CreateAccountFormPage2({super.key});

  @override
  State<CreateAccountFormPage2> createState() => _CreateAccountFormPage2State();
}

class _CreateAccountFormPage2State extends State<CreateAccountFormPage2> {
  late final SignUpViewModel signUpViewModel;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    signUpViewModel = Provider.of<SignUpViewModel>(context, listen: false);
    super.initState();
  }

  final ValueNotifier<String?> selectedValue = ValueNotifier<String?>(null);
  @override
  Widget build(BuildContext context) {
    return Consumer<SignUpViewModel>(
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
                                Text(AppStrings.createLogin, style: textStyle_24_700_333333),
                                18.hs,
                                CommonDropdownFormField(
                                    hintText: 'Select one...',
                                    value: selectedValue.value,
                                    onChanged: (value) {
                                      selectedValue.value = value; // Update the selected value
                                    },
                                    items: ['A', 'B', 'C'],
                                    labelText: AppStrings.selectState,
                                    isValidate: true),
                                12.hs,
                                CommonTextFormField(
                                    controller: signUpViewModel.realStateLicenceController,
                                    labelText: AppStrings.realEstateLicenceNumber,
                                    isValidate: true),
                                12.hs,
                                CommonTextFormField(
                                    controller: signUpViewModel.addressController,
                                    labelText: AppStrings.address,
                                    isValidate: true),
                                32.hs,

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
