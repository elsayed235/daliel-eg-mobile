// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommentModel _$CommentModelFromJson(Map<String, dynamic> json) {
  return _CommentModel.fromJson(json);
}

/// @nodoc
mixin _$CommentModel {
  int get id => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  String? get userName => throw _privateConstructorUsedError;
  int? get placeId => throw _privateConstructorUsedError;
  String? get placeName => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  String? get img => throw _privateConstructorUsedError;
  int? get rate => throw _privateConstructorUsedError;

  /// The place owner's answer to this review, when they replied.
  String? get ownerReply => throw _privateConstructorUsedError;
  String? get ownerReplyAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentModelCopyWith<CommentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentModelCopyWith<$Res> {
  factory $CommentModelCopyWith(
          CommentModel value, $Res Function(CommentModel) then) =
      _$CommentModelCopyWithImpl<$Res, CommentModel>;
  @useResult
  $Res call(
      {int id,
      String date,
      String? userName,
      int? placeId,
      String? placeName,
      String? comment,
      String? img,
      int? rate,
      String? ownerReply,
      String? ownerReplyAt});
}

/// @nodoc
class _$CommentModelCopyWithImpl<$Res, $Val extends CommentModel>
    implements $CommentModelCopyWith<$Res> {
  _$CommentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? userName = freezed,
    Object? placeId = freezed,
    Object? placeName = freezed,
    Object? comment = freezed,
    Object? img = freezed,
    Object? rate = freezed,
    Object? ownerReply = freezed,
    Object? ownerReplyAt = freezed,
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
      userName: freezed == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
      placeName: freezed == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      rate: freezed == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as int?,
      ownerReply: freezed == ownerReply
          ? _value.ownerReply
          : ownerReply // ignore: cast_nullable_to_non_nullable
              as String?,
      ownerReplyAt: freezed == ownerReplyAt
          ? _value.ownerReplyAt
          : ownerReplyAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentModelImplCopyWith<$Res>
    implements $CommentModelCopyWith<$Res> {
  factory _$$CommentModelImplCopyWith(
          _$CommentModelImpl value, $Res Function(_$CommentModelImpl) then) =
      __$$CommentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String date,
      String? userName,
      int? placeId,
      String? placeName,
      String? comment,
      String? img,
      int? rate,
      String? ownerReply,
      String? ownerReplyAt});
}

/// @nodoc
class __$$CommentModelImplCopyWithImpl<$Res>
    extends _$CommentModelCopyWithImpl<$Res, _$CommentModelImpl>
    implements _$$CommentModelImplCopyWith<$Res> {
  __$$CommentModelImplCopyWithImpl(
      _$CommentModelImpl _value, $Res Function(_$CommentModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? userName = freezed,
    Object? placeId = freezed,
    Object? placeName = freezed,
    Object? comment = freezed,
    Object? img = freezed,
    Object? rate = freezed,
    Object? ownerReply = freezed,
    Object? ownerReplyAt = freezed,
  }) {
    return _then(_$CommentModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      userName: freezed == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
      placeName: freezed == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      rate: freezed == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as int?,
      ownerReply: freezed == ownerReply
          ? _value.ownerReply
          : ownerReply // ignore: cast_nullable_to_non_nullable
              as String?,
      ownerReplyAt: freezed == ownerReplyAt
          ? _value.ownerReplyAt
          : ownerReplyAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$CommentModelImpl extends _CommentModel {
  const _$CommentModelImpl(
      {required this.id,
      required this.date,
      this.userName,
      this.placeId,
      this.placeName,
      this.comment,
      this.img,
      this.rate,
      this.ownerReply,
      this.ownerReplyAt})
      : super._();

  factory _$CommentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentModelImplFromJson(json);

  @override
  final int id;
  @override
  final String date;
  @override
  final String? userName;
  @override
  final int? placeId;
  @override
  final String? placeName;
  @override
  final String? comment;
  @override
  final String? img;
  @override
  final int? rate;

  /// The place owner's answer to this review, when they replied.
  @override
  final String? ownerReply;
  @override
  final String? ownerReplyAt;

  @override
  String toString() {
    return 'CommentModel(id: $id, date: $date, userName: $userName, placeId: $placeId, placeName: $placeName, comment: $comment, img: $img, rate: $rate, ownerReply: $ownerReply, ownerReplyAt: $ownerReplyAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.placeName, placeName) ||
                other.placeName == placeName) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.img, img) || other.img == img) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.ownerReply, ownerReply) ||
                other.ownerReply == ownerReply) &&
            (identical(other.ownerReplyAt, ownerReplyAt) ||
                other.ownerReplyAt == ownerReplyAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, date, userName, placeId,
      placeName, comment, img, rate, ownerReply, ownerReplyAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentModelImplCopyWith<_$CommentModelImpl> get copyWith =>
      __$$CommentModelImplCopyWithImpl<_$CommentModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentModelImplToJson(
      this,
    );
  }
}

abstract class _CommentModel extends CommentModel {
  const factory _CommentModel(
      {required final int id,
      required final String date,
      final String? userName,
      final int? placeId,
      final String? placeName,
      final String? comment,
      final String? img,
      final int? rate,
      final String? ownerReply,
      final String? ownerReplyAt}) = _$CommentModelImpl;
  const _CommentModel._() : super._();

  factory _CommentModel.fromJson(Map<String, dynamic> json) =
      _$CommentModelImpl.fromJson;

  @override
  int get id;
  @override
  String get date;
  @override
  String? get userName;
  @override
  int? get placeId;
  @override
  String? get placeName;
  @override
  String? get comment;
  @override
  String? get img;
  @override
  int? get rate;
  @override

  /// The place owner's answer to this review, when they replied.
  String? get ownerReply;
  @override
  String? get ownerReplyAt;
  @override
  @JsonKey(ignore: true)
  _$$CommentModelImplCopyWith<_$CommentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
