import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

/// 1 = new, 2 = used. Matches `ProductCondition` on the server.
class ProductConditions {
  ProductConditions._();

  static const int brandNew = 1;
  static const int used = 2;
}

/// A marketplace listing, exactly as `ProductDto` sends it.
///
/// Unfreezed like `PlaceModel` so a local change (a view count, an auction
/// flag toggled by the owner) can be pushed into a list without rebuilding
/// every item.
@unfreezed
@immutable
class ProductModel with _$ProductModel {
  ProductModel._();

  @JsonSerializable(explicitToJson: true)
  factory ProductModel({
    required String id,
    @JsonKey(defaultValue: "") required String name,
    String? description,
    @JsonKey(defaultValue: 0) required num price,
    @Default(true) bool isActive,

    /// Auction listing ("مزاد"): the price is a starting bid, not a final one.
    @Default(false) bool isAuction,
    String? mainImage,

    /// Leaf department the seller picked.
    String? departmentId,
    String? mainDepartment,
    String? subDepartment,

    /// Set when the listing belongs to a place in the directory.
    int? placeId,
    String? userId,
    String? lat,
    String? lng,
    String? address,
    String? phone,
    @JsonKey(defaultValue: 0) required int countView,

    /// 1 = new, 2 = used. See [ProductConditions].
    @JsonKey(defaultValue: ProductConditions.used) required int condition,

    /// The seller will consider offers.
    @Default(false) bool isNegotiable,

    /// Marked sold by the seller; the listing stays but stops being offered.
    @Default(false) bool isSold,

    /// Local only: the server does not send it with the listing, the app
    /// fills it from ListFavouriteItems.
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(false) bool isFav,
    @JsonKey(defaultValue: "EGP") required String currency,

    /// When the listing was posted, ISO-8601.
    String? creationDate,
    @Default(false) bool hasComments,
    @Default(false) bool hasAuctionComments,
    ProductPlaceModel? place,
    ProductUserModel? user,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  bool get isNew => condition == ProductConditions.brandNew;

  /// Who to show as the seller: the place when the listing came from a shop,
  /// otherwise the user who posted it.
  String get sellerName => (place?.name ?? user?.userName ?? '').trim();

  String get sellerImage => (place?.img ?? user?.imgProfile ?? '').trim();

  /// Best number to call: the listing's own phone, else the place's, else the
  /// seller's account phone.
  String? get contactPhone {
    for (final candidate in [phone, place?.phone, user?.phone]) {
      if ((candidate ?? '').trim().isNotEmpty) return candidate!.trim();
    }
    return null;
  }

  String? get whatsappPhone =>
      (place?.whatsUp ?? '').trim().isNotEmpty ? place!.whatsUp!.trim() : contactPhone;
}

/// The slice of a place the product endpoints return (`ProductPlaceDto`).
@freezed
class ProductPlaceModel with _$ProductPlaceModel {
  const ProductPlaceModel._();

  @JsonSerializable(explicitToJson: true)
  const factory ProductPlaceModel({
    required int id,
    String? name,
    String? img,
    String? phone,
    String? whatsUp,
    String? location,
    String? address,
    @Default(0) int rate,
    @Default(0) int totalRatings,
  }) = _ProductPlaceModel;

  factory ProductPlaceModel.fromJson(Map<String, dynamic> json) =>
      _$ProductPlaceModelFromJson(json);
}

/// `ProductUserDto`.
@freezed
class ProductUserModel with _$ProductUserModel {
  const ProductUserModel._();

  @JsonSerializable(explicitToJson: true)
  const factory ProductUserModel({
    required String id,
    @Default("") String userName,
    @Default("") String email,
    @Default("") String phone,
    @Default("") String imgProfile,
  }) = _ProductUserModel;

  factory ProductUserModel.fromJson(Map<String, dynamic> json) =>
      _$ProductUserModelFromJson(json);
}
