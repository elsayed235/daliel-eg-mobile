// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionModelImpl _$$SubscriptionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionModelImpl(
      id: json['id'] as String,
      categoryId: (json['categoryId'] as num?)?.toInt(),
      category: json['category'] == null
          ? null
          : CatModel.fromJson(json['category'] as Map<String, dynamic>),
      subCategoryId: (json['subCategoryId'] as num?)?.toInt(),
      subCategory: json['subCategory'] == null
          ? null
          : CatModel.fromJson(json['subCategory'] as Map<String, dynamic>),
      userId: json['userId'] as String,
      user: json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
      createDate: DateTime.parse(json['createDate'] as String),
    );

Map<String, dynamic> _$$SubscriptionModelImplToJson(
        _$SubscriptionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'category': instance.category?.toJson(),
      'subCategoryId': instance.subCategoryId,
      'subCategory': instance.subCategory?.toJson(),
      'userId': instance.userId,
      'user': instance.user?.toJson(),
      'createDate': instance.createDate.toIso8601String(),
    };
