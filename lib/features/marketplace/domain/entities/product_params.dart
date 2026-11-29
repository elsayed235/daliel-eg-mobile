import 'dart:io';

/// Body of `AddProductWithMedias` / `UpdateProductWithMedias` (multipart).
///
/// `Media` is a list of `{ File, MediaType }` pairs on the server, so the
/// extra photos are sent as `Media[i].File` / `Media[i].MediaType`; the first
/// photo doubles as `MainImage`.
class ProductParams {
  /// Set only when updating.
  String? id;
  String name;
  String description;
  num price;

  /// Department (category) id — a Guid string.
  String? departmentId;
  String? mainDepartment;
  String? subDepartment;
  bool isAuction;

  /// 1 = new, 2 = used.
  int condition;

  /// The seller will consider offers.
  bool isNegotiable;

  /// Only sent on an update: marks the listing sold.
  bool? isSold;
  String? phone;
  String? lat;
  String? lng;
  String? address;
  int? placeId;

  /// Comments / bids the seller allows on the listing.
  bool hasComments;
  bool hasAuctionComments;

  /// Newly picked photos. The first one is sent as `MainImage` when the
  /// listing has no image yet.
  List<File> images;

  ProductParams({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    this.departmentId,
    this.mainDepartment,
    this.subDepartment,
    this.isAuction = false,
    this.condition = 2,
    this.isNegotiable = false,
    this.isSold,
    this.phone,
    this.lat,
    this.lng,
    this.address,
    this.placeId,
    this.hasComments = true,
    this.hasAuctionComments = false,
    this.images = const [],
  });

  /// [keepExistingMainImage] is true when editing a listing that already has a
  /// main image and the seller did not pick a new one, so `MainImage` is left
  /// out instead of being overwritten with null.
  Map<String, dynamic> toJson({bool keepExistingMainImage = false}) {
    final body = <String, dynamic>{
      if (id != null) "Id": id,
      "Name": name,
      "Description": description,
      "Price": price,
      "IsAuction": isAuction,
      "Condition": condition,
      "IsNegotiable": isNegotiable,
      if (isSold != null) "IsSold": isSold,
      "HasComments": hasComments,
      "HasAuctionComments": hasAuctionComments,
      if ((departmentId ?? '').isNotEmpty) "DepartmentId": departmentId,
      if ((mainDepartment ?? '').isNotEmpty) "MainDepartment": mainDepartment,
      if ((subDepartment ?? '').isNotEmpty) "SubDepartment": subDepartment,
      if ((phone ?? '').isNotEmpty) "Phone": phone,
      if ((lat ?? '').isNotEmpty) "Lat": lat,
      if ((lng ?? '').isNotEmpty) "Lng": lng,
      if ((address ?? '').isNotEmpty) "Address": address,
      if (placeId != null) "PlaceId": placeId,
    };

    final extras = List<File>.from(images);
    if (!keepExistingMainImage && extras.isNotEmpty) {
      body["MainImage"] = extras.removeAt(0);
    }
    for (var i = 0; i < extras.length; i++) {
      body["Media[$i].File"] = extras[i];
      body["Media[$i].MediaType"] = 0; // ProductMediaType.Image
    }
    return body;
  }
}
