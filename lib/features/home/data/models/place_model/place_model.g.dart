// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlaceModelImpl _$$PlaceModelImplFromJson(Map<String, dynamic> json) =>
    _$PlaceModelImpl(
      id: (json['id'] as num?)?.toInt(),
      subCatId: (json['subCatId'] as num?)?.toInt(),
      subCatName: json['subCatName'] as String?,
      catId: (json['catId'] as num?)?.toInt(),
      catName: json['catName'] as String?,
      shapChat: json['shapChat'] as String?,
      youtupe: json['youtupe'] as String?,
      governorateId: (json['governorateId'] as num?)?.toInt(),
      governorateName: json['governorateName'] as String?,
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String?,
      img: json['img'] as String?,
      lat: json['lat'] as String?,
      lng: json['lng'] as String?,
      location: json['location'] as String?,
      address: json['address'] as String?,
      time: json['time'] as String?,
      workingHours: (json['workingHours'] as List<dynamic>?)
              ?.map((e) => WorkingHourModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WorkingHourModel>[],
      isOpenNow: json['isOpenNow'] as bool?,
      isRate: json['isRate'] as bool?,
      whatsUp: json['whatsUp'] as String?,
      email: json['email'] as String?,
      facebook: json['facebook'] as String?,
      rate: (json['rate'] as num?)?.toInt(),
      twitter: json['twitter'] as String?,
      instagram: json['instagram'] as String?,
      description: json['description'] as String?,
      userId: json['userId'] as String?,
      phoneNumbers: (json['phoneNumbers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isFav: json['isFav'] as bool,
      countView: (json['countView'] as num).toInt(),
      totalRatings: (json['totalRatings'] as num).toInt(),
      starCounts: json['starCounts'] == null
          ? null
          : PlaceRatingModel.fromJson(
              json['starCounts'] as Map<String, dynamic>),
      distance: json['distance'] as num,
      isSpecial: json['isSpecial'] as bool,
      price: (json['price'] as num).toInt(),
      listImg: (json['listImg'] as List<dynamic>?)
          ?.map((e) => ImgModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      listComment: (json['listComment'] as List<dynamic>?)
          ?.map((e) => CommentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasOrder: json['hasOrder'] as bool? ?? false,
      listOffer: (json['listOffer'] as List<dynamic>?)
          ?.map((e) => OfferModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PlaceModelImplToJson(_$PlaceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'subCatId': instance.subCatId,
      'subCatName': instance.subCatName,
      'catId': instance.catId,
      'catName': instance.catName,
      'shapChat': instance.shapChat,
      'youtupe': instance.youtupe,
      'governorateId': instance.governorateId,
      'governorateName': instance.governorateName,
      'name': instance.name,
      'phone': instance.phone,
      'img': instance.img,
      'lat': instance.lat,
      'lng': instance.lng,
      'location': instance.location,
      'address': instance.address,
      'time': instance.time,
      'workingHours': instance.workingHours.map((e) => e.toJson()).toList(),
      'isOpenNow': instance.isOpenNow,
      'isRate': instance.isRate,
      'whatsUp': instance.whatsUp,
      'email': instance.email,
      'facebook': instance.facebook,
      'rate': instance.rate,
      'twitter': instance.twitter,
      'instagram': instance.instagram,
      'description': instance.description,
      'userId': instance.userId,
      'phoneNumbers': instance.phoneNumbers,
      'isFav': instance.isFav,
      'countView': instance.countView,
      'totalRatings': instance.totalRatings,
      'starCounts': instance.starCounts?.toJson(),
      'distance': instance.distance,
      'isSpecial': instance.isSpecial,
      'price': instance.price,
      'listImg': instance.listImg?.map((e) => e.toJson()).toList(),
      'listComment': instance.listComment?.map((e) => e.toJson()).toList(),
      'hasOrder': instance.hasOrder,
      'listOffer': instance.listOffer?.map((e) => e.toJson()).toList(),
    };
