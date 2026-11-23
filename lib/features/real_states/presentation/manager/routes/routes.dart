import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';


var realStatesRoutes = [
  AutoRoute(
    page: AddRealStateRoute.page,
  ),
  AutoRoute(
    page: RealEstateDetailsRoute.page,
  ),
  AutoRoute(
    page: EditRealStateRoute.page,
  ),
  AutoRoute(
    page: MyRealEStateRouter.page,
  ),
];