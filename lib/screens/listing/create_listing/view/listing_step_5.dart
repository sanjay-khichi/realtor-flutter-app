import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_radio_button_list.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/listing/create_listing/create_listing_constant_label.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_choice_chip_builder.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_container.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_listing_appbar.dart';
import 'package:realtordirectory/screens/listing/create_listing/view_model/view_model_listing.dart';

class ListingStep5 extends StatefulWidget {
  const ListingStep5({super.key});

  @override
  State<ListingStep5> createState() => _ListingStep54State();
}

class _ListingStep54State extends State<ListingStep5> {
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
                    Text('Availability', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Please select your availability to help clients understand when you are most accessible. This helps clients find a realtor whose schedule aligns with their needs.",
                        style: textStyle_14_400_333333),
                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.availabilityRadioButtonLAbleList, onSelected: (p0) {}),
                    12.hs,
                    Text('Additional Services', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Highlight the additional services you offer to provide extra value to your clients. These services can help you stand out and attract more clients by showcasing your full range of expertise.",
                        style: textStyle_14_400_333333),
                    ContainerBGColor(
                      child: ChoiceChipBuilderWidget(
                          onSelectionChanged: (p0) {}, options: CreateListingConstantLabel.additionalServiceCheckBoxLabelList),
                    ),
                    12.hs,
                    Text('Agreements', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Please provide details about your preferences and flexibility regarding various types of agreements.",
                        style: textStyle_14_400_333333),
                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.agreementRadioButtonLAbleList,
                        onSelected: (p0) {
                          viewModel.onChangedAgreementRadioButtonSelectOption(p0);
                        }),
                    if (viewModel.agreementRadioButtonSelectOption != null &&
                        viewModel.agreementRadioButtonSelectOption!.index == 2)
                      ContainerBGColor(
                        child: ChoiceChipBuilderWidget(
                            onSelectionChanged: (p0) {}, options: CreateListingConstantLabel.agreementChoiceChipLAbleList),
                      ),
                    12.hs,

                    Text(
                      "What types of agreement do you use?",
                        style: textStyle_16_400_333333),

                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.agreementTypeRadioButtonLAbleList,
                        onSelected: (p0) {
                          viewModel.onChangedAgreementRadioButtonSelectOption(p0);
                        }),

                    12.hs,

                    Text(
                        "What is the typical length of your agreements?",
                        style: textStyle_16_400_333333),

                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.agreementLengthRadioButtonLAbleList,
                        onSelected: (p0) {

                        }),
                    12.hs,

                    Text(
                        "Do you allow clients to walk away from the agreement if they are unsatisfied?",
                        style: textStyle_16_400_333333),

                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.walkAwayRadioButtonLAbleList,
                        onSelected: (p0) {

                        }),

                    8.hs,
                    SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: CommonElevatedButton(
                            onPressed: () {
                              context.go(AppRouteName.LISTING_STEP_6);
                              // if (formKey.currentState!.validate()) {
                              //   context.go(AppRouteName.LISTING_STEP_3);
                              // }
                            },
                            btnText: 'Next')),
                    12.hs,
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
