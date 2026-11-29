import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_cat_model/product_cat_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/repository/marketplace_repository.dart';

class GetProductCatsRequester extends Requester<List<ProductCatModel>> {
  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<MarketplaceRepository>().getProductCats();
    result.when(
      isSuccess: (data) => successState(data ?? []),
      isError: (error) => failedState(error, () => request(fromRemote: fromRemote)),
    );
  }

  void setLoadingState() => loadingState();
}
