import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:realtordirectory/common/widgets/common_responsive_app_layout.dart';
import 'package:realtordirectory/constant/extentions.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/images/app_svg_images.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';
import 'package:realtordirectory/screens/dashboard/view_model/view_model_dashboard.dart';
import 'package:realtordirectory/screens/dashboard/views/search_text_feild.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  late final DashBoardViewModel dashBoardViewModel;

  @override
  void initState() {
    dashBoardViewModel = DashBoardViewModel();
    fetchFTocken();
    super.initState();
  }

  fetchFTocken()async{
    final token= await FirebaseAuth.instance.currentUser?.getIdToken();
    print("====================start===============");
    print(token);
    print("====================end===============");
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<DashBoardViewModel>(
      create: (context) => dashBoardViewModel,
      child: ResponsiveAppLayout(
        mobileView: SafeArea(
          child: Consumer<DashBoardViewModel>(
            builder: (context, viewModel, child) {
              return Scaffold(
                body: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22.0,vertical: 12),
                      child: SearchTextField(
                        controller: dashBoardViewModel.searchController,
                        onChanged: (p0) {},
                      ),
                    ),
                    Divider(color: AppColors.color_CACACA, thickness: 0.3),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(22.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Text(
                              "Coming Soon",
                              style: textStyle_16_400_D3D3D3.copyWith(fontSize: 33),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                bottomNavigationBar: Container(
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: AppColors.color_CACACA,
                        width: 0.3,
                      ),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildNavItem(
                        icon: SvgPicture.asset(AppSvgImage.discover),
                        label: 'Discover',
                        index: 0,
                        viewModel: viewModel,
                        isFirst: true,
                      ),
                      _buildNavItem(
                        icon: SvgPicture.asset(AppSvgImage.favorite),
                        label: 'Favorites',
                        index: 1,
                        viewModel: viewModel,
                      ),
                      _buildNavItem(
                        icon: SvgPicture.asset(AppSvgImage.message),
                        label: 'Messages',
                        index: 2,
                        viewModel: viewModel,
                      ),
                      _buildNavItem(
                        icon: SvgPicture.asset(AppSvgImage.profile),
                        label: 'Profile',
                        index: 3,
                        viewModel: viewModel,
                        isLast: true, // Flag to add extra padding if needed
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required Widget icon,
    required String label,
    required int index,
    required DashBoardViewModel viewModel,
    bool isLast = false,
    bool isFirst = false,
  }) {
    return GestureDetector(
      onTap: () {
        viewModel.setCurrentIndex(index);
        print("$index");
      },
      child: Padding(
        padding: isLast
            ? const EdgeInsets.only(right: 46.0)
            : isFirst
                ? const EdgeInsets.only(left: 46.0)
                : const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0), // General padding for all items
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            18.hs,
            icon,
            4.hs,
            Text(label,style: textStyle_8_700_333333),
            4.hs
          ],
        ),
      ),
    );
  }
}
