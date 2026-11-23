import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/home/data/models/img_model/img_model.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';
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
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: PlacesRepository)
class ImplPlacesRepository extends PlacesRepository {
  final dataSources = getIt<PlacesDataSources>();
  @override
  Future<MyResult<List<PlaceModel>>> getFavouritePlaces(GetFavePlacesParams params) async{
    return await dataSources.getFavouritePlaces(params);
  }

  @override
  Future<MyResult<bool>> addPlace(AddPlaceParams params)async {
    return await dataSources.addPlace(params);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getMyPlaces(bool param)async {
    return await dataSources.getMyPlaces(param);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getCatPlaces(GetCatPlacesParams params)async {
    return await dataSources.getCatPlaces(params);
  }

  @override
  Future<MyResult<CommentModel>> addComment(CommentParams params)async {
    return dataSources.addComment(params);
  }

  @override
  Future<MyResult<bool>> addRate(AddRateParams params)async {
    return dataSources.addRate(params);
  }

  @override
  Future<MyResult<List<ImgModel>>> addImages(AddImagesParams params)async {
    return dataSources.addImages(params);
  }

  @override
  Future<MyResult<OfferModel>> addOffer(AddPlaceOfferParams params)async {
    return dataSources.addOffer(params);
  }

  @override
  Future<MyResult<bool>> editPlace(EditPlaceParams params) async{
    return dataSources.editPlace(params);
  }

  @override
  Future<MyResult<bool>> deletePlace(int param)async {
    return dataSources.deletePlace(param);
  }

  @override
  Future<MyResult<bool>> deleteOffer(int param)async {
    return dataSources.deleteOffer(param);
  }

  @override
  Future<MyResult<bool>> deleteImage(int param)async {
    return dataSources.deleteImage(param);
  }

  @override
  Future<MyResult<PlaceModel>> getPlaceById(GetPlaceByIdParams param)async {
    return dataSources.getPlaceById(param);
  }

  @override
  Future<MyResult<List<CommentModel>>> getListComments(ListCommentsParams params)async {
    return dataSources.getListComments(params);
  }

  @override
  Future<MyResult<bool>> setSubscribeCategory(SetSubscribeCategoryParams params)async {
    return dataSources.setSubscribeCategory(params);
  }

  @override
  Future<MyResult<bool>> setUnSubscribeCategory(SetSubscribeCategoryParams params)async {
    return dataSources.setUnSubscribeCategory(params);
  }

  @override
  Future<MyResult<bool>> increaseView(int param)async {
    return dataSources.increaseView(param);
  }

  @override
  Future<MyResult<List<ImgModel>>> getImages(int param)async {
    return dataSources.getImages(param);
  }

  @override
  Future<MyResult<List<OfferModel>>> getOffers(int param)async {
    return dataSources.getOffers(param);
  }
}