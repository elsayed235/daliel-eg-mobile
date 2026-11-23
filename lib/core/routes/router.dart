part of 'router_imports.dart';

@AutoRouterConfig()
class AppRouter extends $AppRouter {

  @override
  final List<AutoRoute> routes = [
    ...authRoutes,
    ...generalRoutes,
    ...baseRoute,
    ...placesRoutes,
    ...profileRoutes,
    ...realStatesRoutes,
    ...jobRoutes,
    ...adsRoutes,
  ];
}

