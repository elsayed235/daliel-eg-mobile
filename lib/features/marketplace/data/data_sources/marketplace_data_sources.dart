import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_cat_model/product_cat_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/get_products_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/product_params.dart';

abstract class MarketplaceDataSources {
  Future<MyResult<List<ProductDetailsModel>>> getProducts(GetProductsParams params);

  Future<MyResult<List<ProductDetailsModel>>> getMyProducts(GetProductsParams params);

  Future<MyResult<List<ProductDetailsModel>>> getPlaceProducts(
    int placeId,
    GetProductsParams params,
  );

  Future<MyResult<ProductDetailsModel>> getProductById(String id);

  Future<MyResult<List<ProductCatModel>>> getProductCats();

  Future<MyResult<bool>> addProduct(ProductParams params);

  Future<MyResult<bool>> editProduct(ProductParams params, {bool keepExistingMainImage = false});

  Future<MyResult<bool>> removeProduct(String id);

  Future<MyResult<bool>> removeProductMedia(String mediaId);
}
