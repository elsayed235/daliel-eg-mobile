// ignore_for_file: avoid_dynamic_calls

import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/marketplace/data/data_sources/marketplace_data_sources.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_cat_model/product_cat_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/get_products_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/product_params.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: MarketplaceDataSources)
class ImplMarketplaceDataSources extends MarketplaceDataSources {
  /// The product endpoints return a `PaginationResponse<T>` straight, without
  /// the `Response<T>` envelope the older Logic endpoints use — so the list
  /// lives under `data`, next to `totalCount` / `currentPage`.
  HttpRequestModel _listRequest(String url) {
    return HttpRequestModel(
      url: url,
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      refresh: true,
      showLoader: false,
      toJsonFunc: (json) => List<ProductDetailsModel>.from(
        json.map((x) => ProductDetailsModel.fromJson(x)),
      ),
    );
  }

  @override
  Future<MyResult<List<ProductDetailsModel>>> getProducts(GetProductsParams params) async {
    return await GenericHttpImpl<List<ProductDetailsModel>>()(
      _listRequest(ApiNames.getProducts(params.toQueryParams())),
    );
  }

  @override
  Future<MyResult<List<ProductDetailsModel>>> getMyProducts(GetProductsParams params) async {
    return await GenericHttpImpl<List<ProductDetailsModel>>()(
      _listRequest(ApiNames.getMyProducts(params.toQueryParams())),
    );
  }

  @override
  Future<MyResult<List<ProductDetailsModel>>> getPlaceProducts(
    int placeId,
    GetProductsParams params,
  ) async {
    return await GenericHttpImpl<List<ProductDetailsModel>>()(
      _listRequest(ApiNames.getProductsByPlace(placeId, params.toQueryParams())),
    );
  }

  @override
  Future<MyResult<ProductDetailsModel>> getProductById(String id) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getProduct(id, currentLang()),
      requestMethod: RequestMethod.get,
      responseType: ResType.model,
      // GetProductDetails returns the DTO itself, not an envelope.
      responseKey: (data) => data,
      refresh: true,
      showLoader: false,
      toJsonFunc: (json) => ProductDetailsModel.fromJson(json),
    );
    return await GenericHttpImpl<ProductDetailsModel>()(model);
  }

  @override
  Future<MyResult<List<ProductCatModel>>> getProductCats() async {
    HttpRequestModel model = HttpRequestModel(
      // ListDepartmentWithTree is a POST with no body, and it *is* wrapped.
      url: ApiNames.getProductCats,
      requestMethod: RequestMethod.post,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      showLoader: false,
      toJsonFunc: (json) =>
          List<ProductCatModel>.from(json.map((x) => ProductCatModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<ProductCatModel>>()(model);
  }

  @override
  Future<MyResult<bool>> addProduct(ProductParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.addProduct,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      requestBody: params.toJson(),
      isFormData: true,
      showLoader: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<bool>> editProduct(
    ProductParams params, {
    bool keepExistingMainImage = false,
  }) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.updateProduct,
      requestMethod: RequestMethod.put,
      responseType: ResType.type,
      requestBody: params.toJson(keepExistingMainImage: keepExistingMainImage),
      isFormData: true,
      showLoader: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<bool>> removeProduct(String id) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.removeProduct(id),
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      showLoader: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<bool>> removeProductMedia(String mediaId) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.removeProductMedia,
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      requestBody: {"productMediaId": mediaId},
      isFormData: true,
      showLoader: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }
}
