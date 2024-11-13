import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_listing_appbar.dart';
import 'package:realtordirectory/screens/listing/create_listing/view_model/view_model_listing.dart';

class ListingStep2 extends StatefulWidget {
  const ListingStep2({super.key});

  @override
  State<ListingStep2> createState() => _ListingStep2State();
}

class _ListingStep2State extends State<ListingStep2> {
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Consumer<ListingViewModel>(
      builder: (context, viewModel, child) => ResponsiveAppLayout(
          mobileView: SafeArea(
        child: Scaffold(
          appBar: ListingAppBar('Create Listing'),
          body: Padding(
            padding: const EdgeInsets.all(18),
            child: SingleChildScrollView(
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Contact Information', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Please provide your contact information so potential clients can reach you through their preferred method. Only enter choices where you are responsive. You will receive messages through the app too. ",
                        style: textStyle_14_400_333333),
                    12.hs,
                    Text('Best Contact Number for calls', style: textStyle_16_400_333333),
                    CommonTextFormField(
                      controller: viewModel.firstNameController,
                      prefixWidget: Icon(Icons.phone),
                      isValidate: true,
                    ),
                    12.hs,
                    Text('Number for Text Messages', style: textStyle_16_400_333333),
                    CommonTextFormField(
                      controller: viewModel.lastNameController,
                      prefixWidget: Icon(Icons.message),
                      isValidate: true,
                    ),
                    12.hs,
                    CommonTextFormField(
                      labelText: 'Email Address',
                      controller: viewModel.lastNameController,
                      isValidate: true,
                    ),
                    12.hs,
                    CommonTextFormField(
                      labelText: 'Website',
                      controller: viewModel.lastNameController,
                      isValidate: true,
                    ),
                    12.hs,
                    CommonTextFormField(
                      labelText: 'Twitter / X',
                      controller: viewModel.lastNameController,
                      isValidate: true,
                    ),
                    12.hs,
                    CommonTextFormField(
                      labelText: 'Instagram',
                      controller: viewModel.lastNameController,
                      isValidate: true,
                    ),
                    12.hs,
                    CommonTextFormField(
                      labelText: 'Facebook',
                      controller: viewModel.lastNameController,
                      isValidate: true,
                    ),
                    12.hs,
                    SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: CommonElevatedButton(
                            onPressed: () {
                              context.go(AppRouteName.LISTING_STEP_3);
                              // if (formKey.currentState!.validate()) {
                              //   context.go(AppRouteName.LISTING_STEP_3);
                              // }
                            },
                            btnText: 'Next')),
                    SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: CommonOutlinedButton(onPressed: () {}, btnText: 'Save Draft'))
                  ],
                ),
              ),
            ),
          ),
        ),
      )),
    );
  }
}
