import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var profileRoutes = [
  AutoRoute(
    page: ProfileRoute.page,
  ),
  AutoRoute(
    page: EditProfileRoute.page,
  ),
  AutoRoute(
    page: SettingsRoute.page,
  ),
  AutoRoute(
    page: ContactUsRoute.page,
  ),
  AutoRoute(
    page: FAQRoute.page,
  ),
  AutoRoute(
    page: SubscriptionsRouter.page,
  ),
];