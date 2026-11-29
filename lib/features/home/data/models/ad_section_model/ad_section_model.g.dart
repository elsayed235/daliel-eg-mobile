// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ad_section_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdSectionModelImpl _$$AdSectionModelImplFromJson(Map<String, dynamic> json) =>
    _$AdSectionModelImpl(
      type: (json['type'] as num?)?.toInt() ?? AdPlacements.main,
      title: json['title'] as String? ?? "",
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      ads: (json['ads'] as List<dynamic>?)
              ?.map((e) => AdModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$AdSectionModelImplToJson(
        _$AdSectionModelImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'title': instance.title,
      'sortOrder': instance.sortOrder,
      'ads': instance.ads.map((e) => e.toJson()).toList(),
    };
