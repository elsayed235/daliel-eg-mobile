// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_comment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductCommentModelImpl _$$ProductCommentModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductCommentModelImpl(
      id: json['id'] as String,
      productId: json['productId'] as String?,
      userId: json['userId'] as String?,
      userFullName: json['userFullName'] as String?,
      comment: json['comment'] as String?,
      image: json['image'] as String?,
      createTime: json['createTime'] as String?,
      updateTime: json['updateTime'] as String?,
    );

Map<String, dynamic> _$$ProductCommentModelImplToJson(
        _$ProductCommentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'userId': instance.userId,
      'userFullName': instance.userFullName,
      'comment': instance.comment,
      'image': instance.image,
      'createTime': instance.createTime,
      'updateTime': instance.updateTime,
    };
