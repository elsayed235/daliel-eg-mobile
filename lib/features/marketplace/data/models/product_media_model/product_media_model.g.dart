// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductMediaModelImpl _$$ProductMediaModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductMediaModelImpl(
      id: json['id'] as String,
      productId: json['productId'] as String?,
      path: json['path'] as String?,
      type: (json['type'] as num?)?.toInt() ?? ProductMediaTypes.image,
    );

Map<String, dynamic> _$$ProductMediaModelImplToJson(
        _$ProductMediaModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'path': instance.path,
      'type': instance.type,
    };
