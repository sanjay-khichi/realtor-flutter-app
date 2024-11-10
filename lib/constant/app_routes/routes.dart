import 'package:go_router/go_router.dart';
import 'package:realtordirectory/constant/app_routes/app_route_name.dart';
import 'package:realtordirectory/screens/forgot_password/page_forgot_password.dart';
import 'package:realtordirectory/screens/forgot_password/page_forgot_password_verification_code.dart';
import 'package:realtordirectory/screens/forgot_password/page_set_new_password.dart';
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
        ]);
}
