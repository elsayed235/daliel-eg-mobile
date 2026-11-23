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
  void dispose() {
    controller.scrollController.dispose();
    controller.commentController.dispose();
    controller.rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<PlaceModel>(
      requester: controller.getPlacesByIdRequester,
      failureBuilder: (context, error, callback) => _FailView(onRetry: callback),
      loadingBuilder: (BuildContext context) => const PlaceDetailsLoadingW(),
      successBuilder: (context, PlaceModel data, isLoading) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
        child: Scaffold(
          backgroundColor: context.colors.background,
          body: PlaceDetailsSuccessStateView(
            model: data,
            isMyPlace: widget.isMyPlace,
            controller: controller,
            id: widget.id,
          ),
          bottomNavigationBar: PlaceDetailsBottom(controller: controller),
        ),
      ),
    );
  }
}

/// Was a bare English "Try Again" text with no app bar (no way back).
class _FailView extends StatelessWidget {
  final VoidCallback onRetry;

  const _FailView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(Translate.of(context).place_details_title)),
      body: EmptyStateView(
        icon: Icons.wifi_off_rounded,
        title: Translate.of(context).place_load_error,
        message: Translate.of(context).no_internet_connection,
        actionLabel: Translate.of(context).tryAgain,
        onAction: onRetry,
      ),
    );
  }
}
