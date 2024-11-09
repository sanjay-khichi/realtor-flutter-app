import 'package:go_router/go_router.dart';
import 'package:realtordirectory/screens/login/view/auth_checker.dart';


class AppRouter{
  final GoRouter router;
  AppRouter() : router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: "/",
        builder: (context, state) {
          return AuthChecker();
        },)
      ]);
}