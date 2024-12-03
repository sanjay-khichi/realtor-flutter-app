import 'package:go_router/go_router.dart';
import 'package:realtordirectory/screens/forgot_password/page_forgot_password.dart';
import 'package:realtordirectory/screens/forgot_password/page_forgot_password_verification_code.dart';
import 'package:realtordirectory/screens/forgot_password/page_set_new_password.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_1.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_2.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_3.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_4.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_5.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_6.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_7.dart';
import 'package:realtordirectory/screens/listing/create_listing/view/listing_step_8.dart';
import 'package:realtordirectory/screens/login/view/auth_checker.dart';
import 'package:realtordirectory/screens/sign_up/view/create_account_step_2.dart';
import 'package:realtordirectory/screens/sign_up/view/page_create_account_form.dart';
import 'package:realtordirectory/screens/sign_up/view/page_verify_account.dart';

class AppRouteName {
  AppRouteName._();

  static const String HOME = '/home';
  static const String LOGIN = '/login';
  static const String SIGNUP = '/signUp';
  static const String FORGOT_PASSWORD = '/forgotPassword';
  static const String FORGOT_PASSWORD_VERIFICATION = '/FORGOT_PASSWORD_VERIFICATION';
  static const String VERIFY_ACCOUNT = '/VERIFY_ACCOUNT';
  static const String CREATE_ACCOUNT = '/CREATE_ACCOUNT';
  static const String CREATE_ACCOUNT_PAGE_2 = '/CREATE_ACCOUNT_PAGE_2';
  static const String SET_NEW_PASSWORD = '/SET_NEW_PASSWORD';
  static const String LISTING_STEP_1 = '/LISTING_STEP_1';
  static const String LISTING_STEP_2 = '/LISTING_STEP_2';
  static const String LISTING_STEP_3 = '/LISTING_STEP_3';
  static const String LISTING_STEP_4 = '/LISTING_STEP_4';
  static const String LISTING_STEP_5 = '/LISTING_STEP_5';
  static const String LISTING_STEP_6 = '/LISTING_STEP_6';
  static const String LISTING_STEP_7 = '/LISTING_STEP_7';
  static const String LISTING_STEP_8 = '/LISTING_STEP_8';
}

class AppRouter {
  final GoRouter router;
  AppRouter()
      : router = GoRouter(initialLocation: '/', routes: [
          GoRoute(
            path: "/",
            builder: (context, state) {
              return AuthChecker();
            },
          ),
          GoRoute(
            path: AppRouteName.VERIFY_ACCOUNT,
            builder: (context, state) {
              return VerifyAccountPage();
            },
          ),
          GoRoute(
            path: AppRouteName.CREATE_ACCOUNT,
            builder: (context, state) {
              return CreateAccountFormPage();
            },
          ),
          GoRoute(
            path: AppRouteName.CREATE_ACCOUNT_PAGE_2,
            builder: (context, state) {
              return CreateAccountFormPage2();
            },
          ),
          GoRoute(
            path: AppRouteName.SET_NEW_PASSWORD,
            builder: (context, state) {
              return SetNewPasswordPage();
            },
          ),
          GoRoute(
            path: AppRouteName.FORGOT_PASSWORD,
            builder: (context, state) {
              return ForgotPasswordPage();
            },
          ),
          GoRoute(
            path: AppRouteName.FORGOT_PASSWORD_VERIFICATION,
            builder: (context, state) {
              return ForgotPasswordVerificationCodePage();
            },
          ),
          GoRoute(
            path: AppRouteName.LISTING_STEP_1,
            builder: (context, state) {
              return ListingStep1();
            },
          ),
          GoRoute(
            path: AppRouteName.LISTING_STEP_2,
            builder: (context, state) {
              return ListingStep2();
            },
          ),
          GoRoute(
            path: AppRouteName.LISTING_STEP_3,
            builder: (context, state) {
              return ListingStep3();
            },
          ),
          GoRoute(
            path: AppRouteName.LISTING_STEP_4,
            builder: (context, state) {
              return ListingStep4();
            },
          ),
          GoRoute(
            path: AppRouteName.LISTING_STEP_5,
            builder: (context, state) {
              return ListingStep5();
            },
          ),
          GoRoute(
            path: AppRouteName.LISTING_STEP_6,
            builder: (context, state) {
              return ListingStep6();
            },
          ),
          GoRoute(
            path: AppRouteName.LISTING_STEP_7,
            builder: (context, state) {
              return ListingStep7();
            },
          ),
          GoRoute(
            path: AppRouteName.LISTING_STEP_8,
            builder: (context, state) {
              return ListingStep8();
            },
          ),
        ]);
}
