// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommentItemModelImpl _$$CommentItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CommentItemModelImpl(
      id: (json['id'] as num).toInt(),
      date: json['date'] as String,
      comment: json['comment'] as String,
      placeId: (json['placeId'] as num).toInt(),
      placeName: json['placeName'] as String,
    );

Map<String, dynamic> _$$CommentItemModelImplToJson(
        _$CommentItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'comment': instance.comment,
      'placeId': instance.placeId,
      'placeName': instance.placeName,
    };
