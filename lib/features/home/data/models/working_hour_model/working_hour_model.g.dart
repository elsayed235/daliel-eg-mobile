// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'working_hour_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkingHourModelImpl _$$WorkingHourModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkingHourModelImpl(
      day: (json['day'] as num?)?.toInt() ?? 0,
      from: json['from'] as String?,
      to: json['to'] as String?,
      isClosed: json['isClosed'] as bool? ?? false,
    );

Map<String, dynamic> _$$WorkingHourModelImplToJson(
        _$WorkingHourModelImpl instance) =>
    <String, dynamic>{
      'day': instance.day,
      'from': instance.from,
      'to': instance.to,
      'isClosed': instance.isClosed,
    };
