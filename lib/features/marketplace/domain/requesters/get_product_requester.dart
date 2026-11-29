import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/repository/marketplace_repository.dart';

class GetProductRequester extends Requester<ProductDetailsModel> {
  final String id;

  GetProductRequester(this.id);

  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<MarketplaceRepository>().getProductById(id);
    result.when(
      isSuccess: (data) {
        if (data == null) return;
        successState(data);
      },
      isError: (error) => failedState(error, () => request(fromRemote: fromRemote)),
    );
  }

  void setLoadingState() => loadingState();

  void emitProduct(ProductDetailsModel product) => successState(product);
}
