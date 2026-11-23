part of 'fav_profile_imports.dart';

@RoutePage(name: "FavPlacesRoute")
class FavPlaces extends StatefulWidget {
  const FavPlaces({super.key});

  @override
  State<FavPlaces> createState() => _FavPlacesState();
}

class _FavPlacesState extends State<FavPlaces> {
  late FavouritePLacesController controller;

  @override
  void initState() {
    controller = FavouritePLacesController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          Translate.of(context).favourites,
          style: AppTextStyle.s20_w600(color: context.colors.black),
        ),
      ),
      body: RequesterConsumer<List<PlaceModel>>(
        requester: controller.getFavPlacesRequester,
        failureBuilder: (context, error, callback) => SizedBox(
          child: Text(
            error.toString(),
            style: AppTextStyle.s20_w600(color: context.colors.black),
          ),
        ),
        loadingBuilder: (context) => ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          itemCount: 3,
          itemBuilder: (context, index) => const PlaceItemShimmer(),
        ),
        successBuilder: (context, data, isLoading) {
          return Visibility(
            visible: data.isNotEmpty,
            replacement: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Res.noPlaces,
                    color: context.colors.primary,
                    height: 100,
                    width: 100,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    Translate.of(context).noFavouritePlaces,
                    style: AppTextStyle.s16_w700(color: context.colors.primary),
                  )
                ],
              ),
            ),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              itemCount: data.length,
              itemBuilder: (context, index) => PlaceItemWidget(
                model: data[index],
                isMyPlace: false,
                onTap: () async {
                  await controller.onChangeFav(data[index].id!, context);
                  data.removeAt(index);
                  setState(() {});
                },
                onRecallData: () => controller.getFavouritePlaces().then(
                  (value) {
                    setState(() {});
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
