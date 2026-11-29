import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/get_products_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/repository/marketplace_repository.dart';

/// Marketplace listing. [params] is mutable so a filter change re-requests
/// without rebuilding the requester (and losing the data already on screen).
class GetProductsRequester extends Requester<List<ProductDetailsModel>> {
  GetProductsParams params;

  GetProductsRequester(this.params);

  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<MarketplaceRepository>().getProducts(params);
    result.when(
      isSuccess: (data) => successState(data ?? []),
      isError: (error) => failedState(error, () => request(fromRemote: fromRemote)),
    );
  }

  Future<void> requestWith(GetProductsParams next, {bool loading = true}) async {
    params = next;
    if (loading) loadingState();
    await request();
  }

  void setLoadingState() => loadingState();

  void emitList(List<ProductDetailsModel> list) => successState(list);
}

/// The signed-in seller's own listings (`GetProductsByUserId`).
class GetMyProductsRequester extends Requester<List<ProductDetailsModel>> {
  GetProductsParams params;

  GetMyProductsRequester(this.params);

  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<MarketplaceRepository>().getMyProducts(params);
    result.when(
      isSuccess: (data) => successState(data ?? []),
      isError: (error) => failedState(error, () => request(fromRemote: fromRemote)),
    );
  }

  void setLoadingState() => loadingState();
}
