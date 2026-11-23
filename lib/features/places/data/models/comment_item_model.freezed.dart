// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommentItemModel _$CommentItemModelFromJson(Map<String, dynamic> json) {
  return _CommentItemModel.fromJson(json);
}

/// @nodoc
mixin _$CommentItemModel {
  int get id => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  int get placeId => throw _privateConstructorUsedError;
  String get placeName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentItemModelCopyWith<CommentItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentItemModelCopyWith<$Res> {
  factory $CommentItemModelCopyWith(
          CommentItemModel value, $Res Function(CommentItemModel) then) =
      _$CommentItemModelCopyWithImpl<$Res, CommentItemModel>;
  @useResult
  $Res call(
      {int id, String date, String comment, int placeId, String placeName});
}

/// @nodoc
class _$CommentItemModelCopyWithImpl<$Res, $Val extends CommentItemModel>
    implements $CommentItemModelCopyWith<$Res> {
  _$CommentItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? comment = null,
    Object? placeId = null,
    Object? placeName = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      comment: null == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String,
      placeId: null == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int,
      placeName: null == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentItemModelImplCopyWith<$Res>
    implements $CommentItemModelCopyWith<$Res> {
  factory _$$CommentItemModelImplCopyWith(_$CommentItemModelImpl value,
          $Res Function(_$CommentItemModelImpl) then) =
      __$$CommentItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id, String date, String comment, int placeId, String placeName});
}

/// @nodoc
class __$$CommentItemModelImplCopyWithImpl<$Res>
    extends _$CommentItemModelCopyWithImpl<$Res, _$CommentItemModelImpl>
    implements _$$CommentItemModelImplCopyWith<$Res> {
  __$$CommentItemModelImplCopyWithImpl(_$CommentItemModelImpl _value,
      $Res Function(_$CommentItemModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? comment = null,
    Object? placeId = null,
    Object? placeName = null,
  }) {
    return _then(_$CommentItemModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      comment: null == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String,
      placeId: null == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int,
      placeName: null == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$CommentItemModelImpl extends _CommentItemModel {
  _$CommentItemModelImpl(
      {required this.id,
      required this.date,
      required this.comment,
      required this.placeId,
      required this.placeName})
      : super._();

  factory _$CommentItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentItemModelImplFromJson(json);

  @override
  final int id;
  @override
  final String date;
  @override
  final String comment;
  @override
  final int placeId;
  @override
  final String placeName;

  @override
  String toString() {
    return 'CommentItemModel(id: $id, date: $date, comment: $comment, placeId: $placeId, placeName: $placeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.placeName, placeName) ||
                other.placeName == placeName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, date, comment, placeId, placeName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentItemModelImplCopyWith<_$CommentItemModelImpl> get copyWith =>
      __$$CommentItemModelImplCopyWithImpl<_$CommentItemModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentItemModelImplToJson(
      this,
    );
  }
}

abstract class _CommentItemModel extends CommentItemModel {
  factory _CommentItemModel(
      {required final int id,
      required final String date,
      required final String comment,
      required final int placeId,
      required final String placeName}) = _$CommentItemModelImpl;
  _CommentItemModel._() : super._();

  factory _CommentItemModel.fromJson(Map<String, dynamic> json) =
      _$CommentItemModelImpl.fromJson;

  @override
  int get id;
  @override
  String get date;
  @override
  String get comment;
  @override
  int get placeId;
  @override
  String get placeName;
  @override
  @JsonKey(ignore: true)
  _$$CommentItemModelImplCopyWith<_$CommentItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
