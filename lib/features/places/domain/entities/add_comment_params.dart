class CommentParams {
  String lang ;
  final String comment;
  final int placeId;

  CommentParams({
    required this.lang,
    required this.comment,
    required this.placeId,
  });

  Map<String, dynamic> toJson() => {
    "lang": lang,
    "comment": comment,
    "placeId": placeId
  };
}