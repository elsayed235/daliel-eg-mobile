// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OfferModelImpl _$$OfferModelImplFromJson(Map<String, dynamic> json) =>
    _$OfferModelImpl(
      id: (json['id'] as num).toInt(),
      img: json['img'] as String,
      title: json['title'] as String?,
      period: json['period'] as String?,
      placeName: json['placeName'] as String?,
      catName: json['catName'] as String?,
      placeId: (json['placeId'] as num?)?.toInt(),
      placeInfo: json['placeInfo'] == null
          ? null
          : PlaceModel.fromJson(json['placeInfo'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$OfferModelImplToJson(_$OfferModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'img': instance.img,
      'title': instance.title,
      'period': instance.period,
      'placeName': instance.placeName,
      'catName': instance.catName,
      'placeId': instance.placeId,
      'placeInfo': instance.placeInfo?.toJson(),
    };
