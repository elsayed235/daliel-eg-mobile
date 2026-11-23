import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/models/model_to_domain/model_to_domain.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/add_to_fav_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_cats_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_latest_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_near_by_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_special_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/sub_cats_params.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_tdd/features/profile/data/models/ad-model/ad_model.dart';
import 'package:injectable/injectable.dart';


@Injectable(as: HomeRepository)
class ImplHomeRepository extends HomeRepository with ModelToDomainResult {

  @override
  Future<MyResult<UserModel>> getUser(bool param)async {
    return await getIt.get<HomeRemoteDataSource>().getUser(param);
  }

  @override
  Future<MyResult<List<CatModel>>> getCategories(GetCatsParams params)async {
    return await getIt.get<HomeRemoteDataSource>().getCats(params);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getLatestPlaces(GetLatestPlacesParams params) async{
    return await getIt.get<HomeRemoteDataSource>().getLatestPlaces(params);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getSpecialPlaces(GetSpecialPlacesParams params) async {
    return await getIt.get<HomeRemoteDataSource>().getSpecialPlaces(params);
  }

  @override
  Future<MyResult<List<OfferModel>>> getOffers(bool param) async {
    return await getIt.get<HomeRemoteDataSource>().getOffers(param);
  }

  @override
  Future<MyResult<bool>> favourite(AddToFavParams params) async {
    return await getIt.get<HomeRemoteDataSource>().favourite(params);
  }

  @override
  Future<MyResult<List<CatModel>>> getSubCats(SubCatsParams params)async {
    return await getIt.get<HomeRemoteDataSource>().getSubCats(params);
  }

  @override
  Future<MyResult<List<PlaceModel>>> getNearbyPlaces(GetNearByPlacesParams params) async {
    return await getIt.get<HomeRemoteDataSource>().getNearbyPlaces(params);
  }

  @override
  Future<MyResult<List<AdModel>>> getAds(bool fromRemote) {
    return getIt.get<HomeRemoteDataSource>().getAds(fromRemote);
  }

}