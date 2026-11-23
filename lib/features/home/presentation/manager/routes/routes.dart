import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var baseRoute = [
  // Splash → home: quick cross-fade (a slide would feel odd here).
  CustomRoute(
    page: Home.page,
    path: '/',
    transitionsBuilder: TransitionsBuilders.fadeIn,
    durationInMilliseconds: 280,
  ),
  AutoRoute(
    page: SubCatsRoute.page,
  ),
  AutoRoute(
    page: FilterRoute.page,
  ),
  AutoRoute(
    page: AllCatsRoute.page,
  ),
  AutoRoute(
    page: RealStatesRoute.page,
  ),
];
