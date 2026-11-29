// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlaceModel _$PlaceModelFromJson(Map<String, dynamic> json) {
  return _PlaceModel.fromJson(json);
}

/// @nodoc
mixin _$PlaceModel {
  int? get id => throw _privateConstructorUsedError;
  set id(int? value) => throw _privateConstructorUsedError;
  int? get subCatId => throw _privateConstructorUsedError;
  set subCatId(int? value) => throw _privateConstructorUsedError;
  String? get subCatName => throw _privateConstructorUsedError;
  set subCatName(String? value) => throw _privateConstructorUsedError;
  int? get catId => throw _privateConstructorUsedError;
  set catId(int? value) => throw _privateConstructorUsedError;
  String? get catName => throw _privateConstructorUsedError;
  set catName(String? value) => throw _privateConstructorUsedError;
  String? get shapChat => throw _privateConstructorUsedError;
  set shapChat(String? value) => throw _privateConstructorUsedError;
  String? get youtupe => throw _privateConstructorUsedError;
  set youtupe(String? value) => throw _privateConstructorUsedError;
  int? get governorateId => throw _privateConstructorUsedError;
  set governorateId(int? value) => throw _privateConstructorUsedError;
  String? get governorateName => throw _privateConstructorUsedError;
  set governorateName(String? value) => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  set name(String value) => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  set phone(String? value) => throw _privateConstructorUsedError;
  String? get img => throw _privateConstructorUsedError;
  set img(String? value) => throw _privateConstructorUsedError;
  String? get lat => throw _privateConstructorUsedError;
  set lat(String? value) => throw _privateConstructorUsedError;
  String? get lng => throw _privateConstructorUsedError;
  set lng(String? value) => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  set location(String? value) => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  set address(String? value) => throw _privateConstructorUsedError;
  String? get time => throw _privateConstructorUsedError;
  set time(String? value) => throw _privateConstructorUsedError;

  /// Structured opening hours from the dashboard. Empty when the place
  /// has not filled them in, in which case [isOpenNow] is null.
  List<WorkingHourModel> get workingHours => throw _privateConstructorUsedError;

  /// Structured opening hours from the dashboard. Empty when the place
  /// has not filled them in, in which case [isOpenNow] is null.
  set workingHours(List<WorkingHourModel> value) =>
      throw _privateConstructorUsedError;

  /// null means "we do not know", not "closed".
  bool? get isOpenNow => throw _privateConstructorUsedError;

  /// null means "we do not know", not "closed".
  set isOpenNow(bool? value) => throw _privateConstructorUsedError;
  bool? get isRate => throw _privateConstructorUsedError;
  set isRate(bool? value) => throw _privateConstructorUsedError;
  String? get whatsUp => throw _privateConstructorUsedError;
  set whatsUp(String? value) => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  set email(String? value) => throw _privateConstructorUsedError;
  String? get facebook => throw _privateConstructorUsedError;
  set facebook(String? value) => throw _privateConstructorUsedError;
  int? get rate => throw _privateConstructorUsedError;
  set rate(int? value) => throw _privateConstructorUsedError;
  String? get twitter => throw _privateConstructorUsedError;
  set twitter(String? value) => throw _privateConstructorUsedError;
  String? get instagram => throw _privateConstructorUsedError;
  set instagram(String? value) => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  set description(String? value) => throw _privateConstructorUsedError;

  /// Who owns the place. The API has always sent it; the model never
  /// parsed it, so the app could not tell an owner from a visitor.
  String? get userId => throw _privateConstructorUsedError;

  /// Who owns the place. The API has always sent it; the model never
  /// parsed it, so the app could not tell an owner from a visitor.
  set userId(String? value) => throw _privateConstructorUsedError;
  List<String>? get phoneNumbers => throw _privateConstructorUsedError;
  set phoneNumbers(List<String>? value) => throw _privateConstructorUsedError;
  bool get isFav => throw _privateConstructorUsedError;
  set isFav(bool value) => throw _privateConstructorUsedError;
  int get countView => throw _privateConstructorUsedError;
  set countView(int value) => throw _privateConstructorUsedError;
  int get totalRatings => throw _privateConstructorUsedError;
  set totalRatings(int value) => throw _privateConstructorUsedError;
  PlaceRatingModel? get starCounts => throw _privateConstructorUsedError;
  set starCounts(PlaceRatingModel? value) => throw _privateConstructorUsedError;
  num get distance => throw _privateConstructorUsedError;
  set distance(num value) => throw _privateConstructorUsedError;
  bool get isSpecial => throw _privateConstructorUsedError;
  set isSpecial(bool value) => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  set price(int value) => throw _privateConstructorUsedError;
  List<ImgModel>? get listImg => throw _privateConstructorUsedError;
  set listImg(List<ImgModel>? value) => throw _privateConstructorUsedError;
  List<CommentModel>? get listComment => throw _privateConstructorUsedError;
  set listComment(List<CommentModel>? value) =>
      throw _privateConstructorUsedError;
  bool get hasOrder => throw _privateConstructorUsedError;
  set hasOrder(bool value) => throw _privateConstructorUsedError;
  List<OfferModel>? get listOffer => throw _privateConstructorUsedError;
  set listOffer(List<OfferModel>? value) => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlaceModelCopyWith<PlaceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlaceModelCopyWith<$Res> {
  factory $PlaceModelCopyWith(
          PlaceModel value, $Res Function(PlaceModel) then) =
      _$PlaceModelCopyWithImpl<$Res, PlaceModel>;
  @useResult
  $Res call(
      {int? id,
      int? subCatId,
      String? subCatName,
      int? catId,
      String? catName,
      String? shapChat,
      String? youtupe,
      int? governorateId,
      String? governorateName,
      @JsonKey(defaultValue: "") String name,
      String? phone,
      String? img,
      String? lat,
      String? lng,
      String? location,
      String? address,
      String? time,
      List<WorkingHourModel> workingHours,
      bool? isOpenNow,
      bool? isRate,
      String? whatsUp,
      String? email,
      String? facebook,
      int? rate,
      String? twitter,
      String? instagram,
      String? description,
      String? userId,
      List<String>? phoneNumbers,
      bool isFav,
      int countView,
      int totalRatings,
      PlaceRatingModel? starCounts,
      num distance,
      bool isSpecial,
      int price,
      List<ImgModel>? listImg,
      List<CommentModel>? listComment,
      bool hasOrder,
      List<OfferModel>? listOffer});

  $PlaceRatingModelCopyWith<$Res>? get starCounts;
}

/// @nodoc
class _$PlaceModelCopyWithImpl<$Res, $Val extends PlaceModel>
    implements $PlaceModelCopyWith<$Res> {
  _$PlaceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? subCatId = freezed,
    Object? subCatName = freezed,
    Object? catId = freezed,
    Object? catName = freezed,
    Object? shapChat = freezed,
    Object? youtupe = freezed,
    Object? governorateId = freezed,
    Object? governorateName = freezed,
    Object? name = null,
    Object? phone = freezed,
    Object? img = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? location = freezed,
    Object? address = freezed,
    Object? time = freezed,
    Object? workingHours = null,
    Object? isOpenNow = freezed,
    Object? isRate = freezed,
    Object? whatsUp = freezed,
    Object? email = freezed,
    Object? facebook = freezed,
    Object? rate = freezed,
    Object? twitter = freezed,
    Object? instagram = freezed,
    Object? description = freezed,
    Object? userId = freezed,
    Object? phoneNumbers = freezed,
    Object? isFav = null,
    Object? countView = null,
    Object? totalRatings = null,
    Object? starCounts = freezed,
    Object? distance = null,
    Object? isSpecial = null,
    Object? price = null,
    Object? listImg = freezed,
    Object? listComment = freezed,
    Object? hasOrder = null,
    Object? listOffer = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      subCatId: freezed == subCatId
          ? _value.subCatId
          : subCatId // ignore: cast_nullable_to_non_nullable
              as int?,
      subCatName: freezed == subCatName
          ? _value.subCatName
          : subCatName // ignore: cast_nullable_to_non_nullable
              as String?,
      catId: freezed == catId
          ? _value.catId
          : catId // ignore: cast_nullable_to_non_nullable
              as int?,
      catName: freezed == catName
          ? _value.catName
          : catName // ignore: cast_nullable_to_non_nullable
              as String?,
      shapChat: freezed == shapChat
          ? _value.shapChat
          : shapChat // ignore: cast_nullable_to_non_nullable
              as String?,
      youtupe: freezed == youtupe
          ? _value.youtupe
          : youtupe // ignore: cast_nullable_to_non_nullable
              as String?,
      governorateId: freezed == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int?,
      governorateName: freezed == governorateName
          ? _value.governorateName
          : governorateName // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      time: freezed == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String?,
      workingHours: null == workingHours
          ? _value.workingHours
          : workingHours // ignore: cast_nullable_to_non_nullable
              as List<WorkingHourModel>,
      isOpenNow: freezed == isOpenNow
          ? _value.isOpenNow
          : isOpenNow // ignore: cast_nullable_to_non_nullable
              as bool?,
      isRate: freezed == isRate
          ? _value.isRate
          : isRate // ignore: cast_nullable_to_non_nullable
              as bool?,
      whatsUp: freezed == whatsUp
          ? _value.whatsUp
          : whatsUp // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      facebook: freezed == facebook
          ? _value.facebook
          : facebook // ignore: cast_nullable_to_non_nullable
              as String?,
      rate: freezed == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as int?,
      twitter: freezed == twitter
          ? _value.twitter
          : twitter // ignore: cast_nullable_to_non_nullable
              as String?,
      instagram: freezed == instagram
          ? _value.instagram
          : instagram // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumbers: freezed == phoneNumbers
          ? _value.phoneNumbers
          : phoneNumbers // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      isFav: null == isFav
          ? _value.isFav
          : isFav // ignore: cast_nullable_to_non_nullable
              as bool,
      countView: null == countView
          ? _value.countView
          : countView // ignore: cast_nullable_to_non_nullable
              as int,
      totalRatings: null == totalRatings
          ? _value.totalRatings
          : totalRatings // ignore: cast_nullable_to_non_nullable
              as int,
      starCounts: freezed == starCounts
          ? _value.starCounts
          : starCounts // ignore: cast_nullable_to_non_nullable
              as PlaceRatingModel?,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as num,
      isSpecial: null == isSpecial
          ? _value.isSpecial
          : isSpecial // ignore: cast_nullable_to_non_nullable
              as bool,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      listImg: freezed == listImg
          ? _value.listImg
          : listImg // ignore: cast_nullable_to_non_nullable
              as List<ImgModel>?,
      listComment: freezed == listComment
          ? _value.listComment
          : listComment // ignore: cast_nullable_to_non_nullable
              as List<CommentModel>?,
      hasOrder: null == hasOrder
          ? _value.hasOrder
          : hasOrder // ignore: cast_nullable_to_non_nullable
              as bool,
      listOffer: freezed == listOffer
          ? _value.listOffer
          : listOffer // ignore: cast_nullable_to_non_nullable
              as List<OfferModel>?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PlaceRatingModelCopyWith<$Res>? get starCounts {
    if (_value.starCounts == null) {
      return null;
    }

    return $PlaceRatingModelCopyWith<$Res>(_value.starCounts!, (value) {
      return _then(_value.copyWith(starCounts: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PlaceModelImplCopyWith<$Res>
    implements $PlaceModelCopyWith<$Res> {
  factory _$$PlaceModelImplCopyWith(
          _$PlaceModelImpl value, $Res Function(_$PlaceModelImpl) then) =
      __$$PlaceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id,
      int? subCatId,
      String? subCatName,
      int? catId,
      String? catName,
      String? shapChat,
      String? youtupe,
      int? governorateId,
      String? governorateName,
      @JsonKey(defaultValue: "") String name,
      String? phone,
      String? img,
      String? lat,
      String? lng,
      String? location,
      String? address,
      String? time,
      List<WorkingHourModel> workingHours,
      bool? isOpenNow,
      bool? isRate,
      String? whatsUp,
      String? email,
      String? facebook,
      int? rate,
      String? twitter,
      String? instagram,
      String? description,
      String? userId,
      List<String>? phoneNumbers,
      bool isFav,
      int countView,
      int totalRatings,
      PlaceRatingModel? starCounts,
      num distance,
      bool isSpecial,
      int price,
      List<ImgModel>? listImg,
      List<CommentModel>? listComment,
      bool hasOrder,
      List<OfferModel>? listOffer});

  @override
  $PlaceRatingModelCopyWith<$Res>? get starCounts;
}

/// @nodoc
class __$$PlaceModelImplCopyWithImpl<$Res>
    extends _$PlaceModelCopyWithImpl<$Res, _$PlaceModelImpl>
    implements _$$PlaceModelImplCopyWith<$Res> {
  __$$PlaceModelImplCopyWithImpl(
      _$PlaceModelImpl _value, $Res Function(_$PlaceModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? subCatId = freezed,
    Object? subCatName = freezed,
    Object? catId = freezed,
    Object? catName = freezed,
    Object? shapChat = freezed,
    Object? youtupe = freezed,
    Object? governorateId = freezed,
    Object? governorateName = freezed,
    Object? name = null,
    Object? phone = freezed,
    Object? img = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? location = freezed,
    Object? address = freezed,
    Object? time = freezed,
    Object? workingHours = null,
    Object? isOpenNow = freezed,
    Object? isRate = freezed,
    Object? whatsUp = freezed,
    Object? email = freezed,
    Object? facebook = freezed,
    Object? rate = freezed,
    Object? twitter = freezed,
    Object? instagram = freezed,
    Object? description = freezed,
    Object? userId = freezed,
    Object? phoneNumbers = freezed,
    Object? isFav = null,
    Object? countView = null,
    Object? totalRatings = null,
    Object? starCounts = freezed,
    Object? distance = null,
    Object? isSpecial = null,
    Object? price = null,
    Object? listImg = freezed,
    Object? listComment = freezed,
    Object? hasOrder = null,
    Object? listOffer = freezed,
  }) {
    return _then(_$PlaceModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      subCatId: freezed == subCatId
          ? _value.subCatId
          : subCatId // ignore: cast_nullable_to_non_nullable
              as int?,
      subCatName: freezed == subCatName
          ? _value.subCatName
          : subCatName // ignore: cast_nullable_to_non_nullable
              as String?,
      catId: freezed == catId
          ? _value.catId
          : catId // ignore: cast_nullable_to_non_nullable
              as int?,
      catName: freezed == catName
          ? _value.catName
          : catName // ignore: cast_nullable_to_non_nullable
              as String?,
      shapChat: freezed == shapChat
          ? _value.shapChat
          : shapChat // ignore: cast_nullable_to_non_nullable
              as String?,
      youtupe: freezed == youtupe
          ? _value.youtupe
          : youtupe // ignore: cast_nullable_to_non_nullable
              as String?,
      governorateId: freezed == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int?,
      governorateName: freezed == governorateName
          ? _value.governorateName
          : governorateName // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      time: freezed == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String?,
      workingHours: null == workingHours
          ? _value.workingHours
          : workingHours // ignore: cast_nullable_to_non_nullable
              as List<WorkingHourModel>,
      isOpenNow: freezed == isOpenNow
          ? _value.isOpenNow
          : isOpenNow // ignore: cast_nullable_to_non_nullable
              as bool?,
      isRate: freezed == isRate
          ? _value.isRate
          : isRate // ignore: cast_nullable_to_non_nullable
              as bool?,
      whatsUp: freezed == whatsUp
          ? _value.whatsUp
          : whatsUp // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      facebook: freezed == facebook
          ? _value.facebook
          : facebook // ignore: cast_nullable_to_non_nullable
              as String?,
      rate: freezed == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as int?,
      twitter: freezed == twitter
          ? _value.twitter
          : twitter // ignore: cast_nullable_to_non_nullable
              as String?,
      instagram: freezed == instagram
          ? _value.instagram
          : instagram // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumbers: freezed == phoneNumbers
          ? _value.phoneNumbers
          : phoneNumbers // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      isFav: null == isFav
          ? _value.isFav
          : isFav // ignore: cast_nullable_to_non_nullable
              as bool,
      countView: null == countView
          ? _value.countView
          : countView // ignore: cast_nullable_to_non_nullable
              as int,
      totalRatings: null == totalRatings
          ? _value.totalRatings
          : totalRatings // ignore: cast_nullable_to_non_nullable
              as int,
      starCounts: freezed == starCounts
          ? _value.starCounts
          : starCounts // ignore: cast_nullable_to_non_nullable
              as PlaceRatingModel?,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as num,
      isSpecial: null == isSpecial
          ? _value.isSpecial
          : isSpecial // ignore: cast_nullable_to_non_nullable
              as bool,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      listImg: freezed == listImg
          ? _value.listImg
          : listImg // ignore: cast_nullable_to_non_nullable
              as List<ImgModel>?,
      listComment: freezed == listComment
          ? _value.listComment
          : listComment // ignore: cast_nullable_to_non_nullable
              as List<CommentModel>?,
      hasOrder: null == hasOrder
          ? _value.hasOrder
          : hasOrder // ignore: cast_nullable_to_non_nullable
              as bool,
      listOffer: freezed == listOffer
          ? _value.listOffer
          : listOffer // ignore: cast_nullable_to_non_nullable
              as List<OfferModel>?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$PlaceModelImpl extends _PlaceModel {
  _$PlaceModelImpl(
      {this.id,
      this.subCatId,
      this.subCatName,
      this.catId,
      this.catName,
      this.shapChat,
      this.youtupe,
      this.governorateId,
      this.governorateName,
      @JsonKey(defaultValue: "") required this.name,
      this.phone,
      this.img,
      this.lat,
      this.lng,
      this.location,
      this.address,
      this.time,
      this.workingHours = const <WorkingHourModel>[],
      this.isOpenNow,
      this.isRate,
      this.whatsUp,
      this.email,
      this.facebook,
      this.rate,
      this.twitter,
      this.instagram,
      this.description,
      this.userId,
      this.phoneNumbers,
      required this.isFav,
      required this.countView,
      required this.totalRatings,
      this.starCounts,
      required this.distance,
      required this.isSpecial,
      required this.price,
      this.listImg,
      this.listComment,
      this.hasOrder = false,
      this.listOffer})
      : super._();

  factory _$PlaceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlaceModelImplFromJson(json);

  @override
  int? id;
  @override
  int? subCatId;
  @override
  String? subCatName;
  @override
  int? catId;
  @override
  String? catName;
  @override
  String? shapChat;
  @override
  String? youtupe;
  @override
  int? governorateId;
  @override
  String? governorateName;
  @override
  @JsonKey(defaultValue: "")
  String name;
  @override
  String? phone;
  @override
  String? img;
  @override
  String? lat;
  @override
  String? lng;
  @override
  String? location;
  @override
  String? address;
  @override
  String? time;

  /// Structured opening hours from the dashboard. Empty when the place
  /// has not filled them in, in which case [isOpenNow] is null.
  @override
  @JsonKey()
  List<WorkingHourModel> workingHours;

  /// null means "we do not know", not "closed".
  @override
  bool? isOpenNow;
  @override
  bool? isRate;
  @override
  String? whatsUp;
  @override
  String? email;
  @override
  String? facebook;
  @override
  int? rate;
  @override
  String? twitter;
  @override
  String? instagram;
  @override
  String? description;

  /// Who owns the place. The API has always sent it; the model never
  /// parsed it, so the app could not tell an owner from a visitor.
  @override
  String? userId;
  @override
  List<String>? phoneNumbers;
  @override
  bool isFav;
  @override
  int countView;
  @override
  int totalRatings;
  @override
  PlaceRatingModel? starCounts;
  @override
  num distance;
  @override
  bool isSpecial;
  @override
  int price;
  @override
  List<ImgModel>? listImg;
  @override
  List<CommentModel>? listComment;
  @override
  @JsonKey()
  bool hasOrder;
  @override
  List<OfferModel>? listOffer;

  @override
  String toString() {
    return 'PlaceModel(id: $id, subCatId: $subCatId, subCatName: $subCatName, catId: $catId, catName: $catName, shapChat: $shapChat, youtupe: $youtupe, governorateId: $governorateId, governorateName: $governorateName, name: $name, phone: $phone, img: $img, lat: $lat, lng: $lng, location: $location, address: $address, time: $time, workingHours: $workingHours, isOpenNow: $isOpenNow, isRate: $isRate, whatsUp: $whatsUp, email: $email, facebook: $facebook, rate: $rate, twitter: $twitter, instagram: $instagram, description: $description, userId: $userId, phoneNumbers: $phoneNumbers, isFav: $isFav, countView: $countView, totalRatings: $totalRatings, starCounts: $starCounts, distance: $distance, isSpecial: $isSpecial, price: $price, listImg: $listImg, listComment: $listComment, hasOrder: $hasOrder, listOffer: $listOffer)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlaceModelImplCopyWith<_$PlaceModelImpl> get copyWith =>
      __$$PlaceModelImplCopyWithImpl<_$PlaceModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlaceModelImplToJson(
      this,
    );
  }
}

abstract class _PlaceModel extends PlaceModel {
  factory _PlaceModel(
      {int? id,
      int? subCatId,
      String? subCatName,
      int? catId,
      String? catName,
      String? shapChat,
      String? youtupe,
      int? governorateId,
      String? governorateName,
      @JsonKey(defaultValue: "") required String name,
      String? phone,
      String? img,
      String? lat,
      String? lng,
      String? location,
      String? address,
      String? time,
      List<WorkingHourModel> workingHours,
      bool? isOpenNow,
      bool? isRate,
      String? whatsUp,
      String? email,
      String? facebook,
      int? rate,
      String? twitter,
      String? instagram,
      String? description,
      String? userId,
      List<String>? phoneNumbers,
      required bool isFav,
      required int countView,
      required int totalRatings,
      PlaceRatingModel? starCounts,
      required num distance,
      required bool isSpecial,
      required int price,
      List<ImgModel>? listImg,
      List<CommentModel>? listComment,
      bool hasOrder,
      List<OfferModel>? listOffer}) = _$PlaceModelImpl;
  _PlaceModel._() : super._();

  factory _PlaceModel.fromJson(Map<String, dynamic> json) =
      _$PlaceModelImpl.fromJson;

  @override
  int? get id;
  set id(int? value);
  @override
  int? get subCatId;
  set subCatId(int? value);
  @override
  String? get subCatName;
  set subCatName(String? value);
  @override
  int? get catId;
  set catId(int? value);
  @override
  String? get catName;
  set catName(String? value);
  @override
  String? get shapChat;
  set shapChat(String? value);
  @override
  String? get youtupe;
  set youtupe(String? value);
  @override
  int? get governorateId;
  set governorateId(int? value);
  @override
  String? get governorateName;
  set governorateName(String? value);
  @override
  @JsonKey(defaultValue: "")
  String get name;
  @JsonKey(defaultValue: "")
  set name(String value);
  @override
  String? get phone;
  set phone(String? value);
  @override
  String? get img;
  set img(String? value);
  @override
  String? get lat;
  set lat(String? value);
  @override
  String? get lng;
  set lng(String? value);
  @override
  String? get location;
  set location(String? value);
  @override
  String? get address;
  set address(String? value);
  @override
  String? get time;
  set time(String? value);
  @override

  /// Structured opening hours from the dashboard. Empty when the place
  /// has not filled them in, in which case [isOpenNow] is null.
  List<WorkingHourModel> get workingHours;

  /// Structured opening hours from the dashboard. Empty when the place
  /// has not filled them in, in which case [isOpenNow] is null.
  set workingHours(List<WorkingHourModel> value);
  @override

  /// null means "we do not know", not "closed".
  bool? get isOpenNow;

  /// null means "we do not know", not "closed".
  set isOpenNow(bool? value);
  @override
  bool? get isRate;
  set isRate(bool? value);
  @override
  String? get whatsUp;
  set whatsUp(String? value);
  @override
  String? get email;
  set email(String? value);
  @override
  String? get facebook;
  set facebook(String? value);
  @override
  int? get rate;
  set rate(int? value);
  @override
  String? get twitter;
  set twitter(String? value);
  @override
  String? get instagram;
  set instagram(String? value);
  @override
  String? get description;
  set description(String? value);
  @override

  /// Who owns the place. The API has always sent it; the model never
  /// parsed it, so the app could not tell an owner from a visitor.
  String? get userId;

  /// Who owns the place. The API has always sent it; the model never
  /// parsed it, so the app could not tell an owner from a visitor.
  set userId(String? value);
  @override
  List<String>? get phoneNumbers;
  set phoneNumbers(List<String>? value);
  @override
  bool get isFav;
  set isFav(bool value);
  @override
  int get countView;
  set countView(int value);
  @override
  int get totalRatings;
  set totalRatings(int value);
  @override
  PlaceRatingModel? get starCounts;
  set starCounts(PlaceRatingModel? value);
  @override
  num get distance;
  set distance(num value);
  @override
  bool get isSpecial;
  set isSpecial(bool value);
  @override
  int get price;
  set price(int value);
  @override
  List<ImgModel>? get listImg;
  set listImg(List<ImgModel>? value);
  @override
  List<CommentModel>? get listComment;
  set listComment(List<CommentModel>? value);
  @override
  bool get hasOrder;
  set hasOrder(bool value);
  @override
  List<OfferModel>? get listOffer;
  set listOffer(List<OfferModel>? value);
  @override
  @JsonKey(ignore: true)
  _$$PlaceModelImplCopyWith<_$PlaceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
