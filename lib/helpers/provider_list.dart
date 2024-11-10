import 'package:provider/provider.dart';
import 'package:realtordirectory/screens/forgot_password/view_model-forgot_password.dart';
import 'package:realtordirectory/screens/sign_up/view_model/view_model_signup.dart';

final providers = [
  ChangeNotifierProvider<SignUpViewModel>(
    create: (context) => SignUpViewModel(),
  ),

  ChangeNotifierProvider<ForgotPasswordViewModel>(
    create: (context) => ForgotPasswordViewModel(),
  ),
];
