// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forget_pass_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ForgetPassModelImpl _$$ForgetPassModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ForgetPassModelImpl(
      code: (json['code'] as num?)?.toInt(),
      userId: json['userId'] as String,
    );

Map<String, dynamic> _$$ForgetPassModelImplToJson(
        _$ForgetPassModelImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'userId': instance.userId,
    };
