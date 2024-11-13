import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_radio_button_list.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/listing/create_listing/create_listing_constant_label.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_choice_chip_builder.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_container.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_listing_appbar.dart';
import 'package:realtordirectory/screens/listing/create_listing/view_model/view_model_listing.dart';

class ListingStep6 extends StatefulWidget {
  const ListingStep6({super.key});

  @override
  State<ListingStep6> createState() => _ListingStep6State();
}

class _ListingStep6State extends State<ListingStep6> {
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
                    Text('Average Number of Clients Per Month', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Please enter the average number of clients that you work with on a monthly basis to help potential clients understand your workload.",
                        style: textStyle_14_400_333333),
                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.averageNumberOfClientsPerMonthRadioButtonList,
                        onSelected: (p0) {}),
                    12.hs,
                    Text('Sellers Fees', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Please enter your commission rate for representing a seller. This helps clients understand the costs of associated with hiring you as their seller’s agent.",
                        style: textStyle_14_400_333333),
                    4.hs,
                    ContainerBGColor(
                      child: ChoiceChipBuilderWidget(
                          onSelectionChanged: (p0) {},
                          options: CreateListingConstantLabel.sellerFeesListCheckBoxLabel),
                    ),
                    12.hs,
                    Text('Additional Explanation', style: textStyle_14_400_333333),
                    4.hs,
                    CommonMultiLineTextFormField(controller: viewModel.additionalExplanationController),
                    12.hs,
                    Text('Flat Fee MLS Listing', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Do you offer to list houses on the MLS for a flat fee? If yes, please specify your flat fee amount. This helps clients understand the costs associated with using your flat fee MLS listing service.",
                        style: textStyle_14_400_333333),
                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.flatFeesRadioButtonListLabel,
                        onSelected: (p0) {
                          viewModel.onChangedFlatFeesRadioButtonSelectOption(p0);
                        }),
                    if (viewModel.flatFeesRadioButtonSelectOption != null &&
                        viewModel.flatFeesRadioButtonSelectOption!.index == 0)
                      CommonTextFormField(
                        controller: viewModel.flatFeeController,
                        labelText: 'My flat fee is ',
                        errorMsg: 'Enter fees',
                      ),
                    12.hs,
                    Text("Buyers Fees", style: textStyle_16_400_333333),
                    4.hs,
                    Text(
                        "Please enter your commission rate for representing a buyer. This helps clients understand the costs of associated with hiring you as their buyer’s agent.",
                        style: textStyle_14_400_333333),
                    12.hs,
                    ContainerBGColor(
                      bgColor: Colors.transparent,
                      padding: const EdgeInsets.all(0.0),
                      child: ChoiceChipBuilderWidget(
                        choiceChipBGCOLOR: Colors.transparent,
                          isExpanded: true,
                          onSelectionChanged: (p0) {},
                          options: CreateListingConstantLabel.buyersFeesCheckBoxList),
                    ),
                    12.hs,
                    Text('Additional Explanation',style: textStyle_14_400_333333),
                    4.hs,
                    CommonMultiLineTextFormField(controller: viewModel.additionalExplanationTwoController),
                    8.hs,
                    SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: CommonElevatedButton(
                            onPressed: () {
                              // context.go(AppRouteName.LISTING_STEP_5);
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
