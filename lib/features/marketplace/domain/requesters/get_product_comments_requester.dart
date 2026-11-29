import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_comment_model/product_comment_model.dart';

/// Comments on one listing.
class GetProductCommentsRequester extends Requester<List<ProductCommentModel>> {
  final String productId;

  GetProductCommentsRequester(this.productId);

  @override
  Future<void> request({bool fromRemote = true}) async {
    final model = HttpRequestModel(
      url: ApiNames.listProductComments,
      requestMethod: RequestMethod.post,
      responseType: ResType.list,
      isFormData: true,
      refresh: true,
      showLoader: false,
      responseKey: (data) => data["data"],
      requestBody: {"ProductId": productId},
      toJsonFunc: (json) => List<ProductCommentModel>.from(
        json.map((x) => ProductCommentModel.fromJson(x)),
      ),
    );
    final result = await GenericHttpImpl<List<ProductCommentModel>>()(model);
    result.when(
      isSuccess: (data) => successState(data ?? []),
      isError: (error) => failedState(error, () => request(fromRemote: fromRemote)),
    );
  }

  void setLoadingState() => loadingState();
}

/// Posting and removing comments on a listing.
class ProductCommentActions {
  ProductCommentActions._();

  static Future<MyResult<bool>> add({
    required String productId,
    required String comment,
  }) {
    final model = HttpRequestModel(
      url: ApiNames.addProductComment,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      isFormData: true,
      showLoader: true,
      requestBody: {"ProductId": productId, "Comment": comment},
    );
    return GenericHttpImpl<bool>().call(model);
  }

  static Future<MyResult<bool>> remove(String commentId) {
    final model = HttpRequestModel(
      url: ApiNames.removeProductComment,
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      isFormData: true,
      showLoader: true,
      requestBody: {"id": commentId},
    );
    return GenericHttpImpl<bool>().call(model);
  }
}
