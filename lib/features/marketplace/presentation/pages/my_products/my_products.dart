import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/default_app_bar.dart';
import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/features/marketplace/presentation/widgets/add_product_fab.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/my_products/my_products_controller.dart';
import 'package:flutter_tdd/features/marketplace/presentation/widgets/product_card.dart' show ProductImageFallback;
import 'package:flutter_tdd/features/marketplace/presentation/widgets/product_price.dart';

/// The seller's own listings as rows rather than the two-column grid: here the
/// useful information is status and actions, not a big photo.
@RoutePage(name: 'MyProductsRoute')
class MyProducts extends StatefulWidget {
  const MyProducts({super.key});

  @override
  State<MyProducts> createState() => _MyProductsState();
}

class _MyProductsState extends State<MyProducts> {
  late final MyProductsController controller;

  @override
  void initState() {
    controller = MyProductsController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: DefaultAppBar(title: t.market_my_products),
      floatingActionButton: AddProductFab(
        onTap: () async {
          final added = await AutoRouter.of(context).push(const AddProductRoute());
          if (added == true) controller.reload();
        },
      ),
      body: RefreshIndicator(
        color: colors.primary,
        onRefresh: () => controller.reload(loading: false),
        child: RequesterConsumer<List<ProductDetailsModel>>(
          requester: controller.requester,
          successBuilder: (context, data, isLoading) {
            if (data.isEmpty) {
              return EmptyStateView(
                icon: AppIcons.tag,
                title: t.market_no_my_products,
                message: t.market_no_my_products_desc,
              );
            }
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              itemCount: data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) => _MyProductRow(
                item: data[index],
                controller: controller,
              ),
            );
          },
          failureBuilder: (context, error, callback) =>
              EmptyStateView.error(onRetry: callback, message: error.message),
          loadingBuilder: (context) => BaseShimmerWidget(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, __) => const SkeletonBox(height: 104, radius: AppRadius.lg),
            ),
          ),
        ),
      ),
    );
  }
}

class _MyProductRow extends StatelessWidget {
  final ProductDetailsModel item;
  final MyProductsController controller;

  const _MyProductRow({required this.item, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final product = item.product;
    return PressableScale(
      onTap: () async {
        final changed = await AutoRouter.of(context).push(
          ProductDetailsRoute(id: product.id),
        );
        if (changed == true) controller.reload(loading: false);
      },
      semanticLabel: product.name,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: colors.borderColor),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: CachedImage(
                url: item.cover,
                width: 84,
                height: 84,
                fit: BoxFit.cover,
                haveRadius: false,
                zoomImage: false,
                bgColor: colors.primarySoft,
                placeHolder: const ProductImageFallback(padding: 8, size: 84),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.s14_w600(color: colors.ink),
                  ),
                  const SizedBox(height: 4),
                  ProductPriceText(product: product),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _StatusPill(item: item),
                      const SizedBox(width: 8),
                      AppIcon(AppIcons.eye, size: 13, color: colors.textColor),
                      const SizedBox(width: 3),
                      Text(
                        '${product.countView}',
                        style: AppTextStyle.s11_w400(color: colors.textColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Edit / delete live in a menu so the row stays readable.
            PopupMenuButton<MyProductAction>(
              icon: AppIcon(AppIcons.list, size: 18, color: colors.textColor),
              color: colors.surface,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
              onSelected: (action) => controller.onRowAction(context, item, action),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: MyProductAction.edit,
                  child: Text(t.market_edit, style: AppTextStyle.s14_w500(color: colors.ink)),
                ),
                if (!product.isSold)
                  PopupMenuItem(
                    value: MyProductAction.sold,
                    child: Text(
                      t.market_mark_sold,
                      style: AppTextStyle.s14_w500(color: colors.ink),
                    ),
                  ),
                PopupMenuItem(
                  value: MyProductAction.delete,
                  child: Text(t.market_delete, style: AppTextStyle.s14_w500(color: colors.error)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final ProductDetailsModel item;

  const _StatusPill({required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final product = item.product;
    // Sold is the most important state to see at a glance, so it wins.
    final (label, color) = product.isSold
        ? (t.market_sold, colors.textColor)
        : product.isAuction
            ? (t.market_auction, colors.primaryDeep)
            : product.isActive
                ? (t.market_for_sale, colors.success)
                : (t.market_wanted, colors.textColor);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        style: AppTextStyle.s10_w500(color: color).copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}
