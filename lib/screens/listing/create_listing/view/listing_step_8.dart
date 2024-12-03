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

class ListingStep8 extends StatefulWidget {
  const ListingStep8({super.key});

  @override
  State<ListingStep8> createState() => _ListingStep8State();
}

class _ListingStep8State extends State<ListingStep8> {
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
                    Text('Perks', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "Show off your personal touch! List any unique perks or gifts you offer to clients as a thank you. From home-related services to special experiences, let your client know what sets you apart!",
                        style: textStyle_14_400_333333),
                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.pearkRadioButtonList,
                        indexToShowOption: 0,
                        showWidgetForSelectedIndex: ContainerBGColor(
                          bgColor: Colors.transparent,
                          padding: const EdgeInsets.all(0.0),
                          child: ChoiceChipBuilderWidget(
                              choiceChipBGCOLOR: Colors.transparent,
                              onSelectionChanged: (p0) {},
                              options: CreateListingConstantLabel.pearkOfferCheckBoxList),
                        ),
                        onSelected: (p0) {
                          viewModel.onChangedPerkRadioButtonSelection(p0);
                        }),
                    12.hs,
                    Text('Post-Transaction Client Experience', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        "How do you keep in touch with clients after the deal is done? This helps clients know what to expect once everything is finalized. ",
                        style: textStyle_14_400_333333),
                    12.hs,
                    CommonRadioButtonList(
                        labels: CreateListingConstantLabel.postTransactionClientRadioButton,
                        onSelected: (p0) {
                          viewModel.onChangedPerkRadioButtonSelection(p0);
                        }),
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
