// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommentModelImpl _$$CommentModelImplFromJson(Map<String, dynamic> json) =>
    _$CommentModelImpl(
      id: (json['id'] as num).toInt(),
      date: json['date'] as String,
      userName: json['userName'] as String?,
      placeId: (json['placeId'] as num?)?.toInt(),
      placeName: json['placeName'] as String?,
      comment: json['comment'] as String?,
      img: json['img'] as String?,
      rate: (json['rate'] as num?)?.toInt(),
      ownerReply: json['ownerReply'] as String?,
      ownerReplyAt: json['ownerReplyAt'] as String?,
    );

Map<String, dynamic> _$$CommentModelImplToJson(_$CommentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'userName': instance.userName,
      'placeId': instance.placeId,
      'placeName': instance.placeName,
      'comment': instance.comment,
      'img': instance.img,
      'rate': instance.rate,
      'ownerReply': instance.ownerReply,
      'ownerReplyAt': instance.ownerReplyAt,
    };
