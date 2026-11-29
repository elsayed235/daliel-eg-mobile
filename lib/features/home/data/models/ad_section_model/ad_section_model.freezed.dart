// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ad_section_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdSectionModel _$AdSectionModelFromJson(Map<String, dynamic> json) {
  return _AdSectionModel.fromJson(json);
}

/// @nodoc
mixin _$AdSectionModel {
  /// `AdPlacements.main` / `department` / `secondary`.
  int get type => throw _privateConstructorUsedError;

  /// Optional heading above the slot; empty means artwork only.
  String get title => throw _privateConstructorUsedError;
  int get sortOrder => throw _privateConstructorUsedError;
  List<AdModel> get ads => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AdSectionModelCopyWith<AdSectionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdSectionModelCopyWith<$Res> {
  factory $AdSectionModelCopyWith(
          AdSectionModel value, $Res Function(AdSectionModel) then) =
      _$AdSectionModelCopyWithImpl<$Res, AdSectionModel>;
  @useResult
  $Res call({int type, String title, int sortOrder, List<AdModel> ads});
}

/// @nodoc
class _$AdSectionModelCopyWithImpl<$Res, $Val extends AdSectionModel>
    implements $AdSectionModelCopyWith<$Res> {
  _$AdSectionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? title = null,
    Object? sortOrder = null,
    Object? ads = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      ads: null == ads
          ? _value.ads
          : ads // ignore: cast_nullable_to_non_nullable
              as List<AdModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AdSectionModelImplCopyWith<$Res>
    implements $AdSectionModelCopyWith<$Res> {
  factory _$$AdSectionModelImplCopyWith(_$AdSectionModelImpl value,
          $Res Function(_$AdSectionModelImpl) then) =
      __$$AdSectionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int type, String title, int sortOrder, List<AdModel> ads});
}

/// @nodoc
class __$$AdSectionModelImplCopyWithImpl<$Res>
    extends _$AdSectionModelCopyWithImpl<$Res, _$AdSectionModelImpl>
    implements _$$AdSectionModelImplCopyWith<$Res> {
  __$$AdSectionModelImplCopyWithImpl(
      _$AdSectionModelImpl _value, $Res Function(_$AdSectionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? title = null,
    Object? sortOrder = null,
    Object? ads = null,
  }) {
    return _then(_$AdSectionModelImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      ads: null == ads
          ? _value._ads
          : ads // ignore: cast_nullable_to_non_nullable
              as List<AdModel>,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$AdSectionModelImpl extends _AdSectionModel {
  const _$AdSectionModelImpl(
      {this.type = AdPlacements.main,
      this.title = "",
      this.sortOrder = 0,
      final List<AdModel> ads = const []})
      : _ads = ads,
        super._();

  factory _$AdSectionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdSectionModelImplFromJson(json);

  /// `AdPlacements.main` / `department` / `secondary`.
  @override
  @JsonKey()
  final int type;

  /// Optional heading above the slot; empty means artwork only.
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final int sortOrder;
  final List<AdModel> _ads;
  @override
  @JsonKey()
  List<AdModel> get ads {
    if (_ads is EqualUnmodifiableListView) return _ads;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ads);
  }

  @override
  String toString() {
    return 'AdSectionModel(type: $type, title: $title, sortOrder: $sortOrder, ads: $ads)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdSectionModelImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            const DeepCollectionEquality().equals(other._ads, _ads));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, type, title, sortOrder,
      const DeepCollectionEquality().hash(_ads));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AdSectionModelImplCopyWith<_$AdSectionModelImpl> get copyWith =>
      __$$AdSectionModelImplCopyWithImpl<_$AdSectionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdSectionModelImplToJson(
      this,
    );
  }
}

abstract class _AdSectionModel extends AdSectionModel {
  const factory _AdSectionModel(
      {final int type,
      final String title,
      final int sortOrder,
      final List<AdModel> ads}) = _$AdSectionModelImpl;
  const _AdSectionModel._() : super._();

  factory _AdSectionModel.fromJson(Map<String, dynamic> json) =
      _$AdSectionModelImpl.fromJson;

  @override

  /// `AdPlacements.main` / `department` / `secondary`.
  int get type;
  @override

  /// Optional heading above the slot; empty means artwork only.
  String get title;
  @override
  int get sortOrder;
  @override
  List<AdModel> get ads;
  @override
  @JsonKey(ignore: true)
  _$$AdSectionModelImplCopyWith<_$AdSectionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
