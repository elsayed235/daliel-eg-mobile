// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ad_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdModelImpl _$$AdModelImplFromJson(Map<String, dynamic> json) =>
    _$AdModelImpl(
      id: (json['id'] as num).toInt(),
      img: json['img'] as String?,
      url: json['url'] as String?,
      place: json['place'] == null
          ? null
          : PlaceModel.fromJson(json['place'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AdModelImplToJson(_$AdModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'img': instance.img,
      'url': instance.url,
      'place': instance.place?.toJson(),
    };
