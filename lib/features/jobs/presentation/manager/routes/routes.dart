

import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

List<AutoRoute> jobRoutes = [

  AutoRoute(
    page: JobPageRoute.page,
  ),
  AutoRoute(
    page: UserJobsPageRoute.page,
  ),
  AutoRoute(
    page: AddAndEditJobPageRoute.page,
  ),

];