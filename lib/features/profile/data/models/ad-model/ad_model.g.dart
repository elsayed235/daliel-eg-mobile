// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ad_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdModelImpl _$$AdModelImplFromJson(Map<String, dynamic> json) =>
    _$AdModelImpl(
      id: (json['id'] as num).toInt(),
      img: json['img'] as String?,
      imgDark: json['imgDark'] as String?,
      url: json['url'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      type: (json['type'] as num?)?.toInt() ?? AdPlacements.main,
      placeId: (json['placeId'] as num?)?.toInt(),
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      place: json['place'] == null
          ? null
          : PlaceModel.fromJson(json['place'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AdModelImplToJson(_$AdModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'img': instance.img,
      'imgDark': instance.imgDark,
      'url': instance.url,
      'title': instance.title,
      'description': instance.description,
      'type': instance.type,
      'placeId': instance.placeId,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'place': instance.place?.toJson(),
    };
