import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var marketplaceRoutes = [
  AutoRoute(page: MarketplaceRoute.page),
  AutoRoute(page: ProductDetailsRoute.page),
  AutoRoute(page: AddProductRoute.page),
  AutoRoute(page: EditProductRoute.page),
  AutoRoute(page: MyProductsRoute.page),
];
