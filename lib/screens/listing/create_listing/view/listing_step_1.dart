import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_drpop_down.dart';
import 'package:realtordirectory/common/widgets/common_elevated_button.dart';
import 'package:realtordirectory/common/widgets/common_outlined_button.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/common/widgets/comomn_text_form_field.dart';
import 'package:realtordirectory/constant/app_routes/routes.dart';
import 'package:realtordirectory/constant/app_strings.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/images/app_svg_images.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/listing/create_listing/create_listing_constant_label.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_container.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/widget/widget_listing_appbar.dart';
import 'package:realtordirectory/screens/listing/create_listing/view_model/view_model_listing.dart';

class ListingStep1 extends StatefulWidget {
  const ListingStep1({super.key});

  @override
  State<ListingStep1> createState() => _ListingStep1State();
}

class _ListingStep1State extends State<ListingStep1> {
  final formKey=GlobalKey<FormState>();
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
                    Text('Realtor Image', style: textStyle_20_700_333333),
                    4.hs,
                    Text(
                        'Please upload a photo of yourself. This photo will be displayed in Search results and will be the first impression potential clients have of you. Make sure the photo is professional and represents you well.',
                        style: textStyle_14_400_333333),
                    12.hs,
                    DottedContainer(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(AppSvgImage.upload),
                          ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                elevation: 2,
                                minimumSize: Size(170, 30),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
                              ),
                              child: Text('Upload Photo',
                                  style: textStyle_14_400_333333.copyWith(fontWeight: FontWeight.w700)))
                        ],
                      ),
                    ),
                    12.hs,
                    Text('Name', style: textStyle_20_700_333333),
                    Text('Please enter your first name and last name.', style: textStyle_14_400_333333),
                    12.hs,
                    CommonTextFormField(
                        controller: viewModel.firstNameController,
                        hintText: 'First Name',
                        isValidate: true,
                        labelText: AppStrings.firstname),
                    12.hs,
                    CommonTextFormField(
                        controller: viewModel.lastNameController,
                        hintText: 'Last Name',
                        isValidate: true,
                        labelText: AppStrings.lastname),
                    12.hs,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          alignment: Alignment.centerLeft,
                          height: 20,
                          width: 35,
                          child: FittedBox(
                            child: Switch(
                              value: viewModel.isSwitchOfStep1On,
                              onChanged: (value) => viewModel.toggleStepOneSwitch(),
                              activeColor: AppColors.primaryColor,
                              inactiveThumbColor: Colors.grey,
                              inactiveTrackColor: Colors.grey[300],
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                        ),
                        8.ws,
                        Text('Use Profile Information', style: textStyle_14_400_333333)
                      ],
                    ),
                    12.hs,
                    Text('State', style: textStyle_20_700_333333),
                    Text('Select a State where this listing will be shown.', style: textStyle_14_400_333333),
                    12.hs,
                    CommonDropdownFormField(items: CreateListingConstantLabel.stateList, hintText: 'Select State'),
                    12.hs,
                    Text('Tagline', style: textStyle_16_700_333333),
                    Text(
                        'Please write your tagline. This is another way to set yourself apart and share a bit of your personality and approach with potential clients. (25 characters)',
                        style: textStyle_14_400_333333),
                    12.hs,
                    CommonTextFormField(
                        controller: viewModel.tagLineController, hintText: 'Your Tagline', isValidate: true),
                    12.hs,
                    SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: CommonElevatedButton(onPressed: () {
                          context.go(AppRouteName.LISTING_STEP_2);
                          // if(formKey.currentState!.validate()){
                          //   context.go(AppRouteName.LISTING_STEP_2);
                          // }
                        }, btnText: 'Next')),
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
