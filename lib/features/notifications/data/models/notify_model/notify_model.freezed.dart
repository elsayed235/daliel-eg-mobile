// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notify_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NotifyModel _$NotifyModelFromJson(Map<String, dynamic> json) {
  return _NotifyModel.fromJson(json);
}

/// @nodoc
mixin _$NotifyModel {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  String get fkUser => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  set fkUser(String value) => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  String get text => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  set text(String value) => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  String get date => throw _privateConstructorUsedError;
  @JsonKey(defaultValue: "")
  set date(String value) => throw _privateConstructorUsedError;
  bool get isRead => throw _privateConstructorUsedError;
  set isRead(bool value) => throw _privateConstructorUsedError;

  /// Delivery channel on the server (`NotificationType`: FCM / Email / SMS),
  /// not a deep-link kind — what to open comes from the ids below.
  int get type => throw _privateConstructorUsedError;

  /// Delivery channel on the server (`NotificationType`: FCM / Email / SMS),
  /// not a deep-link kind — what to open comes from the ids below.
  set type(int value) => throw _privateConstructorUsedError;

  /// Set when the notification is about a marketplace listing.
  String? get productId => throw _privateConstructorUsedError;

  /// Set when the notification is about a marketplace listing.
  set productId(String? value) => throw _privateConstructorUsedError;

  /// Set when it is about a place.
  int? get placeId => throw _privateConstructorUsedError;

  /// Set when it is about a place.
  set placeId(int? value) => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NotifyModelCopyWith<NotifyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotifyModelCopyWith<$Res> {
  factory $NotifyModelCopyWith(
          NotifyModel value, $Res Function(NotifyModel) then) =
      _$NotifyModelCopyWithImpl<$Res, NotifyModel>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(defaultValue: "") String fkUser,
      @JsonKey(defaultValue: "") String text,
      @JsonKey(defaultValue: "") String date,
      bool isRead,
      int type,
      String? productId,
      int? placeId});
}

/// @nodoc
class _$NotifyModelCopyWithImpl<$Res, $Val extends NotifyModel>
    implements $NotifyModelCopyWith<$Res> {
  _$NotifyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fkUser = null,
    Object? text = null,
    Object? date = null,
    Object? isRead = null,
    Object? type = null,
    Object? productId = freezed,
    Object? placeId = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fkUser: null == fkUser
          ? _value.fkUser
          : fkUser // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      isRead: null == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      productId: freezed == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String?,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NotifyModelImplCopyWith<$Res>
    implements $NotifyModelCopyWith<$Res> {
  factory _$$NotifyModelImplCopyWith(
          _$NotifyModelImpl value, $Res Function(_$NotifyModelImpl) then) =
      __$$NotifyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(defaultValue: "") String fkUser,
      @JsonKey(defaultValue: "") String text,
      @JsonKey(defaultValue: "") String date,
      bool isRead,
      int type,
      String? productId,
      int? placeId});
}

/// @nodoc
class __$$NotifyModelImplCopyWithImpl<$Res>
    extends _$NotifyModelCopyWithImpl<$Res, _$NotifyModelImpl>
    implements _$$NotifyModelImplCopyWith<$Res> {
  __$$NotifyModelImplCopyWithImpl(
      _$NotifyModelImpl _value, $Res Function(_$NotifyModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fkUser = null,
    Object? text = null,
    Object? date = null,
    Object? isRead = null,
    Object? type = null,
    Object? productId = freezed,
    Object? placeId = freezed,
  }) {
    return _then(_$NotifyModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fkUser: null == fkUser
          ? _value.fkUser
          : fkUser // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      isRead: null == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      productId: freezed == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String?,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$NotifyModelImpl extends _NotifyModel {
  _$NotifyModelImpl(
      {required this.id,
      @JsonKey(defaultValue: "") required this.fkUser,
      @JsonKey(defaultValue: "") required this.text,
      @JsonKey(defaultValue: "") required this.date,
      this.isRead = false,
      this.type = 0,
      this.productId,
      this.placeId})
      : super._();

  factory _$NotifyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotifyModelImplFromJson(json);

  @override
  int id;
  @override
  @JsonKey(defaultValue: "")
  String fkUser;
  @override
  @JsonKey(defaultValue: "")
  String text;
  @override
  @JsonKey(defaultValue: "")
  String date;
  @override
  @JsonKey()
  bool isRead;

  /// Delivery channel on the server (`NotificationType`: FCM / Email / SMS),
  /// not a deep-link kind — what to open comes from the ids below.
  @override
  @JsonKey()
  int type;

  /// Set when the notification is about a marketplace listing.
  @override
  String? productId;

  /// Set when it is about a place.
  @override
  int? placeId;

  @override
  String toString() {
    return 'NotifyModel(id: $id, fkUser: $fkUser, text: $text, date: $date, isRead: $isRead, type: $type, productId: $productId, placeId: $placeId)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NotifyModelImplCopyWith<_$NotifyModelImpl> get copyWith =>
      __$$NotifyModelImplCopyWithImpl<_$NotifyModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotifyModelImplToJson(
      this,
    );
  }
}

abstract class _NotifyModel extends NotifyModel {
  factory _NotifyModel(
      {required int id,
      @JsonKey(defaultValue: "") required String fkUser,
      @JsonKey(defaultValue: "") required String text,
      @JsonKey(defaultValue: "") required String date,
      bool isRead,
      int type,
      String? productId,
      int? placeId}) = _$NotifyModelImpl;
  _NotifyModel._() : super._();

  factory _NotifyModel.fromJson(Map<String, dynamic> json) =
      _$NotifyModelImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  @JsonKey(defaultValue: "")
  String get fkUser;
  @JsonKey(defaultValue: "")
  set fkUser(String value);
  @override
  @JsonKey(defaultValue: "")
  String get text;
  @JsonKey(defaultValue: "")
  set text(String value);
  @override
  @JsonKey(defaultValue: "")
  String get date;
  @JsonKey(defaultValue: "")
  set date(String value);
  @override
  bool get isRead;
  set isRead(bool value);
  @override

  /// Delivery channel on the server (`NotificationType`: FCM / Email / SMS),
  /// not a deep-link kind — what to open comes from the ids below.
  int get type;

  /// Delivery channel on the server (`NotificationType`: FCM / Email / SMS),
  /// not a deep-link kind — what to open comes from the ids below.
  set type(int value);
  @override

  /// Set when the notification is about a marketplace listing.
  String? get productId;

  /// Set when the notification is about a marketplace listing.
  set productId(String? value);
  @override

  /// Set when it is about a place.
  int? get placeId;

  /// Set when it is about a place.
  set placeId(int? value);
  @override
  @JsonKey(ignore: true)
  _$$NotifyModelImplCopyWith<_$NotifyModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
