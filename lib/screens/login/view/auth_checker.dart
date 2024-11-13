import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:realtordirectory/common/widgets/common_success_page.dart';
import 'package:realtordirectory/screens/dashboard/views/dashboard_view.dart';
import 'package:realtordirectory/screens/forgot_password/page_forgot_password.dart';
import 'package:realtordirectory/screens/forgot_password/page_forgot_password_verification_code.dart';
import 'package:realtordirectory/screens/forgot_password/page_set_new_password.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_1.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_2.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_3.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_4.dart';
import 'package:realtordirectory/screens/login/view/page_login.dart';
import 'package:realtordirectory/screens/sign_up/view/page_signup.dart';
class AuthChecker extends StatelessWidget {
  const AuthChecker({super.key});

  @override
  Widget build(BuildContext context) {
    return ListingStep1();
    return StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(), builder: (context, snapshot) {
      if(snapshot.hasData){

        return DashboardView();
      }else{
        return LoginPage();
      }
    },);
  }
}
