part of 'place_details_imports.dart';

@RoutePage<bool>(name: 'PlaceDetailsRoute')
class PlaceDetails extends StatefulWidget {
  final int id;
  final bool isMyPlace;

  const PlaceDetails({super.key, required this.isMyPlace, required this.id});

  @override
  State<PlaceDetails> createState() => _PlaceDetailsState();
}

class _PlaceDetailsState extends State<PlaceDetails> {
  late PlaceDetailsController controller;

  @override
  void initState() {
    controller = PlaceDetailsController(widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: RequesterConsumer<PlaceModel>(
        requester: controller.getPlacesByIdRequester,
        failureBuilder: (context, error, callback) => _buildFailView(callback, context),
        loadingBuilder: (BuildContext context) => const PlaceDetailsLoadingW(),
        successBuilder: (context, PlaceModel data, isLoading) => Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              _buildImageView(context, data),
              PlaceDetailsSuccessStateView(
                model: data,
                isMyPlace: widget.isMyPlace,
                controller: controller,
                id: widget.id,
              ),
            ],
          ),
          bottomNavigationBar: PlaceDetailsBottom(controller: controller),
        ),
      ),
    );
  }

  Widget _buildImageView(BuildContext context, PlaceModel data) {
    return SizedBox(
      height: 290,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedImage(url: data.img??'', fit: BoxFit.cover),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  context.colors.black.withOpacity(0.5),
                  Colors.transparent,
                  context.colors.black.withOpacity(0.5),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  InkWell _buildFailView(VoidCallback callback, BuildContext context) {
    return InkWell(
      onTap: () => callback.call(),
      child: Text(
        "Try Again",
        style: AppTextStyle.s12_w600(color: context.colors.black),
      ),
    );
  }
}
