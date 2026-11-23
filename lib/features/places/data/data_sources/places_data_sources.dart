import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/home/data/models/img_model/img_model.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';
import 'package:flutter_tdd/features/places/data/models/comment_item_model.dart';
import 'package:flutter_tdd/features/places/domain/entities/add_comment_params.dart';
import 'package:flutter_tdd/features/home/data/models/comment_model/comment_model.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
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

abstract class PlacesDataSources {
  Future<MyResult<List<PlaceModel>>> getFavouritePlaces(GetFavePlacesParams params);
  Future<MyResult<List<PlaceModel>>> getMyPlaces(bool param);
  Future<MyResult<List<PlaceModel>>> getCatPlaces(GetCatPlacesParams params);
  Future<MyResult<PlaceModel>> getPlaceById(GetPlaceByIdParams params);
  Future<MyResult<bool>> addPlace (AddPlaceParams params);
  Future<MyResult<CommentModel>> addComment(CommentParams params);
  Future<MyResult<List<CommentModel>>> getListComments(ListCommentsParams params);
  Future<MyResult<bool>> addRate(AddRateParams params);
  Future<MyResult<List<ImgModel>>> addImages(AddImagesParams params);
  Future<MyResult<List<ImgModel>>> getImages(int param);
  Future<MyResult<List<OfferModel>>> getOffers(int param);
  Future<MyResult<OfferModel>> addOffer(AddPlaceOfferParams params);
  Future<MyResult<bool>> editPlace(EditPlaceParams params);
  Future<MyResult<bool>> deletePlace(int param);
  Future<MyResult<bool>> deleteOffer(int param);
  Future<MyResult<bool>> deleteImage(int param);
  Future<MyResult<bool>> setSubscribeCategory(SetSubscribeCategoryParams params);
  Future<MyResult<bool>> setUnSubscribeCategory(SetSubscribeCategoryParams params);
  Future<MyResult<bool>> increaseView(int param);
}
