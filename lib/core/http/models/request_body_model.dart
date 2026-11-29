class RequestBodyModel{
  final String url;
  final Function(dynamic) errorFunc;
  final Map<String, dynamic> body;
  final bool showLoader;
  final bool forceRefresh;
  bool isFormData;

  /// Background calls (favourites, ad tracking, push token) set this so a
  /// failure does not throw a red snack bar at someone who never asked for
  /// anything: the caller handles it quietly instead.
  final bool silentErrors;

  RequestBodyModel({
    required this.url,
    this.body=const<String,dynamic>{},
    this.showLoader = true,
    this.forceRefresh = true,
    required this.errorFunc,
    required this.isFormData,
    this.silentErrors = false,
  });
}