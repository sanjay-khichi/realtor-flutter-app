import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:realtordirectory/helpers/utils.dart';
import 'package:realtordirectory/screens/dashboard/views/dashboard_view.dart';
import 'package:realtordirectory/screens/dashboard/views/widget/listing_card.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_7.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_8.dart';
import 'package:realtordirectory/screens/login/view/page_login.dart';

import '../../listing/create_listing/view/listing_step_5.dart';
import '../../listing/create_listing/view/listing_step_6.dart';

class AuthChecker extends StatelessWidget {
  const AuthChecker({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        print("-------------------> Snapdhot");
        logger(snapshot);
        if (snapshot.hasData) {
          return DashboardView();
        } else {
          return //ListingStep5();
            //ListingCardView();
          LoginPage();
        }
      },
    );
  }
}
