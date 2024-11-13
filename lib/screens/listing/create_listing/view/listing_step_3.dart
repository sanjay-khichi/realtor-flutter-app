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

class ListingStep3 extends StatefulWidget {
  const ListingStep3({super.key});

  @override
  State<ListingStep3> createState() => _ListingStep3State();
}

class _ListingStep3State extends State<ListingStep3> {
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
                    Text('About Me', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Share your story and let potential clients get to know you better! This is your opportunity to highlight your background, experience and makes you unique as a realtor.",
                        style: textStyle_14_400_333333),
                    CommonMultiLineTextFormField(
                      controller: viewModel.aboutMeController,
                      isValidate: true,
                    ),
                    12.hs,
                    Text('Current Brokerage', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        'Who is your current brokerage? By building your personal listing, you can easily update your brokerage in the future without losing any reviews or potential clients. We help you secure your professional presence!',
                        style: textStyle_14_400_333333),
                    12.hs,
                    CommonTextFormField(
                      controller: viewModel.currentBrokrageController,
                      isValidate: true,
                    ),
                    12.hs,
                    Text('Professional Experience', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                      "Please enter the year that you became a realtor. This helps clients understand your experience.",
                        style: textStyle_14_400_333333),
                    12.hs,
                    CommonTextFormField(
                      labelText: 'Realtor Since',
                      hintText: '2024',
                      errorMsg: "year",
                      controller: viewModel.professonalExperinceController,
                      isValidate: true,
                    ),
                    12.hs,
                    Text('Areas Served', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                      "Highlight your expertise! Let clients know the Top 3 neighborhoods, towns, or areas you know best. This helps you attract clients looking for an expert in their desired location.",
                        style: textStyle_14_400_333333),
                    12.hs,
                    CommonTextFormField(
                      labelText: 'Area 1',
                      hintText: 'Enter City/Town/Neighborhood',
                      controller: viewModel.areaOneController,
                      isValidate: true,
                      isItalic: true,
                    ),


                    12.hs,
                    CommonTextFormField(
                      labelText: 'Area 2',
                      hintText: 'Enter City/Town/Neighborhood',
                      controller: viewModel.areaTwoController,
                      isValidate: true,
                      isItalic: true,
                    ),
                    12.hs,
                    CommonTextFormField(
                      labelText: 'Area 3',
                      hintText: 'Enter City/Town/Neighborhood',
                      controller: viewModel.areaThreeController,
                      isValidate: true,
                      isItalic: true,
                    ),
                    12.hs,

                    SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: CommonElevatedButton(
                            onPressed: () {
                              context.go(AppRouteName.LISTING_STEP_4);
                              // if (formKey.currentState!.validate()) {
                              //   context.go(AppRouteName.LISTING_STEP_4);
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
