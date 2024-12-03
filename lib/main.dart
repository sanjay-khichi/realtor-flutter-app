import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:realtordirectory/helpers/firebase/firebase_options.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_6.dart';
import 'package:realtordirectory/screens/realtorapp.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
      RealTorApp()
       );
}
