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
    ...marketplaceRoutes,
    // The notifications screen had a route declared but never registered
    // here, so every push of NotificationsRoute silently did nothing.
    ...notifyRoute,
    ...jobRoutes,
    ...adsRoutes,
  ];
}

