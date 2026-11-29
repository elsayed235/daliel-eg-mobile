// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$JobModelImpl _$$JobModelImplFromJson(Map<String, dynamic> json) =>
    _$JobModelImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      description: json['desc'] as String,
      expireDate: json['expireDate'] as String,
      date: json['date'] as String,
      location: json['location'] as String?,
      distance: (json['distance'] as num).toInt(),
      salary: (json['salary'] as num).toInt(),
      isActive: json['isActive'] as bool,
      phone: json['phone'] as String?,
      whatsapp: json['whatsapp'] as String?,
      companyName: json['companyName'] as String?,
    );

Map<String, dynamic> _$$JobModelImplToJson(_$JobModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'desc': instance.description,
      'expireDate': instance.expireDate,
      'date': instance.date,
      'location': instance.location,
      'distance': instance.distance,
      'salary': instance.salary,
      'isActive': instance.isActive,
      'phone': instance.phone,
      'whatsapp': instance.whatsapp,
      'companyName': instance.companyName,
    };
