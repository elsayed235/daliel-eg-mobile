// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) {
  return _ProductModel.fromJson(json);
}

/// @nodoc
mixin _$ProductModel {
  String get id => throw _privateConstructorUsedError;
  set id(String value) => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  set name(String value) => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  set description(String? value) => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: 0)
  num get price => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: 0)
  set price(num value) => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  set isActive(bool value) => throw _privateConstructorUsedError;

  /// Auction listing ("مزاد"): the price is a starting bid, not a final one.
  bool get isAuction => throw _privateConstructorUsedError;

  /// Auction listing ("مزاد"): the price is a starting bid, not a final one.
  set isAuction(bool value) => throw _privateConstructorUsedError;
  String? get mainImage => throw _privateConstructorUsedError;
  set mainImage(String? value) => throw _privateConstructorUsedError;

  /// Leaf department the seller picked.
  String? get departmentId => throw _privateConstructorUsedError;

  /// Leaf department the seller picked.
  set departmentId(String? value) => throw _privateConstructorUsedError;
  String? get mainDepartment => throw _privateConstructorUsedError;
  set mainDepartment(String? value) => throw _privateConstructorUsedError;
  String? get subDepartment => throw _privateConstructorUsedError;
  set subDepartment(String? value) => throw _privateConstructorUsedError;

  /// Set when the listing belongs to a place in the directory.
  int? get placeId => throw _privateConstructorUsedError;

  /// Set when the listing belongs to a place in the directory.
  set placeId(int? value) => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  set userId(String? value) => throw _privateConstructorUsedError;
  String? get lat => throw _privateConstructorUsedError;
  set lat(String? value) => throw _privateConstructorUsedError;
  String? get lng => throw _privateConstructorUsedError;
  set lng(String? value) => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  set address(String? value) => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  set phone(String? value) => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: 0)
  int get countView => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: 0)
  set countView(int value) => throw _privateConstructorUsedError;

  /// 1 = new, 2 = used. See [ProductConditions].
  @JsonKey(defaultValue: ProductConditions.used)
  int get condition => throw _privateConstructorUsedError;

  /// 1 = new, 2 = used. See [ProductConditions].
  @JsonKey(defaultValue: ProductConditions.used)
  set condition(int value) => throw _privateConstructorUsedError;

  /// The seller will consider offers.
  bool get isNegotiable => throw _privateConstructorUsedError;

  /// The seller will consider offers.
  set isNegotiable(bool value) => throw _privateConstructorUsedError;

  /// Marked sold by the seller; the listing stays but stops being offered.
  bool get isSold => throw _privateConstructorUsedError;

  /// Marked sold by the seller; the listing stays but stops being offered.
  set isSold(bool value) => throw _privateConstructorUsedError;

  /// Local only: the server does not send it with the listing, the app
  /// fills it from ListFavouriteItems.
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get isFav => throw _privateConstructorUsedError;

  /// Local only: the server does not send it with the listing, the app
  /// fills it from ListFavouriteItems.
  @JsonKey(includeFromJson: false, includeToJson: false)
  set isFav(bool value) => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "EGP")
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "EGP")
  set currency(String value) => throw _privateConstructorUsedError;

  /// When the listing was posted, ISO-8601.
  String? get creationDate => throw _privateConstructorUsedError;

  /// When the listing was posted, ISO-8601.
  set creationDate(String? value) => throw _privateConstructorUsedError;
  bool get hasComments => throw _privateConstructorUsedError;
  set hasComments(bool value) => throw _privateConstructorUsedError;
  bool get hasAuctionComments => throw _privateConstructorUsedError;
  set hasAuctionComments(bool value) => throw _privateConstructorUsedError;
  ProductPlaceModel? get place => throw _privateConstructorUsedError;
  set place(ProductPlaceModel? value) => throw _privateConstructorUsedError;
  ProductUserModel? get user => throw _privateConstructorUsedError;
  set user(ProductUserModel? value) => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductModelCopyWith<ProductModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductModelCopyWith<$Res> {
  factory $ProductModelCopyWith(
          ProductModel value, $Res Function(ProductModel) then) =
      _$ProductModelCopyWithImpl<$Res, ProductModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(defaultValue: "") String name,
      String? description,
      @JsonKey(defaultValue: 0) num price,
      bool isActive,
      bool isAuction,
      String? mainImage,
      String? departmentId,
      String? mainDepartment,
      String? subDepartment,
      int? placeId,
      String? userId,
      String? lat,
      String? lng,
      String? address,
      String? phone,
      @JsonKey(defaultValue: 0) int countView,
      @JsonKey(defaultValue: ProductConditions.used) int condition,
      bool isNegotiable,
      bool isSold,
      @JsonKey(includeFromJson: false, includeToJson: false) bool isFav,
      @JsonKey(defaultValue: "EGP") String currency,
      String? creationDate,
      bool hasComments,
      bool hasAuctionComments,
      ProductPlaceModel? place,
      ProductUserModel? user});

  $ProductPlaceModelCopyWith<$Res>? get place;
  $ProductUserModelCopyWith<$Res>? get user;
}

