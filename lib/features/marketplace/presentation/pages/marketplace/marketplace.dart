import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/default_app_bar.dart';
import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/marketplace/marketplace_controller.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/marketplace/widgets/market_filter_sheet.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/marketplace/widgets/market_search_bar.dart';
import 'package:flutter_tdd/features/marketplace/presentation/widgets/add_product_fab.dart';
import 'package:flutter_tdd/features/marketplace/presentation/widgets/product_card.dart';
import 'package:flutter_tdd/features/marketplace/presentation/widgets/product_cat_chips.dart';

/// The marketplace: search, department chips, then a two-column grid of
/// listings. Laid out like the home screen — search on top, chips under it,
/// cards below — so moving between the two feels like one app.
@RoutePage(name: 'MarketplaceRoute')
class Marketplace extends StatefulWidget {
  const Marketplace({super.key});

  @override
  State<Marketplace> createState() => _MarketplaceState();
}

class _MarketplaceState extends State<Marketplace> {
  late final MarketplaceController controller;

  @override
  void initState() {
    controller = MarketplaceController();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _openProduct(ProductDetailsModel item) async {
    final changed = await AutoRouter.of(context).push(
      ProductDetailsRoute(id: item.product.id),
    );
    // The details page can delete or edit the listing, so re-read the list.
    if (changed == true) controller.reload(loading: false);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: DefaultAppBar(
        title: t.marketplace,
        actions: [
          IconButton(
            tooltip: t.market_my_products,
            onPressed: () => AutoRouter.of(context).push(const MyProductsRoute()),
            icon: AppIcon(AppIcons.list, size: 20, color: colors.ink),
          ),
        ],
      ),
      floatingActionButton: AddProductFab(
        onTap: () async {
          final added = await AutoRouter.of(context).push(const AddProductRoute());
          if (added == true) controller.reload();
        },
      ),
      body: RefreshIndicator(
        color: colors.primary,
        onRefresh: () => controller.reload(loading: false),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          slivers: [
            SliverToBoxAdapter(
              child: MarketSearchBar(
                controller: controller,
                onFilters: () => showMarketFilterSheet(context, controller),
              ),
            ),
            SliverToBoxAdapter(
              child: ObsValueConsumer<String?>(
                observable: controller.selectedCatObs,
                builder: (context, selected) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ProductCatChips(
                    requester: controller.catsRequester,
                    selectedId: selected,
                    onSelect: controller.onCatSelected,
                  ),
                ),
              ),
            ),
            RequesterConsumer<List<ProductDetailsModel>>(
              requester: controller.productsRequester,
              animate: false,
              successBuilder: (context, data, isLoading) {
                if (data.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyStateView(
                      icon: AppIcons.searchOff,
                      title: t.market_no_products,
                      message: t.market_no_products_desc,
                      actionLabel: t.market_reset,
                      onAction: controller.resetFilters,
                    ),
                  );
                }
                return ProductsGrid(
                  items: data,
                  onTap: _openProduct,
                  onFavourite: (item) => controller.onFavourite(context, item),
                );
              },
              failureBuilder: (context, error, callback) => SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView.error(onRetry: callback, message: error.message),
              ),
              loadingBuilder: (context) => const _GridSkeleton(),
            ),
            // Room under the last row for the floating button.
            const SliverToBoxAdapter(child: SizedBox(height: 92)),
          ],
        ),
      ),
    );
  }
}

/// Two columns, 14 gutter, 16 side padding, each cell exactly as tall as the
/// card needs (square photo + fixed text block), so nothing is cropped at any
/// screen width.
class ProductsGrid extends StatelessWidget {
  final List<ProductDetailsModel> items;
  final void Function(ProductDetailsModel) onTap;

  /// Null hides the hearts.
  final void Function(ProductDetailsModel)? onFavourite;

  const ProductsGrid({
    super.key,
    required this.items,
    required this.onTap,
    this.onFavourite,
  });

  static const double spacing = 14;
  static const double padding = 16;

  static double cardWidth(BuildContext context) =>
      (MediaQuery.sizeOf(context).width - padding * 2 - spacing) / 2;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(padding, 0, padding, 8),
      // Masonry: each card is as tall as it needs to be. With a fixed cell
      // height, listings with a short title or no location left an empty
      // band at the bottom of the card.
      sliver: SliverMasonryGrid.count(
        crossAxisCount: 2,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childCount: items.length,
        itemBuilder: (context, index) => ProductCard(
          item: items[index],
          onTap: () => onTap(items[index]),
          onFavourite:
              onFavourite == null ? null : () => onFavourite!(items[index]),
        ),
      ),
    );
  }
}

class _GridSkeleton extends StatelessWidget {
  const _GridSkeleton();

  @override
  Widget build(BuildContext context) {
    final height = ProductCard.heightFor(ProductsGrid.cardWidth(context));
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(ProductsGrid.padding, 0, ProductsGrid.padding, 8),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: ProductsGrid.spacing,
          crossAxisSpacing: ProductsGrid.spacing,
          mainAxisExtent: height,
        ),
        delegate: SliverChildBuilderDelegate(
          childCount: 6,
          (context, index) => BaseShimmerWidget(
            child: SkeletonBox(height: height, radius: AppRadius.xl),
          ),
        ),
      ),
    );
  }
}
