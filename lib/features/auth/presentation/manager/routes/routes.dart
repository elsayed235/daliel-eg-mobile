import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var authRoutes = [
  AutoRoute(
    page: SplashRoute.page,
    initial: true,
  ),
  AutoRoute(
    page: LoginRoute.page,
  ),
  AutoRoute(
    page: ActiveAccount.page,
  ),
  AutoRoute(
    page: ResetPassword.page,
  ),
  AutoRoute(
    page: ForgetPassword.page,
  ),
  AutoRoute(
    page: ChangePassRoute.page,
  ),
];
