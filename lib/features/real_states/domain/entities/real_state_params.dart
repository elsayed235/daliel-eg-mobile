import 'dart:io';

class RealStateParams {
  String? id ;
  String title;

  String desc;

  int type;

  String lat;

  String lng;

  String location;

  String phoneNumber;

  bool isFurnishedApartment ;

  List<File> images;

  RealStateParams({
    this.id,
    required this.title,
    required this.desc,
    required this.type,
    required this.lat,
    required this.lng,
    required this.location,
    required this.phoneNumber,
    required this.isFurnishedApartment,
    required this.images,
  });

  Map<String, dynamic> toJson()=> {
    "Id":id,
    "Title": title,
    "Desc":desc,
    "Type":type,
    "Lat":lat,
    "Lng":lng,
    "Location":location,
    "PhoneNumber":phoneNumber,
    "Images":images,
    "IsFurnishedApartment": isFurnishedApartment
  };
}
