import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/get_products_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/repository/marketplace_repository.dart';

/// The products a place has listed (`GetProductsByPlaceId`).
///
/// Feeds the "products" tab on a place: the tab the app used to fake with ten
/// hardcoded items.
class GetPlaceProductsRequester extends Requester<List<ProductDetailsModel>> {
  final int placeId;

  GetPlaceProductsRequester(this.placeId);

  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<MarketplaceRepository>()
        .getPlaceProducts(placeId, GetProductsParams(placeId: placeId));
    result.when(
      isSuccess: (data) => successState(data ?? []),
      isError: (error) => failedState(error, () => request(fromRemote: fromRemote)),
    );
  }

  void setLoadingState() => loadingState();
}
