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

  /// Asking price. Null when the seller left it blank.
  num? price;

  /// Area in square metres.
  int? area;
  int? rooms;
  int? bathrooms;
  int? floor;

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
    this.price,
    this.area,
    this.rooms,
    this.bathrooms,
    this.floor,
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
    "IsFurnishedApartment": isFurnishedApartment,
    // Left out entirely when blank, so an empty box does not overwrite a
    // value that is already saved.
    if (price != null) "Price": price,
    if (area != null) "Area": area,
    if (rooms != null) "Rooms": rooms,
    if (bathrooms != null) "Bathrooms": bathrooms,
    if (floor != null) "Floor": floor,
  };
}
