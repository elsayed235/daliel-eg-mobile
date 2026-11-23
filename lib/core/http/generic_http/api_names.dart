import 'package:flutter_tdd/core/constants/app_config.dart';

class ApiNames{
  static String baseUrl = AppConfig.instance.baseAPIUrl;
  static const String geoCodeAuthKey = "AIzaSyAPaSp5TdD2dy_OOvG8ucroTecHfBtbRyI";
  static const String GEOCODE_URL = "https://geocode.xyz/";

  // auth routes
  static const String login = "login";
  static const String register = "RegisterClient";
  static const String updateUserData = "UpdateDataUser";
  // login routes
  static  String categories(String params) => "HomeService?$params";
  static String latestPlaces(String params)=> "NewListLastPlaces$params";
  static const String getSpecialPlaces = "NewListSpecialPlaces";
  static const String getOffers = "NewListOffer";
  static const String addToFavourite = "AddFavourite";
  static String getFavouritePlaces(String params) => "ListFavourite$params";
  static const String getMyPlaces = "NewListMyPlaces";
  static String getSubCats (String id , String lang )=> "ListSubCategories?catId=$id&lang=$lang";
  static String getNearByPlaces (String params)=> "NewListTop20Places$params";
  static String getCatPlaces (String params)=> "ListPlaces$params";
  static String getCommentsByPlaceId (String params)=> "NewGetCommentListByPlaceId$params";
  static const String addPLaces = "AddPlace";
  static const String logout = "logout";
  static const String refreshToken = "auth";
  static const String savePublicKey = "users/";
  static const String updateUser = "users/";
  static const String activeAccount = "otp/verify";
  static const String resendCode = "ResendCode";
  static const String switchNotify = "SwitchNotify";
  static const String forgetPassword = "cabaf46ee69d7b8445a5d791";
  static const String resetPassword = "A2q4mG84Z9rE2B38In4HALSWTwt9eQ5Slzq56Cod";
  static const String changePassword = "ChangePassward";
  static const String getPlaceById = "GetPlaceInfoById";
  static const String addComment = "AddComment";
  static const String addRate = "AddRatePlaces";
  static const String addImages = "AddImgs";
  static  String getImagesByPlaceId(String id, String lang) => "NewListImagesByPlaceId?placeId=$id&lang=$lang";
  static  String getOffersByPlaceId(String id, String lang) => "NewListOffersByPlaceId?placeId=$id&lang=$lang";
  static const String addOffers = "AddOffers";
  static const String setSubscribeCategory = "SetSubscribeCategory";
  static const String updatePlace = "UpdatePlaces";
  static const String removePlace = "RemovePlace";
  static const String removeOffer = "RemoveOffer";
  static const String removeImage = "RemoveImg";
  static  String searchInPlaces = "NewSearchInPlaces";
  static const String changeLanguage = "ChangeLanguage";
  static const String contactUs = "Addcomplaints";
  static const String forgetPass = "ForgetPassword";
  static const String forgetPassByCode = "ChangePasswordByCode";
  static const String getSubscriptions = "GetSubscribeCategory";
  static const String getSetting = "GetSetting";
  static const String setUnSubscribeCategory = "RemoveSubscribeCategory";
  static const String listAds = "NewListAds";
  static const String socialLogin = "SocialLogin";
  static const String getNotifications = "GetUserNotification";
  static const String aboutUs = "AboutUs";
  static const String listJob = "ListJob";
  static const String removeJob = "RemoveJob";
  static const String userJobs = "ListUserJobs";
  static const String addJob = "AddJob";
  static const String updateJob = "UpdateJob";
  static const String addRealState = "AddRealState";
  static const String editRealState = "UpdateRealState";
  static const String getRealStates = "ListRealState";
  static const String removeRealState = "RemoveRealState";
  static const String removeRealStateImage = "RemoveRealStateImage";
  static const String getRealState = "GetRealState";
  static const String getMyRealEstates = "ListUserRealState";
  static String increaseView(int placeId)=> "IncreaseView?placeId=$placeId";




}