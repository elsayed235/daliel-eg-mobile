import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/marketplace/data/data_sources/marketplace_data_sources.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_cat_model/product_cat_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/get_products_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/product_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/repository/marketplace_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: MarketplaceRepository)
class ImplMarketplaceRepository extends MarketplaceRepository {
  MarketplaceDataSources get _source => getIt<MarketplaceDataSources>();

  @override
  Future<MyResult<List<ProductDetailsModel>>> getProducts(GetProductsParams params) =>
      _source.getProducts(params);

  @override
  Future<MyResult<List<ProductDetailsModel>>> getMyProducts(GetProductsParams params) =>
      _source.getMyProducts(params);

  @override
  Future<MyResult<List<ProductDetailsModel>>> getPlaceProducts(
    int placeId,
    GetProductsParams params,
  ) =>
      _source.getPlaceProducts(placeId, params);

  @override
  Future<MyResult<ProductDetailsModel>> getProductById(String id) => _source.getProductById(id);

  @override
  Future<MyResult<List<ProductCatModel>>> getProductCats() => _source.getProductCats();

  @override
  Future<MyResult<bool>> addProduct(ProductParams params) => _source.addProduct(params);

  @override
  Future<MyResult<bool>> editProduct(ProductParams params, {bool keepExistingMainImage = false}) =>
      _source.editProduct(params, keepExistingMainImage: keepExistingMainImage);

  @override
  Future<MyResult<bool>> removeProduct(String id) => _source.removeProduct(id);

  @override
  Future<MyResult<bool>> removeProductMedia(String mediaId) => _source.removeProductMedia(mediaId);
}
