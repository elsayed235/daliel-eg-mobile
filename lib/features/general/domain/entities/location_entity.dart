class LocationEntity {
  double lat;
  double lng;
  String address;

  LocationEntity({this.lat = 0, this.lng = 0, this.address = ""});

  Map<String, dynamic> toMap() {
    return {
      'latitude': lat,
      'longitude': lng,
    };
  }
}
