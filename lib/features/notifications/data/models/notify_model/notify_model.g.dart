// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notify_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotifyModelImpl _$$NotifyModelImplFromJson(Map<String, dynamic> json) =>
    _$NotifyModelImpl(
      id: (json['id'] as num).toInt(),
      fkUser: json['fkUser'] as String? ?? '',
      text: json['text'] as String? ?? '',
      date: json['date'] as String? ?? '',
      isRead: json['isRead'] as bool? ?? false,
      type: (json['type'] as num?)?.toInt() ?? 0,
      productId: json['productId'] as String?,
      placeId: (json['placeId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$NotifyModelImplToJson(_$NotifyModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fkUser': instance.fkUser,
      'text': instance.text,
      'date': instance.date,
      'isRead': instance.isRead,
      'type': instance.type,
      'productId': instance.productId,
      'placeId': instance.placeId,
    };
