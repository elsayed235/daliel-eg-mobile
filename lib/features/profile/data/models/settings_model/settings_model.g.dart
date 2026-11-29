// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SettingsModelImpl _$$SettingsModelImplFromJson(Map<String, dynamic> json) =>
    _$SettingsModelImpl(
      phone: json['phone'] as String,
      aboutUs: json['aboutUs'] as String,
      condtions: json['condtions'] as String,
      minAppVersionAndroid: json['minAppVersionAndroid'] as String?,
      minAppVersionIos: json['minAppVersionIos'] as String?,
      forceUpdate: json['forceUpdate'] as bool? ?? false,
      maintenanceMode: json['maintenanceMode'] as bool? ?? false,
      maintenanceMessage: json['maintenanceMessage'] as String?,
      marketplaceEnabled: json['marketplaceEnabled'] as bool? ?? true,
      chatEnabled: json['chatEnabled'] as bool? ?? true,
      walletEnabled: json['walletEnabled'] as bool? ?? true,
    );

Map<String, dynamic> _$$SettingsModelImplToJson(_$SettingsModelImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'aboutUs': instance.aboutUs,
      'condtions': instance.condtions,
      'minAppVersionAndroid': instance.minAppVersionAndroid,
      'minAppVersionIos': instance.minAppVersionIos,
      'forceUpdate': instance.forceUpdate,
      'maintenanceMode': instance.maintenanceMode,
      'maintenanceMessage': instance.maintenanceMessage,
      'marketplaceEnabled': instance.marketplaceEnabled,
      'chatEnabled': instance.chatEnabled,
      'walletEnabled': instance.walletEnabled,
    };
