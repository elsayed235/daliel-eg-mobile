import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/get_products_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/product_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/repository/marketplace_repository.dart';
import 'package:flutter_tdd/features/marketplace/domain/requesters/get_products_requester.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/more/widgets/more_w_imports.dart';

/// What the row menu offers for one of my listings.
enum MyProductAction { edit, sold, delete }

class MyProductsController {
  late final GetMyProductsRequester requester;

  MyProductsController() {
    requester = GetMyProductsRequester(GetProductsParams());
    requester.setLoadingState();
    requester.request();
  }

  Future<void> reload({bool loading = true}) async {
    if (loading) requester.setLoadingState();
    await requester.request();
  }

  Future<void> onRowAction(
    BuildContext context,
    ProductDetailsModel item,
    MyProductAction action,
  ) async {
    switch (action) {
      case MyProductAction.edit:
        final edited = await AutoRouter.of(context).push(EditProductRoute(item: item));
        if (edited == true) reload(loading: false);
      case MyProductAction.sold:
        await _markSold(context, item);
      case MyProductAction.delete:
        _confirmDelete(context, item);
    }
  }

  /// Marks a listing sold. It stays in the seller's list but stops being
  /// offered, which is what sellers actually want — deleting loses the history.
  Future<void> _markSold(BuildContext context, ProductDetailsModel item) async {
    final params = ProductParams(
      id: item.product.id,
      name: item.product.name,
      description: item.product.description ?? "",
      price: item.product.price,
      isSold: true,
    );
    final result = await getIt<MarketplaceRepository>()
        .editProduct(params, keepExistingMainImage: true);
    if (!context.mounted) return;
    result.when(
      isSuccess: (_) {
        AppSnackBar.showSimpleToast(
          msg: Translate.of(context).market_sold,
          type: ToastType.success,
        );
        reload(loading: false);
      },
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }

  void _confirmDelete(BuildContext context, ProductDetailsModel item) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => ConfirmDialog(
        icon: AppIcons.trash,
        danger: true,
        confirmText: Translate.of(context).market_delete_confirm,
        confirmLabel: Translate.of(context).market_delete,
        cancelLabel: Translate.of(context).cancel,
        onPressed: () {
          Navigator.of(dialogContext).pop();
          _delete(context, item);
        },
      ),
    );
  }

  Future<void> _delete(BuildContext context, ProductDetailsModel item) async {
    final result = await getIt<MarketplaceRepository>().removeProduct(item.product.id);
    if (!context.mounted) return;
    result.when(
      isSuccess: (_) {
        AppSnackBar.showSimpleToast(
          msg: Translate.of(context).deletedSuccessfully,
          type: ToastType.success,
        );
        reload(loading: false);
      },
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }
}
