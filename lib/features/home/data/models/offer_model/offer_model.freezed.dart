// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OfferModel _$OfferModelFromJson(Map<String, dynamic> json) {
  return _OfferModel.fromJson(json);
}

/// @nodoc
mixin _$OfferModel {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get img => throw _privateConstructorUsedError;
  set img(String value) => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  set title(String? value) => throw _privateConstructorUsedError;
  String? get period => throw _privateConstructorUsedError;
  set period(String? value) => throw _privateConstructorUsedError;
  String? get placeName => throw _privateConstructorUsedError;
  set placeName(String? value) => throw _privateConstructorUsedError;
  String? get catName => throw _privateConstructorUsedError;
  set catName(String? value) => throw _privateConstructorUsedError;
  int? get placeId => throw _privateConstructorUsedError;
  set placeId(int? value) => throw _privateConstructorUsedError;
  PlaceModel? get placeInfo => throw _privateConstructorUsedError;
  set placeInfo(PlaceModel? value) => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OfferModelCopyWith<OfferModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfferModelCopyWith<$Res> {
  factory $OfferModelCopyWith(
          OfferModel value, $Res Function(OfferModel) then) =
      _$OfferModelCopyWithImpl<$Res, OfferModel>;
  @useResult
  $Res call(
      {int id,
      String img,
      String? title,
      String? period,
      String? placeName,
      String? catName,
      int? placeId,
      PlaceModel? placeInfo});

  $PlaceModelCopyWith<$Res>? get placeInfo;
}

/// @nodoc
class _$OfferModelCopyWithImpl<$Res, $Val extends OfferModel>
    implements $OfferModelCopyWith<$Res> {
  _$OfferModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? img = null,
    Object? title = freezed,
    Object? period = freezed,
    Object? placeName = freezed,
    Object? catName = freezed,
    Object? placeId = freezed,
    Object? placeInfo = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      img: null == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      period: freezed == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
              as String?,
      placeName: freezed == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
              as String?,
      catName: freezed == catName
          ? _value.catName
          : catName // ignore: cast_nullable_to_non_nullable
              as String?,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
      placeInfo: freezed == placeInfo
          ? _value.placeInfo
          : placeInfo // ignore: cast_nullable_to_non_nullable
              as PlaceModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PlaceModelCopyWith<$Res>? get placeInfo {
    if (_value.placeInfo == null) {
      return null;
    }

    return $PlaceModelCopyWith<$Res>(_value.placeInfo!, (value) {
      return _then(_value.copyWith(placeInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OfferModelImplCopyWith<$Res>
    implements $OfferModelCopyWith<$Res> {
  factory _$$OfferModelImplCopyWith(
          _$OfferModelImpl value, $Res Function(_$OfferModelImpl) then) =
      __$$OfferModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String img,
      String? title,
      String? period,
      String? placeName,
      String? catName,
      int? placeId,
      PlaceModel? placeInfo});

  @override
  $PlaceModelCopyWith<$Res>? get placeInfo;
}

/// @nodoc
class __$$OfferModelImplCopyWithImpl<$Res>
    extends _$OfferModelCopyWithImpl<$Res, _$OfferModelImpl>
    implements _$$OfferModelImplCopyWith<$Res> {
  __$$OfferModelImplCopyWithImpl(
      _$OfferModelImpl _value, $Res Function(_$OfferModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? img = null,
    Object? title = freezed,
    Object? period = freezed,
    Object? placeName = freezed,
    Object? catName = freezed,
    Object? placeId = freezed,
    Object? placeInfo = freezed,
  }) {
    return _then(_$OfferModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      img: null == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      period: freezed == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
              as String?,
      placeName: freezed == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
              as String?,
      catName: freezed == catName
          ? _value.catName
          : catName // ignore: cast_nullable_to_non_nullable
              as String?,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
      placeInfo: freezed == placeInfo
          ? _value.placeInfo
          : placeInfo // ignore: cast_nullable_to_non_nullable
              as PlaceModel?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$OfferModelImpl extends _OfferModel {
  _$OfferModelImpl(
      {required this.id,
      required this.img,
      this.title,
      this.period,
      this.placeName,
      this.catName,
      this.placeId,
      this.placeInfo})
      : super._();

  factory _$OfferModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfferModelImplFromJson(json);

  @override
  int id;
  @override
  String img;
  @override
  String? title;
  @override
  String? period;
  @override
  String? placeName;
  @override
  String? catName;
  @override
  int? placeId;
  @override
  PlaceModel? placeInfo;

  @override
  String toString() {
    return 'OfferModel(id: $id, img: $img, title: $title, period: $period, placeName: $placeName, catName: $catName, placeId: $placeId, placeInfo: $placeInfo)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OfferModelImplCopyWith<_$OfferModelImpl> get copyWith =>
      __$$OfferModelImplCopyWithImpl<_$OfferModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OfferModelImplToJson(
      this,
    );
  }
}

abstract class _OfferModel extends OfferModel {
  factory _OfferModel(
      {required int id,
      required String img,
      String? title,
      String? period,
      String? placeName,
      String? catName,
      int? placeId,
      PlaceModel? placeInfo}) = _$OfferModelImpl;
  _OfferModel._() : super._();

  factory _OfferModel.fromJson(Map<String, dynamic> json) =
      _$OfferModelImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get img;
  set img(String value);
  @override
  String? get title;
  set title(String? value);
  @override
  String? get period;
  set period(String? value);
  @override
  String? get placeName;
  set placeName(String? value);
  @override
  String? get catName;
  set catName(String? value);
  @override
  int? get placeId;
  set placeId(int? value);
  @override
  PlaceModel? get placeInfo;
  set placeInfo(PlaceModel? value);
  @override
  @JsonKey(ignore: true)
  _$$OfferModelImplCopyWith<_$OfferModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
