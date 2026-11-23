import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var generalRoutes = [
  AutoRoute(
    page: Terms.page,
  ),
  // Full-screen image viewer fades in over the current page.
  CustomRoute(
    page: ImageZoomRoute.page,
    transitionsBuilder: TransitionsBuilders.fadeIn,
    durationInMilliseconds: 220,
  ),
];