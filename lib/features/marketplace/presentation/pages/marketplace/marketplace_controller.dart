import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/features/general/domain/moderation/moderation_service.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/features/home/domain/models/debouncer.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/get_products_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/requesters/get_product_cats_requester.dart';
import 'package:flutter_tdd/features/marketplace/domain/requesters/get_products_requester.dart';

class MarketplaceController {
  late final GetProductsRequester productsRequester;
  late final GetProductCatsRequester catsRequester;

  final TextEditingController searchController = TextEditingController();

  /// Selected department id (a Guid string); null = all.
  final ObsValue<String?> selectedCatObs = ObsValue.withInit(null);

  /// Price range, null until the user touches the slider.
  final ObsValue<RangeValues?> priceObs = ObsValue.withInit(null);

  final Debouncer _debouncer = Debouncer(milliseconds: 400);

  /// Ids this user favourited, loaded once and kept in step locally so the
  /// heart does not need a round trip to render.
  final Set<String> _favouriteIds = <String>{};

  MarketplaceController() {
    productsRequester = GetProductsRequester(_params());
    catsRequester = GetProductCatsRequester();
    productsRequester.setLoadingState();
    productsRequester.request();
    catsRequester.request();
    _loadFavourites();
  }

  GetProductsParams _params() => GetProductsParams(
        departmentId: selectedCatObs.getValue(),
        name: searchController.text.trim(),
        priceFrom: priceObs.getValue()?.start,
        priceTo: priceObs.getValue()?.end,
      );

  Future<void> reload({bool loading = true}) =>
      productsRequester.requestWith(_params(), loading: loading);

  void onCatSelected(String? id) {
    if (selectedCatObs.getValue() == id) return;
    selectedCatObs.setValue(id);
    selectedCatObs.refresh();
    reload();
  }

  /// Product titles are short, so one character is already a useful query;
  /// the debounce is what keeps it from firing per keystroke.
  void onSearchChanged(String value) => _debouncer.run(() => reload(loading: false));

  void onSubmitSearch() => reload();

  void clearSearch() {
    if (searchController.text.isEmpty) return;
    searchController.clear();
    reload();
  }

  void applyFilters({required RangeValues? price}) {
    priceObs.setValue(price);
    priceObs.refresh();
    reload();
  }

  void resetFilters() {
    searchController.clear();
    selectedCatObs.setValue(null);
    selectedCatObs.refresh();
    applyFilters(price: null);
  }

  int get activeFilterCount => priceObs.getValue() != null ? 1 : 0;

  Future<void> _loadFavourites() async {
    final result = await FavouriteService.listIds(ReportTargets.product);
    result.when(
      isSuccess: (ids) {
        _favouriteIds
          ..clear()
          ..addAll(ids ?? const []);
        _applyFavourites();
      },
      // Guests and offline users just see empty hearts.
      isError: (_) {},
    );
  }

  void _applyFavourites() {
    final items = productsRequester.data;
    if (items == null) return;
    for (final item in items) {
      item.product.isFav = _favouriteIds.contains(item.product.id);
    }
    productsRequester.emitList(List.of(items));
  }

  /// Optimistic: the heart flips at once and only reverts if the call fails.
  Future<void> onFavourite(BuildContext context, ProductDetailsModel item) async {
    final isAuth = context.read<DeviceCubit>().state.model.auth == true;
    if (!isAuth) {
      Utilities.showAuthDialog(context);
      return;
    }
    final product = item.product;
    final wasFav = product.isFav;
    product.isFav = !wasFav;
    _favouriteIds.toggle(product.id, product.isFav);
    _applyFavourites();

    final result = await FavouriteService.toggle(
      targetType: ReportTargets.product,
      targetId: product.id,
    );
    result.when(
      isSuccess: (_) {},
      isError: (_) {
        product.isFav = wasFav;
        _favouriteIds.toggle(product.id, wasFav);
        _applyFavourites();
      },
    );
  }

  void dispose() {
    searchController.dispose();
  }
}

extension _ToggleSet on Set<String> {
  /// Adds or removes [value] to match [shouldContain].
  void toggle(String value, bool shouldContain) {
    if (shouldContain) {
      add(value);
    } else {
      remove(value);
    }
  }
}
