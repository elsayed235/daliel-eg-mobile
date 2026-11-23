part of 'reviews_imports.dart';

class Reviews extends StatefulWidget {
  final List<CommentModel> comments;
  final int placeId;
  final PlaceDetailsController controller;
  final PlaceModel model;

  Reviews({super.key, required this.comments, required this.controller, required this.placeId, required this.model});

  @override
  State<Reviews> createState() => _ReviewsState();
}

class _ReviewsState extends State<Reviews> {
  @override
  void initState() {
    widget.controller.getListComment(widget.controller.getPlacesByIdRequester.params.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          RatingDetailsWidget(
            ratingModel: widget.model.starCounts ?? PlaceRatingModel(one: 0, two: 0, three: 0, four: 0, five: 0),
            totalRating: widget.model.totalRatings,
            rate: widget.model.rate ?? 0,
          ),
          BuildCommentView(
            controller: widget.controller,
            placeId: widget.placeId,
          ),
        ],
      ),
    );
  }
}
