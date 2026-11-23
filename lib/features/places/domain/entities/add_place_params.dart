import 'dart:convert';
import 'dart:io';

class AddPlaceParams {
  int? id;
  String? name;
  String phone ;
  List<String>? phoneNumbers;
  String? address;
  String? location;
  String? lat;
  String? lng;
  String? lang;
  String? time;
  String? whatsUp;
  String? facebook;
  String? twitter;
  String? instagram;
  int? subCategoryId;
  int? catId;
  File? img;
  String? description;
  AddPlaceParams({
    this.name,
    required this.phone,
    this.phoneNumbers,
    this.address,
    this.lat,
    this.lng,
    this.lang,
    this.time,
    this.whatsUp,
    this.facebook,
    this.twitter,
    this.location,
    this.instagram,
    this.subCategoryId,
    this.img,
    this.catId,
    this.id,
    this.description
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "phone": phone,
    "PhoneNumbers": phoneNumbers,
    "address": address,
    "location": location,
    "lat": lat,
    "lng": lng,
    "lang": lang,
    "Time": time,
    "whatsUp": whatsUp,
    "facebook": facebook,
    "twitter": twitter,
    "instgram": instagram,
    "SubCatId": subCategoryId,
    "img": img,
    "id": id,
    "catId": catId,
    "Description" : description
  };
}