/// @nodoc
class _$ProductModelCopyWithImpl<$Res, $Val extends ProductModel>
    implements $ProductModelCopyWith<$Res> {
  _$ProductModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? price = null,
    Object? isActive = null,
    Object? isAuction = null,
    Object? mainImage = freezed,
    Object? departmentId = freezed,
    Object? mainDepartment = freezed,
    Object? subDepartment = freezed,
    Object? placeId = freezed,
    Object? userId = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? address = freezed,
    Object? phone = freezed,
    Object? countView = null,
    Object? condition = null,
    Object? isNegotiable = null,
    Object? isSold = null,
    Object? isFav = null,
    Object? currency = null,
    Object? creationDate = freezed,
    Object? hasComments = null,
    Object? hasAuctionComments = null,
    Object? place = freezed,
    Object? user = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as num,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isAuction: null == isAuction
          ? _value.isAuction
          : isAuction // ignore: cast_nullable_to_non_nullable
              as bool,
      mainImage: freezed == mainImage
          ? _value.mainImage
          : mainImage // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      mainDepartment: freezed == mainDepartment
          ? _value.mainDepartment
          : mainDepartment // ignore: cast_nullable_to_non_nullable
              as String?,
      subDepartment: freezed == subDepartment
          ? _value.subDepartment
          : subDepartment // ignore: cast_nullable_to_non_nullable
              as String?,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      countView: null == countView
          ? _value.countView
          : countView // ignore: cast_nullable_to_non_nullable
              as int,
      condition: null == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as int,
      isNegotiable: null == isNegotiable
          ? _value.isNegotiable
          : isNegotiable // ignore: cast_nullable_to_non_nullable
              as bool,
      isSold: null == isSold
          ? _value.isSold
          : isSold // ignore: cast_nullable_to_non_nullable
              as bool,
      isFav: null == isFav
          ? _value.isFav
          : isFav // ignore: cast_nullable_to_non_nullable
              as bool,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      creationDate: freezed == creationDate
          ? _value.creationDate
          : creationDate // ignore: cast_nullable_to_non_nullable
              as String?,
      hasComments: null == hasComments
          ? _value.hasComments
          : hasComments // ignore: cast_nullable_to_non_nullable
              as bool,
      hasAuctionComments: null == hasAuctionComments
          ? _value.hasAuctionComments
          : hasAuctionComments // ignore: cast_nullable_to_non_nullable
              as bool,
      place: freezed == place
          ? _value.place
          : place // ignore: cast_nullable_to_non_nullable
              as ProductPlaceModel?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as ProductUserModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductPlaceModelCopyWith<$Res>? get place {
    if (_value.place == null) {
      return null;
    }

    return $ProductPlaceModelCopyWith<$Res>(_value.place!, (value) {
      return _then(_value.copyWith(place: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductUserModelCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $ProductUserModelCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProductModelImplCopyWith<$Res>
    implements $ProductModelCopyWith<$Res> {
  factory _$$ProductModelImplCopyWith(
          _$ProductModelImpl value, $Res Function(_$ProductModelImpl) then) =
      __$$ProductModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(defaultValue: "") String name,
      String? description,
      @JsonKey(defaultValue: 0) num price,
      bool isActive,
      bool isAuction,
      String? mainImage,
      String? departmentId,
      String? mainDepartment,
      String? subDepartment,
      int? placeId,
      String? userId,
      String? lat,
      String? lng,
      String? address,
      String? phone,
      @JsonKey(defaultValue: 0) int countView,
      @JsonKey(defaultValue: ProductConditions.used) int condition,
      bool isNegotiable,
      bool isSold,
      @JsonKey(includeFromJson: false, includeToJson: false) bool isFav,
      @JsonKey(defaultValue: "EGP") String currency,
      String? creationDate,
      bool hasComments,
      bool hasAuctionComments,
      ProductPlaceModel? place,
      ProductUserModel? user});

  @override
  $ProductPlaceModelCopyWith<$Res>? get place;
  @override
  $ProductUserModelCopyWith<$Res>? get user;
}

/// @nodoc
class __$$ProductModelImplCopyWithImpl<$Res>
    extends _$ProductModelCopyWithImpl<$Res, _$ProductModelImpl>
    implements _$$ProductModelImplCopyWith<$Res> {
  __$$ProductModelImplCopyWithImpl(
      _$ProductModelImpl _value, $Res Function(_$ProductModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? price = null,
    Object? isActive = null,
    Object? isAuction = null,
    Object? mainImage = freezed,
    Object? departmentId = freezed,
    Object? mainDepartment = freezed,
    Object? subDepartment = freezed,
    Object? placeId = freezed,
    Object? userId = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? address = freezed,
    Object? phone = freezed,
    Object? countView = null,
    Object? condition = null,
    Object? isNegotiable = null,
    Object? isSold = null,
    Object? isFav = null,
    Object? currency = null,
    Object? creationDate = freezed,
    Object? hasComments = null,
    Object? hasAuctionComments = null,
    Object? place = freezed,
    Object? user = freezed,
  }) {
    return _then(_$ProductModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as num,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isAuction: null == isAuction
          ? _value.isAuction
          : isAuction // ignore: cast_nullable_to_non_nullable
              as bool,
      mainImage: freezed == mainImage
          ? _value.mainImage
          : mainImage // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      mainDepartment: freezed == mainDepartment
          ? _value.mainDepartment
          : mainDepartment // ignore: cast_nullable_to_non_nullable
              as String?,
      subDepartment: freezed == subDepartment
          ? _value.subDepartment
          : subDepartment // ignore: cast_nullable_to_non_nullable
              as String?,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      countView: null == countView
          ? _value.countView
          : countView // ignore: cast_nullable_to_non_nullable
              as int,
      condition: null == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as int,
      isNegotiable: null == isNegotiable
          ? _value.isNegotiable
          : isNegotiable // ignore: cast_nullable_to_non_nullable
              as bool,
      isSold: null == isSold
          ? _value.isSold
          : isSold // ignore: cast_nullable_to_non_nullable
              as bool,
      isFav: null == isFav
          ? _value.isFav
          : isFav // ignore: cast_nullable_to_non_nullable
              as bool,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      creationDate: freezed == creationDate
          ? _value.creationDate
          : creationDate // ignore: cast_nullable_to_non_nullable
              as String?,
      hasComments: null == hasComments
          ? _value.hasComments
          : hasComments // ignore: cast_nullable_to_non_nullable
              as bool,
      hasAuctionComments: null == hasAuctionComments
          ? _value.hasAuctionComments
          : hasAuctionComments // ignore: cast_nullable_to_non_nullable
              as bool,
      place: freezed == place
          ? _value.place
          : place // ignore: cast_nullable_to_non_nullable
              as ProductPlaceModel?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as ProductUserModel?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ProductModelImpl extends _ProductModel {
  _$ProductModelImpl(
      {required this.id,
      @JsonKey(defaultValue: "") required this.name,
      this.description,
      @JsonKey(defaultValue: 0) required this.price,
      this.isActive = true,
      this.isAuction = false,
      this.mainImage,
      this.departmentId,
      this.mainDepartment,
      this.subDepartment,
      this.placeId,
      this.userId,
      this.lat,
      this.lng,
      this.address,
      this.phone,
      @JsonKey(defaultValue: 0) required this.countView,
      @JsonKey(defaultValue: ProductConditions.used) required this.condition,
      this.isNegotiable = false,
      this.isSold = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isFav = false,
      @JsonKey(defaultValue: "EGP") required this.currency,
      this.creationDate,
      this.hasComments = false,
      this.hasAuctionComments = false,
      this.place,
      this.user})
      : super._();

  factory _$ProductModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductModelImplFromJson(json);

  @override
  String id;
  @override
  @JsonKey(defaultValue: "")
  String name;
  @override
  String? description;
  @override
  @JsonKey(defaultValue: 0)
  num price;
  @override
  @JsonKey()
  bool isActive;

  /// Auction listing ("مزاد"): the price is a starting bid, not a final one.
  @override
  @JsonKey()
  bool isAuction;
  @override
  String? mainImage;

  /// Leaf department the seller picked.
  @override
  String? departmentId;
  @override
  String? mainDepartment;
  @override
  String? subDepartment;

  /// Set when the listing belongs to a place in the directory.
  @override
  int? placeId;
  @override
  String? userId;
  @override
  String? lat;
  @override
  String? lng;
  @override
  String? address;
  @override
  String? phone;
  @override
  @JsonKey(defaultValue: 0)
  int countView;

  /// 1 = new, 2 = used. See [ProductConditions].
  @override
  @JsonKey(defaultValue: ProductConditions.used)
  int condition;

  /// The seller will consider offers.
  @override
  @JsonKey()
  bool isNegotiable;

  /// Marked sold by the seller; the listing stays but stops being offered.
  @override
  @JsonKey()
  bool isSold;

  /// Local only: the server does not send it with the listing, the app
  /// fills it from ListFavouriteItems.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isFav;
  @override
  @JsonKey(defaultValue: "EGP")
  String currency;

  /// When the listing was posted, ISO-8601.
  @override
  String? creationDate;
  @override
  @JsonKey()
  bool hasComments;
  @override
  @JsonKey()
  bool hasAuctionComments;
  @override
  ProductPlaceModel? place;
  @override
  ProductUserModel? user;

  @override
  String toString() {
    return 'ProductModel(id: $id, name: $name, description: $description, price: $price, isActive: $isActive, isAuction: $isAuction, mainImage: $mainImage, departmentId: $departmentId, mainDepartment: $mainDepartment, subDepartment: $subDepartment, placeId: $placeId, userId: $userId, lat: $lat, lng: $lng, address: $address, phone: $phone, countView: $countView, condition: $condition, isNegotiable: $isNegotiable, isSold: $isSold, isFav: $isFav, currency: $currency, creationDate: $creationDate, hasComments: $hasComments, hasAuctionComments: $hasAuctionComments, place: $place, user: $user)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      __$$ProductModelImplCopyWithImpl<_$ProductModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductModelImplToJson(
      this,
    );
  }
}

abstract class _ProductModel extends ProductModel {
  factory _ProductModel(
      {required String id,
      @JsonKey(defaultValue: "") required String name,
      String? description,
      @JsonKey(defaultValue: 0) required num price,
      bool isActive,
      bool isAuction,
      String? mainImage,
      String? departmentId,
      String? mainDepartment,
      String? subDepartment,
      int? placeId,
      String? userId,
      String? lat,
      String? lng,
      String? address,
      String? phone,
      @JsonKey(defaultValue: 0) required int countView,
      @JsonKey(defaultValue: ProductConditions.used) required int condition,
      bool isNegotiable,
      bool isSold,
      @JsonKey(includeFromJson: false, includeToJson: false) bool isFav,
      @JsonKey(defaultValue: "EGP") required String currency,
      String? creationDate,
      bool hasComments,
      bool hasAuctionComments,
      ProductPlaceModel? place,
      ProductUserModel? user}) = _$ProductModelImpl;
  _ProductModel._() : super._();

  factory _ProductModel.fromJson(Map<String, dynamic> json) =
      _$ProductModelImpl.fromJson;

  @override
  String get id;
  set id(String value);
  @override
  @JsonKey(defaultValue: "")
  String get name;
  @JsonKey(defaultValue: "")
  set name(String value);
  @override
  String? get description;
  set description(String? value);
  @override
  @JsonKey(defaultValue: 0)
  num get price;
  @JsonKey(defaultValue: 0)
  set price(num value);
  @override
  bool get isActive;
  set isActive(bool value);
  @override

  /// Auction listing ("مزاد"): the price is a starting bid, not a final one.
  bool get isAuction;

  /// Auction listing ("مزاد"): the price is a starting bid, not a final one.
  set isAuction(bool value);
  @override
  String? get mainImage;
  set mainImage(String? value);
  @override

  /// Leaf department the seller picked.
  String? get departmentId;

  /// Leaf department the seller picked.
  set departmentId(String? value);
  @override
  String? get mainDepartment;
  set mainDepartment(String? value);
  @override
  String? get subDepartment;
  set subDepartment(String? value);
  @override

  /// Set when the listing belongs to a place in the directory.
  int? get placeId;

  /// Set when the listing belongs to a place in the directory.
  set placeId(int? value);
  @override
  String? get userId;
  set userId(String? value);
  @override
  String? get lat;
  set lat(String? value);
  @override
  String? get lng;
  set lng(String? value);
  @override
  String? get address;
  set address(String? value);
  @override
  String? get phone;
  set phone(String? value);
  @override
  @JsonKey(defaultValue: 0)
  int get countView;
  @JsonKey(defaultValue: 0)
  set countView(int value);
  @override

  /// 1 = new, 2 = used. See [ProductConditions].
  @JsonKey(defaultValue: ProductConditions.used)
  int get condition;

  /// 1 = new, 2 = used. See [ProductConditions].
  @JsonKey(defaultValue: ProductConditions.used)
  set condition(int value);
  @override

  /// The seller will consider offers.
  bool get isNegotiable;

  /// The seller will consider offers.
  set isNegotiable(bool value);
  @override

  /// Marked sold by the seller; the listing stays but stops being offered.
  bool get isSold;

  /// Marked sold by the seller; the listing stays but stops being offered.
  set isSold(bool value);
  @override

  /// Local only: the server does not send it with the listing, the app
  /// fills it from ListFavouriteItems.
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get isFav;

  /// Local only: the server does not send it with the listing, the app
  /// fills it from ListFavouriteItems.
  @JsonKey(includeFromJson: false, includeToJson: false)
  set isFav(bool value);
  @override
  @JsonKey(defaultValue: "EGP")
  String get currency;
  @JsonKey(defaultValue: "EGP")
  set currency(String value);
  @override

  /// When the listing was posted, ISO-8601.
  String? get creationDate;

  /// When the listing was posted, ISO-8601.
  set creationDate(String? value);
  @override
  bool get hasComments;
  set hasComments(bool value);
  @override
  bool get hasAuctionComments;
  set hasAuctionComments(bool value);
  @override
  ProductPlaceModel? get place;
  set place(ProductPlaceModel? value);
  @override
  ProductUserModel? get user;
  set user(ProductUserModel? value);
  @override
  @JsonKey(ignore: true)
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductPlaceModel _$ProductPlaceModelFromJson(Map<String, dynamic> json) {
  return _ProductPlaceModel.fromJson(json);
}

/// @nodoc
mixin _$ProductPlaceModel {
  int get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get img => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get whatsUp => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  int get rate => throw _privateConstructorUsedError;
  int get totalRatings => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductPlaceModelCopyWith<ProductPlaceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductPlaceModelCopyWith<$Res> {
  factory $ProductPlaceModelCopyWith(
          ProductPlaceModel value, $Res Function(ProductPlaceModel) then) =
      _$ProductPlaceModelCopyWithImpl<$Res, ProductPlaceModel>;
  @useResult
  $Res call(
      {int id,
      String? name,
      String? img,
      String? phone,
      String? whatsUp,
      String? location,
      String? address,
      int rate,
      int totalRatings});
}

/// @nodoc
class _$ProductPlaceModelCopyWithImpl<$Res, $Val extends ProductPlaceModel>
    implements $ProductPlaceModelCopyWith<$Res> {
  _$ProductPlaceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? img = freezed,
    Object? phone = freezed,
    Object? whatsUp = freezed,
    Object? location = freezed,
    Object? address = freezed,
    Object? rate = null,
    Object? totalRatings = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      whatsUp: freezed == whatsUp
          ? _value.whatsUp
          : whatsUp // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as int,
      totalRatings: null == totalRatings
          ? _value.totalRatings
          : totalRatings // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductPlaceModelImplCopyWith<$Res>
    implements $ProductPlaceModelCopyWith<$Res> {
  factory _$$ProductPlaceModelImplCopyWith(_$ProductPlaceModelImpl value,
          $Res Function(_$ProductPlaceModelImpl) then) =
      __$$ProductPlaceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? name,
      String? img,
      String? phone,
      String? whatsUp,
      String? location,
      String? address,
      int rate,
      int totalRatings});
}

/// @nodoc
class __$$ProductPlaceModelImplCopyWithImpl<$Res>
    extends _$ProductPlaceModelCopyWithImpl<$Res, _$ProductPlaceModelImpl>
    implements _$$ProductPlaceModelImplCopyWith<$Res> {
  __$$ProductPlaceModelImplCopyWithImpl(_$ProductPlaceModelImpl _value,
      $Res Function(_$ProductPlaceModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? img = freezed,
    Object? phone = freezed,
    Object? whatsUp = freezed,
    Object? location = freezed,
    Object? address = freezed,
    Object? rate = null,
    Object? totalRatings = null,
  }) {
    return _then(_$ProductPlaceModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      whatsUp: freezed == whatsUp
          ? _value.whatsUp
          : whatsUp // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as int,
      totalRatings: null == totalRatings
          ? _value.totalRatings
          : totalRatings // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ProductPlaceModelImpl extends _ProductPlaceModel {
  const _$ProductPlaceModelImpl(
      {required this.id,
      this.name,
      this.img,
      this.phone,
      this.whatsUp,
      this.location,
      this.address,
      this.rate = 0,
      this.totalRatings = 0})
      : super._();

  factory _$ProductPlaceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductPlaceModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? name;
  @override
  final String? img;
  @override
  final String? phone;
  @override
  final String? whatsUp;
  @override
  final String? location;
  @override
  final String? address;
  @override
  @JsonKey()
  final int rate;
  @override
  @JsonKey()
  final int totalRatings;

  @override
  String toString() {
    return 'ProductPlaceModel(id: $id, name: $name, img: $img, phone: $phone, whatsUp: $whatsUp, location: $location, address: $address, rate: $rate, totalRatings: $totalRatings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductPlaceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.img, img) || other.img == img) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.whatsUp, whatsUp) || other.whatsUp == whatsUp) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.totalRatings, totalRatings) ||
                other.totalRatings == totalRatings));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, img, phone, whatsUp,
      location, address, rate, totalRatings);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductPlaceModelImplCopyWith<_$ProductPlaceModelImpl> get copyWith =>
      __$$ProductPlaceModelImplCopyWithImpl<_$ProductPlaceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductPlaceModelImplToJson(
      this,
    );
  }
}

abstract class _ProductPlaceModel extends ProductPlaceModel {
  const factory _ProductPlaceModel(
      {required final int id,
      final String? name,
      final String? img,
      final String? phone,
      final String? whatsUp,
      final String? location,
      final String? address,
      final int rate,
      final int totalRatings}) = _$ProductPlaceModelImpl;
  const _ProductPlaceModel._() : super._();

  factory _ProductPlaceModel.fromJson(Map<String, dynamic> json) =
      _$ProductPlaceModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get name;
  @override
  String? get img;
  @override
  String? get phone;
  @override
  String? get whatsUp;
  @override
  String? get location;
  @override
  String? get address;
  @override
  int get rate;
  @override
  int get totalRatings;
  @override
  @JsonKey(ignore: true)
  _$$ProductPlaceModelImplCopyWith<_$ProductPlaceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductUserModel _$ProductUserModelFromJson(Map<String, dynamic> json) {
  return _ProductUserModel.fromJson(json);
}

/// @nodoc
mixin _$ProductUserModel {
  String get id => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String get imgProfile => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductUserModelCopyWith<ProductUserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductUserModelCopyWith<$Res> {
  factory $ProductUserModelCopyWith(
          ProductUserModel value, $Res Function(ProductUserModel) then) =
      _$ProductUserModelCopyWithImpl<$Res, ProductUserModel>;
  @useResult
  $Res call(
      {String id,
      String userName,
      String email,
      String phone,
      String imgProfile});
}

/// @nodoc
class _$ProductUserModelCopyWithImpl<$Res, $Val extends ProductUserModel>
    implements $ProductUserModelCopyWith<$Res> {
  _$ProductUserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userName = null,
    Object? email = null,
    Object? phone = null,
    Object? imgProfile = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      imgProfile: null == imgProfile
          ? _value.imgProfile
          : imgProfile // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductUserModelImplCopyWith<$Res>
    implements $ProductUserModelCopyWith<$Res> {
  factory _$$ProductUserModelImplCopyWith(_$ProductUserModelImpl value,
          $Res Function(_$ProductUserModelImpl) then) =
      __$$ProductUserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userName,
      String email,
      String phone,
      String imgProfile});
}

/// @nodoc
class __$$ProductUserModelImplCopyWithImpl<$Res>
    extends _$ProductUserModelCopyWithImpl<$Res, _$ProductUserModelImpl>
    implements _$$ProductUserModelImplCopyWith<$Res> {
  __$$ProductUserModelImplCopyWithImpl(_$ProductUserModelImpl _value,
      $Res Function(_$ProductUserModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userName = null,
    Object? email = null,
    Object? phone = null,
    Object? imgProfile = null,
  }) {
    return _then(_$ProductUserModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      imgProfile: null == imgProfile
          ? _value.imgProfile
          : imgProfile // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ProductUserModelImpl extends _ProductUserModel {
  const _$ProductUserModelImpl(
      {required this.id,
      this.userName = "",
      this.email = "",
      this.phone = "",
      this.imgProfile = ""})
      : super._();

  factory _$ProductUserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductUserModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String userName;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String phone;
  @override
  @JsonKey()
  final String imgProfile;

  @override
  String toString() {
    return 'ProductUserModel(id: $id, userName: $userName, email: $email, phone: $phone, imgProfile: $imgProfile)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductUserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.imgProfile, imgProfile) ||
                other.imgProfile == imgProfile));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, userName, email, phone, imgProfile);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductUserModelImplCopyWith<_$ProductUserModelImpl> get copyWith =>
      __$$ProductUserModelImplCopyWithImpl<_$ProductUserModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductUserModelImplToJson(
      this,
    );
  }
}

abstract class _ProductUserModel extends ProductUserModel {
  const factory _ProductUserModel(
      {required final String id,
      final String userName,
      final String email,
      final String phone,
      final String imgProfile}) = _$ProductUserModelImpl;
  const _ProductUserModel._() : super._();

  factory _ProductUserModel.fromJson(Map<String, dynamic> json) =
      _$ProductUserModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userName;
  @override
  String get email;
  @override
  String get phone;
  @override
  String get imgProfile;
  @override
  @JsonKey(ignore: true)
  _$$ProductUserModelImplCopyWith<_$ProductUserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
