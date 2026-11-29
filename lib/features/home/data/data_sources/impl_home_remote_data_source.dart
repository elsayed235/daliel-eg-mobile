// ignore_for_file: avoid_dynamic_calls

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/add_to_fav_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_cats_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_latest_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_near_by_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_special_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/search_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/sub_cats_params.dart';
import 'package:flutter_tdd/features/profile/data/models/ad-model/ad_model.dart';
import 'package:injectable/injectable.dart';

import 'home_remote_data_source.dart';

@Injectable(as: HomeRemoteDataSource)
class ImplHomeRemoteDataSource extends HomeRemoteDataSource {
  @override
  Future<MyResult<UserModel>> getUser(bool param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.updateUser,
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      refresh: param,
      toJsonFunc: (json) => UserModel.fromJson(json),
    );
    return await GenericHttpImpl<UserModel>()(model);
  }

  @override
  Future<MyResult<List<CatModel>>> getCats(GetCatsParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.categories(params.toQuery()),
      responseKey: (data) => data["data"]["categories"],
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      refresh: params.refresh,
      toJsonFunc: (json) =>
          List<CatModel>.from(json.map((x) => CatModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<CatModel>>()(model);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getLatestPlaces(
      GetLatestPlacesParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.latestPlaces(params.toQueryParams()),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      refresh: params.refresh,
      toJsonFunc: (json) =>
          List<PlaceModel>.from(json.map((x) => PlaceModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<PlaceModel>>()(model);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getSpecialPlaces(
      GetSpecialPlacesParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getSpecialPlaces + params.toQueryParams(),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      refresh: params.refresh,
      toJsonFunc: (json) =>
          List<PlaceModel>.from(json.map((x) => PlaceModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<PlaceModel>>()(model);
  }

  @override
  Future<MyResult<List<OfferModel>>> getOffers(bool param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getOffers,
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      refresh: param,
      toJsonFunc: (json) =>
          List<OfferModel>.from(json.map((x) => OfferModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<OfferModel>>()(model);
  }

  @override
  Future<MyResult<bool>> favourite(AddToFavParams params) {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.addToFavourite,
      responseType: ResType.type,
      requestMethod: RequestMethod.post,
      // No loader: the heart updates instantly (optimistic) and reverts on error.
      showLoader: false,
      isFormData: true,
      requestBody: params.toJson(),
    );
    return GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<List<CatModel>>> getSubCats(SubCatsParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getSubCats(params.id, params.lang),
      responseKey: (data) => data["data"],
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      refresh: true,
      toJsonFunc: (json) =>
          List<CatModel>.from(json.map((x) => CatModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<CatModel>>()(model);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getNearbyPlaces(
      GetNearByPlacesParams params) async {
    String locationParams = params.toQueryParams();
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getNearByPlaces(locationParams),
      responseKey: (data) => data["data"]["places"],
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      refresh: params.refresh,
      toJsonFunc: (json) {
        return List<PlaceModel>.from(json.map((x) => PlaceModel.fromJson(x)));
      },
    );
    return await GenericHttpImpl<List<PlaceModel>>()(model);
  }

  @override
  Future<MyResult<List<PlaceModel>>> search(SearchParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.searchInPlaces,
      responseKey: (data) => data["data"],
      requestMethod: RequestMethod.post,
      requestBody: params.toJson(),
      isFormData: true,
      showLoader: params.showLoader,
      responseType: ResType.list,
      toJsonFunc: (json) =>
          List<PlaceModel>.from(json.map((x) => PlaceModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<PlaceModel>>()(model);
  }

  @override
  Future<MyResult<List<AdModel>>> getAds(bool fromRemote) async {
    final lang = getIt<GlobalContext>()
        .context()
        .read<DeviceCubit>()
        .state
        .model
        .locale
        .languageCode;
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.listAds(lang),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      showLoader: true,
      refresh: fromRemote,
      toJsonFunc: (json) =>
          List<AdModel>.from(json.map((x) => AdModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<AdModel>>()(model);
  }
}
