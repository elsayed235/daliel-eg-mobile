class AddRateParams {

  String lang ;
  final int rate;
  final int placeId;
  AddRateParams({
    required this.lang,
    required this.rate,
    required this.placeId,
  });
  Map<String, dynamic> toJson() => {
    "lang": lang,
    "rate": rate,
    "placeId": placeId
  };
}