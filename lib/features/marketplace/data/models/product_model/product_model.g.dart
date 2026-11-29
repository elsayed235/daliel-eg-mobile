// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductModelImpl _$$ProductModelImplFromJson(Map<String, dynamic> json) =>
    _$ProductModelImpl(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      price: json['price'] as num? ?? 0,
      isActive: json['isActive'] as bool? ?? true,
      isAuction: json['isAuction'] as bool? ?? false,
      mainImage: json['mainImage'] as String?,
      departmentId: json['departmentId'] as String?,
      mainDepartment: json['mainDepartment'] as String?,
      subDepartment: json['subDepartment'] as String?,
      placeId: (json['placeId'] as num?)?.toInt(),
      userId: json['userId'] as String?,
      lat: json['lat'] as String?,
      lng: json['lng'] as String?,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      countView: (json['countView'] as num?)?.toInt() ?? 0,
      condition: (json['condition'] as num?)?.toInt() ?? 2,
      isNegotiable: json['isNegotiable'] as bool? ?? false,
      isSold: json['isSold'] as bool? ?? false,
      currency: json['currency'] as String? ?? 'EGP',
      creationDate: json['creationDate'] as String?,
      hasComments: json['hasComments'] as bool? ?? false,
      hasAuctionComments: json['hasAuctionComments'] as bool? ?? false,
      place: json['place'] == null
          ? null
          : ProductPlaceModel.fromJson(json['place'] as Map<String, dynamic>),
      user: json['user'] == null
          ? null
          : ProductUserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ProductModelImplToJson(_$ProductModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'isActive': instance.isActive,
      'isAuction': instance.isAuction,
      'mainImage': instance.mainImage,
      'departmentId': instance.departmentId,
      'mainDepartment': instance.mainDepartment,
      'subDepartment': instance.subDepartment,
      'placeId': instance.placeId,
      'userId': instance.userId,
      'lat': instance.lat,
      'lng': instance.lng,
      'address': instance.address,
      'phone': instance.phone,
      'countView': instance.countView,
      'condition': instance.condition,
      'isNegotiable': instance.isNegotiable,
      'isSold': instance.isSold,
      'currency': instance.currency,
      'creationDate': instance.creationDate,
      'hasComments': instance.hasComments,
      'hasAuctionComments': instance.hasAuctionComments,
      'place': instance.place?.toJson(),
      'user': instance.user?.toJson(),
    };

_$ProductPlaceModelImpl _$$ProductPlaceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductPlaceModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      img: json['img'] as String?,
      phone: json['phone'] as String?,
      whatsUp: json['whatsUp'] as String?,
      location: json['location'] as String?,
      address: json['address'] as String?,
      rate: (json['rate'] as num?)?.toInt() ?? 0,
      totalRatings: (json['totalRatings'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$ProductPlaceModelImplToJson(
        _$ProductPlaceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'phone': instance.phone,
      'whatsUp': instance.whatsUp,
      'location': instance.location,
      'address': instance.address,
      'rate': instance.rate,
      'totalRatings': instance.totalRatings,
    };

_$ProductUserModelImpl _$$ProductUserModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductUserModelImpl(
      id: json['id'] as String,
      userName: json['userName'] as String? ?? "",
      email: json['email'] as String? ?? "",
      phone: json['phone'] as String? ?? "",
      imgProfile: json['imgProfile'] as String? ?? "",
    );

Map<String, dynamic> _$$ProductUserModelImplToJson(
        _$ProductUserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userName': instance.userName,
      'email': instance.email,
      'phone': instance.phone,
      'imgProfile': instance.imgProfile,
    };
