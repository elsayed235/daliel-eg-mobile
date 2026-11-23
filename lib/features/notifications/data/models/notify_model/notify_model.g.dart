// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notify_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotifyModelImpl _$$NotifyModelImplFromJson(Map<String, dynamic> json) =>
    _$NotifyModelImpl(
      id: (json['id'] as num).toInt(),
      fkUser: json['fkUser'] as String,
      text: json['text'] as String,
      date: json['date'] as String,
    );

Map<String, dynamic> _$$NotifyModelImplToJson(_$NotifyModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fkUser': instance.fkUser,
      'text': instance.text,
      'date': instance.date,
    };
