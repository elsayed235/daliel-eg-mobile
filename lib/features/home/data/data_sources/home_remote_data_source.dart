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

abstract class HomeRemoteDataSource {
  Future<MyResult<UserModel>> getUser(bool param);
  Future<MyResult<List<CatModel>>> getCats(GetCatsParams params);
  Future<MyResult<List<CatModel>>> getSubCats(SubCatsParams params);
  Future<MyResult<List<PlaceModel>>> getLatestPlaces(GetLatestPlacesParams param);
  Future<MyResult<List<PlaceModel>>> getSpecialPlaces(GetSpecialPlacesParams params);
  Future<MyResult<List<PlaceModel>>> getNearbyPlaces(GetNearByPlacesParams params);
  Future<MyResult<List<OfferModel>>> getOffers(bool param);
  Future<MyResult<bool>> favourite(AddToFavParams param);
  Future<MyResult<List<PlaceModel>>> search(SearchParams params);
  Future<MyResult<List<AdModel>>> getAds (bool fromRemote);


}