// ignore_for_file: avoid_dynamic_calls

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/home/data/models/img_model/img_model.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';
import 'package:flutter_tdd/features/places/data/models/comment_item_model.dart';
import 'package:flutter_tdd/features/places/domain/entities/add_comment_params.dart';
import 'package:flutter_tdd/features/home/data/models/comment_model/comment_model.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/places/data/data_sources/places_data_sources.dart';
import 'package:flutter_tdd/features/places/domain/entities/add_images_params.dart';
import 'package:flutter_tdd/features/places/domain/entities/add_place_offer.dart';
import 'package:flutter_tdd/features/places/domain/entities/add_place_params.dart';
import 'package:flutter_tdd/features/places/domain/entities/add_rate_params.dart';
import 'package:flutter_tdd/features/places/domain/entities/edit_place_params.dart';
import 'package:flutter_tdd/features/places/domain/entities/get_cat_places_params.dart';
import 'package:flutter_tdd/features/places/domain/entities/get_fav_places.dart';
import 'package:flutter_tdd/features/places/domain/entities/get_place_by_id.dart';
import 'package:flutter_tdd/features/places/domain/entities/list_comments_params.dart';
import 'package:flutter_tdd/features/places/domain/entities/set_subscribe_category_params.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: PlacesDataSources)
class ImplPlacesDataSources extends PlacesDataSources {
  @override
  Future<MyResult<List<PlaceModel>>> getFavouritePlaces(GetFavePlacesParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getFavouritePlaces(params.toQueryParams()),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      refresh: true,
      toJsonFunc: (data) => List<PlaceModel>.from(
        data.map(
          (x) => PlaceModel.fromJson(x),
        ),
      ),
    );
    return GenericHttpImpl<List<PlaceModel>>().call(model);
  }

  @override
  Future<MyResult<bool>> addPlace(AddPlaceParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.addPLaces,
      requestMethod: RequestMethod.post,
      showLoader: true,
      requestBody: params.toJson(),
      responseType: ResType.type,
      responseKey: (data) => data == "",
      isFormData: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }
  @override
  Future<MyResult<bool>> increaseView(int param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.increaseView(param),
      requestMethod: RequestMethod.get,
      showLoader: true,
      responseType: ResType.type,
      responseKey: (data) => data == "",
      isFormData: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getMyPlaces(bool param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getMyPlaces,
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      refresh: true,
      toJsonFunc: (data) => List<PlaceModel>.from(
        data.map((x) => PlaceModel.fromJson(x)),
      ),
    );
    return GenericHttpImpl<List<PlaceModel>>().call(model);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getCatPlaces(GetCatPlacesParams params) {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getCatPlaces(params.toQueryParams()),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      refresh: params.refresh,
      toJsonFunc: (data) => List<PlaceModel>.from(
        data.map((x) => PlaceModel.fromJson(x)),
      ),
    );
    return GenericHttpImpl<List<PlaceModel>>().call(model);
  }

  @override
  Future<MyResult<CommentModel>> addComment(CommentParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.addComment,
      requestMethod: RequestMethod.post,
      responseType: ResType.model,
      requestBody: params.toJson(),
      responseKey: (data) => data,
      showLoader: false,
      isFormData: true,
      toJsonFunc: (json) => CommentModel.fromJson(json),
    );
    return await GenericHttpImpl<CommentModel>()(model);
  }

  @override
  Future<MyResult<bool>> addRate(AddRateParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.addRate,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      requestBody: params.toJson(),
      errorFunc: (data) => data["msg"] ,
      showLoader: false,
      isFormData: true,
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<List<ImgModel>>> addImages(AddImagesParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.addImages,
      requestMethod: RequestMethod.post,
      responseType: ResType.list,
      requestBody: params.toJson(),
      responseKey: (data) => data,
      isFormData: true,
      showLoader: false,
      toJsonFunc: (json) =>
          List<ImgModel>.from(json.map((x) => ImgModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<ImgModel>>()(model);
  }

  @override
  Future<MyResult<OfferModel>> addOffer(AddPlaceOfferParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.addOffers,
      requestMethod: RequestMethod.post,
      responseType: ResType.model,
      requestBody: params.toJson(),
      responseKey: (data) => data,
      showLoader: true,
      isFormData: true,
      toJsonFunc: (json) => OfferModel.fromJson(json),
    );
    return await GenericHttpImpl<OfferModel>()(model);
  }

  @override
  Future<MyResult<bool>> editPlace(EditPlaceParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.updatePlace,
      requestMethod: RequestMethod.put,
      responseType: ResType.type,
      requestBody: params.toJson(),
      showLoader: true,
      isFormData: true,
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<bool>> deletePlace(int param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.removePlace,
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      requestBody: {"id": param},
      showLoader: true,
      isFormData: true,
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<bool>> deleteOffer(int param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.removeOffer,
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      requestBody: {"id": param},
      showLoader: true,
      isFormData: true
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<bool>> deleteImage(int param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.removeImage,
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      requestBody: {"id": param},
      showLoader: true,
      isFormData: true
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<PlaceModel>> getPlaceById(GetPlaceByIdParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getPlaceById + params.toQueryParams(),
      requestMethod: RequestMethod.get,
      responseType: ResType.model,
      showLoader: true,
      refresh: true,
      responseKey: (data) => data,
      toJsonFunc: (json) => PlaceModel.fromJson(json),
    );
    return await GenericHttpImpl<PlaceModel>()(model);
  }

  @override
  Future<MyResult<List<CommentModel>>> getListComments (ListCommentsParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getCommentsByPlaceId(params.toQuery()),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      toJsonFunc: (json) =>
      List<CommentModel>.from(json.map((x) => CommentModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<CommentModel>>()(model);
  }

  @override
  Future<MyResult<bool>> setSubscribeCategory(SetSubscribeCategoryParams params)async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.setSubscribeCategory,
      requestMethod: RequestMethod.post,
      responseType: ResType.model,
      requestBody: params.toJson(),
      responseKey: (data) => data,
      showLoader: true,
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<bool>> setUnSubscribeCategory(SetSubscribeCategoryParams params)async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.setUnSubscribeCategory,
      requestMethod: RequestMethod.post,
      responseType: ResType.model,
      requestBody: params.toJson(),
      responseKey: (data) => data,
      showLoader: true,
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<List<ImgModel>>> getImages(int param)async {
    var context = getIt<GlobalContext>().context();
    String lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getImagesByPlaceId(param.toString(), lang),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      isFormData: true,
      showLoader: false,
      toJsonFunc: (json) =>
      List<ImgModel>.from(json.map((x) => ImgModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<ImgModel>>()(model);
  }

  @override
  Future<MyResult<List<OfferModel>>> getOffers(int param)async {
    var context = getIt<GlobalContext>().context();
    String lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getOffersByPlaceId(param.toString(), lang),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      isFormData: true,
      showLoader: false,
      toJsonFunc: (json) =>
      List<OfferModel>.from(json.map((x) => OfferModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<OfferModel>>()(model);
  }
}
