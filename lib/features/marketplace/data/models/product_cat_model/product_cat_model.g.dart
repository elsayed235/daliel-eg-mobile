// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_cat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductCatModelImpl _$$ProductCatModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductCatModelImpl(
      id: json['id'] as String,
      nameAr: json['nameAr'] as String?,
      nameEn: json['nameEn'] as String?,
      img: json['img'] as String?,
      departmentId: json['departmentId'] as String?,
      hasProduct: json['hasProduct'] as bool? ?? false,
      isAll: json['isAll'] as bool? ?? false,
      subDepartments: (json['subDepartments'] as List<dynamic>?)
              ?.map((e) => ProductCatModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ProductCatModelImplToJson(
        _$ProductCatModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nameAr': instance.nameAr,
      'nameEn': instance.nameEn,
      'img': instance.img,
      'departmentId': instance.departmentId,
      'hasProduct': instance.hasProduct,
      'isAll': instance.isAll,
      'subDepartments': instance.subDepartments.map((e) => e.toJson()).toList(),
    };
