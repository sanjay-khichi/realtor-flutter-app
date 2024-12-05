import 'package:flutter/material.dart';
import 'package:realtordirectory/resources/colors/app_colors.dart';
import 'package:realtordirectory/resources/images/app_png_images.dart';
import 'package:realtordirectory/resources/theme/text_style.dart';

class ListingCardView extends StatefulWidget {
  const ListingCardView({super.key});

  @override
  State<ListingCardView> createState() => _ListingCardViewState();
}

class _ListingCardViewState extends State<ListingCardView> {

  final List<String> countries = ["London", "Paris", "New York", "Tokyo", "Berlin", "Sydney", "Mumbai"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:15),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white
            ),
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Image.asset(PngImages.person,width: 100,height: 100,),
                              SizedBox(width: 15,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text("Daryl Freedman", style: outLinedButtonTextStyle_16_700_black.copyWith(fontSize: 24)),
                                  SizedBox(height: 5,),
                                  Text("Realtor since 2011", style: outLinedButtonTextStyle_16_700_black.copyWith(fontSize: 12)),
                                  SizedBox(height: 5,),
                                  Container(
                                    height: 20,
                                    width: 64,
                                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),
                                    border: Border.all(color: AppColors.primaryColor,width: 0.3)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                      Image.asset(PngImages.favicon,width: 14,height: 14,),
                                      SizedBox(width: 5,),
                                      Text("4.9",style: outLinedButtonTextStyle_16_700_black.copyWith(fontSize: 12,color: AppColors.primaryColor),)
                                    ],),
                                  )
                                ],
                              )
                            ],
                          ),
                          SizedBox(height: 12,),
                          Wrap(
                            spacing: 5,
                            runSpacing: 5,
                            children: countries.map((country) {
                              return Container(
                                height: 20,
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(color: AppColors.primaryColor, width: 0.3),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Icon(Icons.flag, size: 14, color: Colors.blue),
                                    SizedBox(width: 5),
                                    Text(
                                      country,
                                      style: outLinedButtonTextStyle_16_700_black.copyWith(fontSize: 12,color: AppColors.primaryColor),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                          SizedBox(height: 15,),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 85,
                      left: 110,
                      child: Image.asset(PngImages.right,width: 22,height: 20,),),
                    Positioned(
                      top: 6,
                      left: 11,
                      child: Container(
                        height: 30,
                        width: 110,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),
                        color: AppColors.color_FFF595,),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 3),
                          child: Center(child: Text("Minnesota",
                          style: outLinedButtonTextStyle_16_700_black.copyWith(),)),
                        ),
                      )),
                    Positioned(
                      top: 6,
                      right: 11,
                      child: Container(
                        height: 30,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),
                        color: AppColors.primaryColor,),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 7.0,vertical: 3),
                          child: Row(
                            children: [
                              Text("Feature Listing",
                              style: outLinedButtonTextStyle_16_700_black.copyWith(fontSize: 16,color: Colors.white),),
                              SizedBox(width: 5,),
                              Image.asset(PngImages.star,width: 22,height: 20,)
                            ],
                          ),
                        ),
                      )),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Lorem ipsum dolor sit amet.",style: outLinedButtonTextStyle_16_700_black.copyWith(fontSize: 14,fontWeight: FontWeight.w600,),),
                  ],
                ),
                SizedBox(height: 15,),
                Container(color: AppColors.primaryColor,height: 0.3,),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text("Buyers",
                              style: outLinedButtonTextStyle_16_700_black,),
                              SizedBox(height: 10),
                              Text("2%",style: outLinedButtonTextStyle_16_700_black),
                              SizedBox(height: 10),
                              Container(
                                height: 20,
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(color: AppColors.primaryColor, width: 0.3),
                                ),
                                child: Text(
                                  "Mentor",
                                  style: outLinedButtonTextStyle_16_700_black.copyWith(
                                    fontSize: 12,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Sellers",style: outLinedButtonTextStyle_16_700_black,),
                              SizedBox(height: 10),
                              Text("4%",style: outLinedButtonTextStyle_16_700_black,),
                              SizedBox(height: 10),
                              Container(
                                height: 20,
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(color: AppColors.primaryColor, width: 0.3),
                                ),
                                child: Text(
                                  "Flat Fee Listings",
                                  style: outLinedButtonTextStyle_16_700_black.copyWith(
                                    fontSize: 12,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: 100,
                      width: 0.3,
                      color: AppColors.primaryColor,
                    ),
                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
