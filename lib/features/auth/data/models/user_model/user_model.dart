import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@unfreezed
@immutable
class UserModel with _$UserModel{
   UserModel._();
  @JsonSerializable(explicitToJson: true)
   factory UserModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "userName") required String userName,
    @JsonKey(name: "email") required String email,
    @JsonKey(name: "phone") required String phone,
    @JsonKey(name: "lang") required String lang,
    @JsonKey(name: "closeNotify") required bool closeNotify,
    @JsonKey(name: "status") required bool status,
    @JsonKey(name: "imgProfile") required String imgProfile,
    @JsonKey(name: "token") required String token,
    @JsonKey(name: "expiration")  String? expiration,
    @JsonKey(name: "typeUser") required int typeUser,
    @JsonKey(name: "code") required int code,
  }) = _UserModel;


  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}