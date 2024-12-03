import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_drpop_down.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_radio_button_list.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/listing/create_listing/create_listing_constant_label.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/language_select%20choice_chip_step_7.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_choice_chip_builder.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_container.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_listing_appbar.dart';
import 'package:realtordirectory/screens/listing/create_listing/view_model/view_model_listing.dart';

class ListingStep7 extends StatefulWidget {
  const ListingStep7({super.key});

  @override
  State<ListingStep7> createState() => _ListingStep7State();
}

class _ListingStep7State extends State<ListingStep7> {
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
                    Text('Mentoring Buyers to Qualification', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Are you passionate about helping future homeowners get qualified? Let us know how interested you are in mentoring clients who need a little extra help with things like credit repair, financial planning, or other steps to get ready for a real estate transaction. Your selection will show potential clients how dedicated you are to guiding them on their journey to home-ownership.",
                        style: textStyle_14_400_333333),
                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.mentoringBuyersRadioList, onSelected: (p0) {}),
                    12.hs,
                    Text('Residential Rental Agent', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Please enter your fee or commission rate for representing a renter or landlord. This helps clients understand the costs associated with hiring you as thei r rental agent.",
                        style: textStyle_14_400_333333),
                    12.hs,
                    CommonDropdownFormField(
                      items: ['realtor fees', 'realtor'],
                      labelText: 'Who pays your realtor fee?',
                      hintText: 'select one',
                    ),
                    12.hs,
                    CommonDropdownFormField(
                      items: ['realtor fees', 'realtor'],
                      labelText: 'What is your fee?',
                      hintText: 'select one',
                    ),
                    24.hs,
                    Text('Commercial Leases', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Please indicate your fees for commercial leases. This helps clients understand the costs associated with hiring you for commercial lease transactions.",
                        style: textStyle_14_400_333333),
                    24.hs,
                    CommonDropdownFormField(
                      items: ['realtor fees', 'realtor'],
                      labelText: 'Yes, I provide services for commercial leases. My fee is',
                      hintText: 'select one',
                    ),
                    12.hs,
                    Text('Languages', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        'Please select the languages you speak. This helps clients find a realtor who can communicate effectively with them in their preferred language.',
                        style: textStyle_14_400_333333),
                    8.hs,
                    ChoiceChipLanguageSelectWidget(),
                    8.hs,
                    ContainerBGColor(
                      bgColor: Colors.transparent,
                      padding: const EdgeInsets.all(0.0),
                      child: ChoiceChipBuilderWidget(
                          choiceChipBGCOLOR: Colors.transparent,
                          onSelectionChanged: (p0) {
                            viewModel.onSelectLanguage(p0);
                          },
                          options: CreateListingConstantLabel.languageList),
                    ),
                    SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: CommonElevatedButton(
                            onPressed: () {
                              // context.go(AppRouteName.LISTING_STEP_5);
                              // if (formKey.currentState!.validate()) {
                                context.go(AppRouteName.LISTING_STEP_8);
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
