import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var placesRoutes = [
  AutoRoute(
    page: PlaceDetailsRoute.page,
    path: '/placeDetails',
  ),
  AutoRoute(
    page: AddPlace.page,
  ),
  AutoRoute(
    page: MyPlacesRoute.page,
  ),
  AutoRoute(
    page: FavPlacesRoute.page,
  ),
  AutoRoute(
    page: CatsPlacesRoute.page,
  ),
  AutoRoute(
    page: EditPlaceRoute.page,
  ),
  AutoRoute(
    page: AddOfferRoute.page,
  ),
  AutoRoute(
    page: SuccessAddPlaceRoute.page,
  ),
  AutoRoute(
    page: AllPlacesRoute.page,
  ),
  AutoRoute(
    page: ProductDetailsRoute.page,
  ),
];
