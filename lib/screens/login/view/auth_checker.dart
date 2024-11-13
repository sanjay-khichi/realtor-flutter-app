import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:realtordirectory/screens/dashboard/views/dashboard_view.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_4.dart';
import 'package:realtordirectory/screens/login/view/page_login.dart';
class AuthChecker extends StatelessWidget {
  const AuthChecker({super.key});

  @override
  Widget build(BuildContext context) {
    return ListingStep4();
    return StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(), builder: (context, snapshot) {
      if(snapshot.hasData){

        return DashboardView();
      }else{
        return LoginPage();
      }
    },);
  }
}
