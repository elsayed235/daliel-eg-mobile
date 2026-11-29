// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cat_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CatModel _$CatModelFromJson(Map<String, dynamic> json) {
  return _CatModel.fromJson(json);
}

/// @nodoc
mixin _$CatModel {
  int get id => throw _privateConstructorUsedError;
  int? get type => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get nameAr => throw _privateConstructorUsedError;
  String? get nameEn => throw _privateConstructorUsedError;

  /// Category artwork, always sent by the server (it falls back to its own
  /// default image when the admin uploaded nothing). This is what the UI
  /// draws — there is no local icon table keyed on the category name any
  /// more, so a new category looks right without an app release.
  String? get img => throw _privateConstructorUsedError;

  /// Soft background tint behind [img], as "#RRGGBB".
  String? get color => throw _privateConstructorUsedError;

  /// Display order set in the dashboard; the server already sorts by it.
  int get sortOrder => throw _privateConstructorUsedError;
  bool? get isFollow => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CatModelCopyWith<CatModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatModelCopyWith<$Res> {
  factory $CatModelCopyWith(CatModel value, $Res Function(CatModel) then) =
      _$CatModelCopyWithImpl<$Res, CatModel>;
  @useResult
  $Res call(
      {int id,
      int? type,
      String? name,
      String? nameAr,
      String? nameEn,
      String? img,
      String? color,
      int sortOrder,
      bool? isFollow});
}

/// @nodoc
class _$CatModelCopyWithImpl<$Res, $Val extends CatModel>
    implements $CatModelCopyWith<$Res> {
  _$CatModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = freezed,
    Object? name = freezed,
    Object? nameAr = freezed,
    Object? nameEn = freezed,
    Object? img = freezed,
    Object? color = freezed,
    Object? sortOrder = null,
    Object? isFollow = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      nameEn: freezed == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      isFollow: freezed == isFollow
          ? _value.isFollow
          : isFollow // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CatModelImplCopyWith<$Res>
    implements $CatModelCopyWith<$Res> {
  factory _$$CatModelImplCopyWith(
          _$CatModelImpl value, $Res Function(_$CatModelImpl) then) =
      __$$CatModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int? type,
      String? name,
      String? nameAr,
      String? nameEn,
      String? img,
      String? color,
      int sortOrder,
      bool? isFollow});
}

/// @nodoc
class __$$CatModelImplCopyWithImpl<$Res>
    extends _$CatModelCopyWithImpl<$Res, _$CatModelImpl>
    implements _$$CatModelImplCopyWith<$Res> {
  __$$CatModelImplCopyWithImpl(
      _$CatModelImpl _value, $Res Function(_$CatModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = freezed,
    Object? name = freezed,
    Object? nameAr = freezed,
    Object? nameEn = freezed,
    Object? img = freezed,
    Object? color = freezed,
    Object? sortOrder = null,
    Object? isFollow = freezed,
  }) {
    return _then(_$CatModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      nameEn: freezed == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      sortOrder: null == sortOrder
          ? _value.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      isFollow: freezed == isFollow
          ? _value.isFollow
          : isFollow // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$CatModelImpl extends _CatModel {
  const _$CatModelImpl(
      {required this.id,
      this.type,
      this.name,
      this.nameAr,
      this.nameEn,
      this.img,
      this.color,
      this.sortOrder = 0,
      this.isFollow})
      : super._();

  factory _$CatModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatModelImplFromJson(json);

  @override
  final int id;
  @override
  final int? type;
  @override
  final String? name;
  @override
  final String? nameAr;
  @override
  final String? nameEn;

  /// Category artwork, always sent by the server (it falls back to its own
  /// default image when the admin uploaded nothing). This is what the UI
  /// draws — there is no local icon table keyed on the category name any
  /// more, so a new category looks right without an app release.
  @override
  final String? img;

  /// Soft background tint behind [img], as "#RRGGBB".
  @override
  final String? color;

  /// Display order set in the dashboard; the server already sorts by it.
  @override
  @JsonKey()
  final int sortOrder;
  @override
  final bool? isFollow;

  @override
  String toString() {
    return 'CatModel(id: $id, type: $type, name: $name, nameAr: $nameAr, nameEn: $nameEn, img: $img, color: $color, sortOrder: $sortOrder, isFollow: $isFollow)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.nameAr, nameAr) || other.nameAr == nameAr) &&
            (identical(other.nameEn, nameEn) || other.nameEn == nameEn) &&
            (identical(other.img, img) || other.img == img) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.isFollow, isFollow) ||
                other.isFollow == isFollow));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, name, nameAr, nameEn,
      img, color, sortOrder, isFollow);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CatModelImplCopyWith<_$CatModelImpl> get copyWith =>
      __$$CatModelImplCopyWithImpl<_$CatModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CatModelImplToJson(
      this,
    );
  }
}

abstract class _CatModel extends CatModel {
  const factory _CatModel(
      {required final int id,
      final int? type,
      final String? name,
      final String? nameAr,
      final String? nameEn,
      final String? img,
      final String? color,
      final int sortOrder,
      final bool? isFollow}) = _$CatModelImpl;
  const _CatModel._() : super._();

  factory _CatModel.fromJson(Map<String, dynamic> json) =
      _$CatModelImpl.fromJson;

  @override
  int get id;
  @override
  int? get type;
  @override
  String? get name;
  @override
  String? get nameAr;
  @override
  String? get nameEn;
  @override

  /// Category artwork, always sent by the server (it falls back to its own
  /// default image when the admin uploaded nothing). This is what the UI
  /// draws — there is no local icon table keyed on the category name any
  /// more, so a new category looks right without an app release.
  String? get img;
  @override

  /// Soft background tint behind [img], as "#RRGGBB".
  String? get color;
  @override

  /// Display order set in the dashboard; the server already sorts by it.
  int get sortOrder;
  @override
  bool? get isFollow;
  @override
  @JsonKey(ignore: true)
  _$$CatModelImplCopyWith<_$CatModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
