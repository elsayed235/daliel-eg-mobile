// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CatModelImpl _$$CatModelImplFromJson(Map<String, dynamic> json) =>
    _$CatModelImpl(
      id: (json['id'] as num).toInt(),
      type: (json['type'] as num?)?.toInt(),
      name: json['name'] as String?,
      nameAr: json['nameAr'] as String?,
      nameEn: json['nameEn'] as String?,
      img: json['img'] as String?,
      isFollow: json['isFollow'] as bool?,
    );

Map<String, dynamic> _$$CatModelImplToJson(_$CatModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'name': instance.name,
      'nameAr': instance.nameAr,
      'nameEn': instance.nameEn,
      'img': instance.img,
      'isFollow': instance.isFollow,
    };
