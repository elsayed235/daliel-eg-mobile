// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_comment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductCommentModel _$ProductCommentModelFromJson(Map<String, dynamic> json) {
  return _ProductCommentModel.fromJson(json);
}

/// @nodoc
mixin _$ProductCommentModel {
  String get id => throw _privateConstructorUsedError;
  String? get productId => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get userFullName => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  String? get createTime => throw _privateConstructorUsedError;
  String? get updateTime => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductCommentModelCopyWith<ProductCommentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCommentModelCopyWith<$Res> {
  factory $ProductCommentModelCopyWith(
          ProductCommentModel value, $Res Function(ProductCommentModel) then) =
      _$ProductCommentModelCopyWithImpl<$Res, ProductCommentModel>;
  @useResult
  $Res call(
      {String id,
      String? productId,
      String? userId,
      String? userFullName,
      String? comment,
      String? image,
      String? createTime,
      String? updateTime});
}

/// @nodoc
class _$ProductCommentModelCopyWithImpl<$Res, $Val extends ProductCommentModel>
    implements $ProductCommentModelCopyWith<$Res> {
  _$ProductCommentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = freezed,
    Object? userId = freezed,
    Object? userFullName = freezed,
    Object? comment = freezed,
    Object? image = freezed,
    Object? createTime = freezed,
    Object? updateTime = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      productId: freezed == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      userFullName: freezed == userFullName
          ? _value.userFullName
          : userFullName // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      createTime: freezed == createTime
          ? _value.createTime
          : createTime // ignore: cast_nullable_to_non_nullable
              as String?,
      updateTime: freezed == updateTime
          ? _value.updateTime
          : updateTime // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductCommentModelImplCopyWith<$Res>
    implements $ProductCommentModelCopyWith<$Res> {
  factory _$$ProductCommentModelImplCopyWith(_$ProductCommentModelImpl value,
          $Res Function(_$ProductCommentModelImpl) then) =
      __$$ProductCommentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? productId,
      String? userId,
      String? userFullName,
      String? comment,
      String? image,
      String? createTime,
      String? updateTime});
}

/// @nodoc
class __$$ProductCommentModelImplCopyWithImpl<$Res>
    extends _$ProductCommentModelCopyWithImpl<$Res, _$ProductCommentModelImpl>
    implements _$$ProductCommentModelImplCopyWith<$Res> {
  __$$ProductCommentModelImplCopyWithImpl(_$ProductCommentModelImpl _value,
      $Res Function(_$ProductCommentModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = freezed,
    Object? userId = freezed,
    Object? userFullName = freezed,
    Object? comment = freezed,
    Object? image = freezed,
    Object? createTime = freezed,
    Object? updateTime = freezed,
  }) {
    return _then(_$ProductCommentModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      productId: freezed == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      userFullName: freezed == userFullName
          ? _value.userFullName
          : userFullName // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      createTime: freezed == createTime
          ? _value.createTime
          : createTime // ignore: cast_nullable_to_non_nullable
              as String?,
      updateTime: freezed == updateTime
          ? _value.updateTime
          : updateTime // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ProductCommentModelImpl extends _ProductCommentModel {
  const _$ProductCommentModelImpl(
      {required this.id,
      this.productId,
      this.userId,
      this.userFullName,
      this.comment,
      this.image,
      this.createTime,
      this.updateTime})
      : super._();

  factory _$ProductCommentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductCommentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? productId;
  @override
  final String? userId;
  @override
  final String? userFullName;
  @override
  final String? comment;
  @override
  final String? image;
  @override
  final String? createTime;
  @override
  final String? updateTime;

  @override
  String toString() {
    return 'ProductCommentModel(id: $id, productId: $productId, userId: $userId, userFullName: $userFullName, comment: $comment, image: $image, createTime: $createTime, updateTime: $updateTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductCommentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userFullName, userFullName) ||
                other.userFullName == userFullName) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.createTime, createTime) ||
                other.createTime == createTime) &&
            (identical(other.updateTime, updateTime) ||
                other.updateTime == updateTime));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, productId, userId,
      userFullName, comment, image, createTime, updateTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductCommentModelImplCopyWith<_$ProductCommentModelImpl> get copyWith =>
      __$$ProductCommentModelImplCopyWithImpl<_$ProductCommentModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductCommentModelImplToJson(
      this,
    );
  }
}

abstract class _ProductCommentModel extends ProductCommentModel {
  const factory _ProductCommentModel(
      {required final String id,
      final String? productId,
      final String? userId,
      final String? userFullName,
      final String? comment,
      final String? image,
      final String? createTime,
      final String? updateTime}) = _$ProductCommentModelImpl;
  const _ProductCommentModel._() : super._();

  factory _ProductCommentModel.fromJson(Map<String, dynamic> json) =
      _$ProductCommentModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get productId;
  @override
  String? get userId;
  @override
  String? get userFullName;
  @override
  String? get comment;
  @override
  String? get image;
  @override
  String? get createTime;
  @override
  String? get updateTime;
  @override
  @JsonKey(ignore: true)
  _$$ProductCommentModelImplCopyWith<_$ProductCommentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
