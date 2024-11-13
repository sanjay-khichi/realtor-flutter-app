import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_app_bar.dart';
import 'package:realtordirectory/common/widgets/common_drpop_down.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/app_strings.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:realtordirectory/resources/images/app_png_images.dart';
import 'package:realtordirectory/resources/images/app_svg_images.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_choice_chip_builder.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_container.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_listing_appbar.dart';
import 'package:realtordirectory/screens/listing/create_listing/view_model/view_model_listing.dart';

class ListingStep4 extends StatefulWidget {
  const ListingStep4({super.key});

  @override
  State<ListingStep4> createState() => _ListingStep4State();
}

class _ListingStep4State extends State<ListingStep4> {
  final List<String> options = [
    'Sellers',
    'Buyers',
    'Renters',
    'Landlords',
    'Commercial Clients',
    'Investors'
  ];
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
                    Text('Clients Served', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                      "Let your clients know who you specialize in helping! Select all the types of clients you serve to showcase your expertise.",
                        style: textStyle_14_400_333333),
                    ContainerBGColor(
                      child: ChoiceChipBuilderWidget(onSelectionChanged: (p0) {}, options: options),
                    ),
                    12.hs,
                    SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: CommonElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.go(AppRouteName.LISTING_STEP_3);
                              }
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
