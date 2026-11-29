// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'real_state_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RealStateModelImpl _$$RealStateModelImplFromJson(Map<String, dynamic> json) =>
    _$RealStateModelImpl(
      id: json['id'] as String,
      title: json['title'] as String?,
      desc: json['desc'] as String?,
      type: (json['type'] as num).toInt(),
      date: json['date'] as String,
      isActive: json['isActive'] as bool,
      userId: json['userId'] as String,
      lat: json['lat'] as String?,
      lng: json['lng'] as String?,
      distance: (json['distance'] as num).toDouble(),
      location: json['location'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      isFurnishedApartment: json['isFurnishedApartment'] as bool,
      price: json['price'] as num?,
      area: (json['area'] as num?)?.toInt(),
      rooms: (json['rooms'] as num?)?.toInt(),
      bathrooms: (json['bathrooms'] as num?)?.toInt(),
      floor: (json['floor'] as num?)?.toInt(),
      images: (json['images'] as List<dynamic>)
          .map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RealStateModelImplToJson(
        _$RealStateModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'desc': instance.desc,
      'type': instance.type,
      'date': instance.date,
      'isActive': instance.isActive,
      'userId': instance.userId,
      'lat': instance.lat,
      'lng': instance.lng,
      'distance': instance.distance,
      'location': instance.location,
      'phoneNumber': instance.phoneNumber,
      'isFurnishedApartment': instance.isFurnishedApartment,
      'price': instance.price,
      'area': instance.area,
      'rooms': instance.rooms,
      'bathrooms': instance.bathrooms,
      'floor': instance.floor,
      'images': instance.images.map((e) => e.toJson()).toList(),
    };
