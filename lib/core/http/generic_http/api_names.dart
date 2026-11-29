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
  /// In-app account deletion (store requirement). Soft deletes the account
  /// and hides everything the user published.
  static const String deleteAccount = "DeleteAccount";
  static const String refreshToken = "auth";
  /// Registers or refreshes this install's push token.
  static const String savePushToken = "SavePushToken";
  static const String updateUser = "users/";
  static const String activeAccount = "otp/verify";
  static const String resendCode = "ResendCode";
  // The server endpoint is ChangeNotify (api/v1/ChangeNotify), not SwitchNotify.
  static const String changeNotify = "ChangeNotify";
  static String markNotificationRead(int id) => "MarkAsRead?notificationId=$id";
  static const String markAllNotificationsRead = "MarkAllAsRead";
  static const String forgetPassword = "cabaf46ee69d7b8445a5d791";
  static const String resetPassword = "A2q4mG84Z9rE2B38In4HALSWTwt9eQ5Slzq56Cod";
  static const String changePassword = "ChangePassward";
  static const String getPlaceById = "GetPlaceInfoById";
  static const String addComment = "AddComment";
  /// The place owner answering a review on their own place.
  static const String replyToComment = "ReplyToComment";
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

  // "Notify me about new jobs / properties" — one switch per user, no id.
  static const String setSubscribeJob = "SetSubscribeJob";
  static const String removeSubscribeJob = "RemoveSubscribeJob";
  static const String getSubscribeJob = "GetSubscribeJob";
  static const String setSubscribeRealState = "SetSubscribeRealState";
  static const String removeSubscribeRealState = "RemoveSubscribeRealState";
  static const String getSubscribeRealState = "GetSubscribeRealState";
  /// All placements in one call; the home screen splits them by `type`.
  static String listAds(String lang) => "NewListAds?lang=$lang";

  /// The whole home banner layout in one call: which slots the dashboard has
  /// switched on, in order, each with its scheduled banners.
  static String listAdSections(String lang) => "ListAdSections?lang=$lang";

  /// Banner tracking, so an advertiser can be shown what they got.
  static const String adImpression = "AdImpression";
  static const String adClick = "AdClick";

  // Moderation: both app stores require these for user-generated content.
  static const String reportContent = "ReportContent";
  static const String blockUser = "BlockUser";
  static const String unblockUser = "UnblockUser";

  /// Favourites for products / jobs / properties. Places keep AddFavourite.
  static const String toggleFavouriteItem = "ToggleFavouriteItem";
  static String listFavouriteItems(String targetType) =>
      "ListFavouriteItems?targetType=$targetType";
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

  // ---------------------------------------------------------- marketplace
  // Buy & sell. These are the Product endpoints the backend already exposes
  // (AdminPanelWithApi/Controllers/Api/ProductController.cs); the product
  // categories are the Departments tree.
  static const String addProduct = "AddProductWithMedias";
  static const String updateProduct = "UpdateProductWithMedias";
  static String removeProduct(String id) => "DeleteProduct/$id";
  static const String removeProductMedia = "DeleteProductMedia";
  static const String addProductMedias = "AddMediasByProductId";
  static String getProducts(String params) => "GetProductsByFilters$params";
  static String getMyProducts(String params) => "GetProductsByUserId$params";
  static String getProductsByPlace(int placeId, String params) =>
      "GetProductsByPlaceId/$placeId$params";
  static String getProduct(String id, String lang) => "GetProductDetails/$id?lang=$lang";
  static const String getProductCats = "ListDepartmentWithTree";

  // Comments on a listing.
  static const String addProductComment = "AddProductComment";
  static const String updateProductComment = "UpdateProductComment";
  static const String removeProductComment = "RemoveProductComment";
  static const String listProductComments = "ListProductComment";




}