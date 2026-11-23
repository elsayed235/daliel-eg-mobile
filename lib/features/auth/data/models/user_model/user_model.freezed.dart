// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  @JsonKey(name: "id")
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: "id")
  set id(String value) => throw _privateConstructorUsedError;
  @JsonKey(name: "userName")
  String get userName => throw _privateConstructorUsedError;
  @JsonKey(name: "userName")
  set userName(String value) => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  set email(String value) => throw _privateConstructorUsedError;
  @JsonKey(name: "phone")
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: "phone")
  set phone(String value) => throw _privateConstructorUsedError;
  @JsonKey(name: "lang")
  String get lang => throw _privateConstructorUsedError;
  @JsonKey(name: "lang")
  set lang(String value) => throw _privateConstructorUsedError;
  @JsonKey(name: "closeNotify")
  bool get closeNotify => throw _privateConstructorUsedError;
  @JsonKey(name: "closeNotify")
  set closeNotify(bool value) => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  bool get status => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  set status(bool value) => throw _privateConstructorUsedError;
  @JsonKey(name: "imgProfile")
  String get imgProfile => throw _privateConstructorUsedError;
  @JsonKey(name: "imgProfile")
  set imgProfile(String value) => throw _privateConstructorUsedError;
  @JsonKey(name: "token")
  String get token => throw _privateConstructorUsedError;
  @JsonKey(name: "token")
  set token(String value) => throw _privateConstructorUsedError;
  @JsonKey(name: "expiration")
  String? get expiration => throw _privateConstructorUsedError;
  @JsonKey(name: "expiration")
  set expiration(String? value) => throw _privateConstructorUsedError;
  @JsonKey(name: "typeUser")
  int get typeUser => throw _privateConstructorUsedError;
  @JsonKey(name: "typeUser")
  set typeUser(int value) => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  int get code => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  set code(int value) => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String id,
      @JsonKey(name: "userName") String userName,
      @JsonKey(name: "email") String email,
      @JsonKey(name: "phone") String phone,
      @JsonKey(name: "lang") String lang,
      @JsonKey(name: "closeNotify") bool closeNotify,
      @JsonKey(name: "status") bool status,
      @JsonKey(name: "imgProfile") String imgProfile,
      @JsonKey(name: "token") String token,
      @JsonKey(name: "expiration") String? expiration,
      @JsonKey(name: "typeUser") int typeUser,
      @JsonKey(name: "code") int code});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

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
    Object? lang = null,
    Object? closeNotify = null,
    Object? status = null,
    Object? imgProfile = null,
    Object? token = null,
    Object? expiration = freezed,
    Object? typeUser = null,
    Object? code = null,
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
      lang: null == lang
          ? _value.lang
          : lang // ignore: cast_nullable_to_non_nullable
              as String,
      closeNotify: null == closeNotify
          ? _value.closeNotify
          : closeNotify // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      imgProfile: null == imgProfile
          ? _value.imgProfile
          : imgProfile // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      expiration: freezed == expiration
          ? _value.expiration
          : expiration // ignore: cast_nullable_to_non_nullable
              as String?,
      typeUser: null == typeUser
          ? _value.typeUser
          : typeUser // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String id,
      @JsonKey(name: "userName") String userName,
      @JsonKey(name: "email") String email,
      @JsonKey(name: "phone") String phone,
      @JsonKey(name: "lang") String lang,
      @JsonKey(name: "closeNotify") bool closeNotify,
      @JsonKey(name: "status") bool status,
      @JsonKey(name: "imgProfile") String imgProfile,
      @JsonKey(name: "token") String token,
      @JsonKey(name: "expiration") String? expiration,
      @JsonKey(name: "typeUser") int typeUser,
      @JsonKey(name: "code") int code});
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userName = null,
    Object? email = null,
    Object? phone = null,
    Object? lang = null,
    Object? closeNotify = null,
    Object? status = null,
    Object? imgProfile = null,
    Object? token = null,
    Object? expiration = freezed,
    Object? typeUser = null,
    Object? code = null,
  }) {
    return _then(_$UserModelImpl(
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
      lang: null == lang
          ? _value.lang
          : lang // ignore: cast_nullable_to_non_nullable
              as String,
      closeNotify: null == closeNotify
          ? _value.closeNotify
          : closeNotify // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      imgProfile: null == imgProfile
          ? _value.imgProfile
          : imgProfile // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      expiration: freezed == expiration
          ? _value.expiration
          : expiration // ignore: cast_nullable_to_non_nullable
              as String?,
      typeUser: null == typeUser
          ? _value.typeUser
          : typeUser // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$UserModelImpl extends _UserModel {
  _$UserModelImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "userName") required this.userName,
      @JsonKey(name: "email") required this.email,
      @JsonKey(name: "phone") required this.phone,
      @JsonKey(name: "lang") required this.lang,
      @JsonKey(name: "closeNotify") required this.closeNotify,
      @JsonKey(name: "status") required this.status,
      @JsonKey(name: "imgProfile") required this.imgProfile,
      @JsonKey(name: "token") required this.token,
      @JsonKey(name: "expiration") this.expiration,
      @JsonKey(name: "typeUser") required this.typeUser,
      @JsonKey(name: "code") required this.code})
      : super._();

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  String id;
  @override
  @JsonKey(name: "userName")
  String userName;
  @override
  @JsonKey(name: "email")
  String email;
  @override
  @JsonKey(name: "phone")
  String phone;
  @override
  @JsonKey(name: "lang")
  String lang;
  @override
  @JsonKey(name: "closeNotify")
  bool closeNotify;
  @override
  @JsonKey(name: "status")
  bool status;
  @override
  @JsonKey(name: "imgProfile")
  String imgProfile;
  @override
  @JsonKey(name: "token")
  String token;
  @override
  @JsonKey(name: "expiration")
  String? expiration;
  @override
  @JsonKey(name: "typeUser")
  int typeUser;
  @override
  @JsonKey(name: "code")
  int code;

  @override
  String toString() {
    return 'UserModel(id: $id, userName: $userName, email: $email, phone: $phone, lang: $lang, closeNotify: $closeNotify, status: $status, imgProfile: $imgProfile, token: $token, expiration: $expiration, typeUser: $typeUser, code: $code)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel extends UserModel {
  factory _UserModel(
      {@JsonKey(name: "id") required String id,
      @JsonKey(name: "userName") required String userName,
      @JsonKey(name: "email") required String email,
      @JsonKey(name: "phone") required String phone,
      @JsonKey(name: "lang") required String lang,
      @JsonKey(name: "closeNotify") required bool closeNotify,
      @JsonKey(name: "status") required bool status,
      @JsonKey(name: "imgProfile") required String imgProfile,
      @JsonKey(name: "token") required String token,
      @JsonKey(name: "expiration") String? expiration,
      @JsonKey(name: "typeUser") required int typeUser,
      @JsonKey(name: "code") required int code}) = _$UserModelImpl;
  _UserModel._() : super._();

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  String get id;
  @JsonKey(name: "id")
  set id(String value);
  @override
  @JsonKey(name: "userName")
  String get userName;
  @JsonKey(name: "userName")
  set userName(String value);
  @override
  @JsonKey(name: "email")
  String get email;
  @JsonKey(name: "email")
  set email(String value);
  @override
  @JsonKey(name: "phone")
  String get phone;
  @JsonKey(name: "phone")
  set phone(String value);
  @override
  @JsonKey(name: "lang")
  String get lang;
  @JsonKey(name: "lang")
  set lang(String value);
  @override
  @JsonKey(name: "closeNotify")
  bool get closeNotify;
  @JsonKey(name: "closeNotify")
  set closeNotify(bool value);
  @override
  @JsonKey(name: "status")
  bool get status;
  @JsonKey(name: "status")
  set status(bool value);
  @override
  @JsonKey(name: "imgProfile")
  String get imgProfile;
  @JsonKey(name: "imgProfile")
  set imgProfile(String value);
  @override
  @JsonKey(name: "token")
  String get token;
  @JsonKey(name: "token")
  set token(String value);
  @override
  @JsonKey(name: "expiration")
  String? get expiration;
  @JsonKey(name: "expiration")
  set expiration(String? value);
  @override
  @JsonKey(name: "typeUser")
  int get typeUser;
  @JsonKey(name: "typeUser")
  set typeUser(int value);
  @override
  @JsonKey(name: "code")
  int get code;
  @JsonKey(name: "code")
  set code(int value);
  @override
  @JsonKey(ignore: true)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
