import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/requesters/get_place_products_requester.dart';
import 'package:flutter_tdd/features/marketplace/presentation/widgets/product_card.dart';

/// What this place sells, from `GetProductsByPlaceId`.
///
/// This tab used to exist with ten hardcoded items ("سندوتش شاورما — 15 ج.م")
/// and was never wired to anything; it is now the place's real listings, in
/// the same cards the marketplace uses.
class PlaceProductsTab extends StatelessWidget {
  final GetPlaceProductsRequester requester;

  const PlaceProductsTab({super.key, required this.requester});

  static const double _spacing = 14;
  static const double _padding = 16;

  @override
  Widget build(BuildContext context) {
    final width = (MediaQuery.sizeOf(context).width - _padding * 2 - _spacing) / 2;
    final cardHeight = ProductCard.heightFor(width);

    return RequesterConsumer<List<ProductDetailsModel>>(
      requester: requester,
      successBuilder: (context, data, isLoading) {
        if (data.isEmpty) {
          return Padding(
            padding: const EdgeInsets.only(top: 30),
            child: EmptyStateView(
              icon: AppIcons.tag,
              title: Translate.of(context).market_no_products,
            ),
          );
        }
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(_padding, 8, _padding, 16),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: data.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: _spacing,
            crossAxisSpacing: _spacing,
            mainAxisExtent: cardHeight,
          ),
          itemBuilder: (context, index) => ProductCard(
            item: data[index],
            onTap: () => AutoRouter.of(context).push(
              ProductDetailsRoute(id: data[index].product.id),
            ),
          ),
        );
      },
      failureBuilder: (context, error, callback) =>
          EmptyStateView.error(onRetry: callback, message: error.message),
      loadingBuilder: (context) => GridView.builder(
        padding: const EdgeInsets.fromLTRB(_padding, 8, _padding, 16),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 4,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: _spacing,
          crossAxisSpacing: _spacing,
          mainAxisExtent: cardHeight,
        ),
        itemBuilder: (_, __) => BaseShimmerWidget(
          child: SkeletonBox(height: cardHeight, radius: AppRadius.xl),
        ),
      ),
    );
  }
}
