
import 'dart:io';

class EditPlaceParams {
  int? id;
  String? name;
  String? phone;
  String? location;
  String? lat;
  String? lng;
  String? lang;
  String? time;
  String? whatsUp;
  String? facebook;
  String? twitter;
  String? instagram;
  int? catId;
  int? subCatId;
  File? img;
  String? description ;


  EditPlaceParams({
    this.name,
    this.phone,
    this.location,
    this.subCatId,
    this.lat,
    this.lng,
    this.lang,
    this.time,
    this.whatsUp,
    this.facebook,
    this.twitter,
    this.instagram,
    this.img,
    this.catId,
    this.id,
    this.description
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "phone": phone,
    "location": location,
    "lat": lat,
    "lng": lng,
    "lang": lang,
    "time": time,
    "whatsUp": whatsUp,
    "facebook": facebook,
    "twitter": twitter,
    "instgram": instagram,
    "img": img,
    "id": id,
    "catId": catId,
    "SubCatId": subCatId,
    "Description": description,
  };
}
