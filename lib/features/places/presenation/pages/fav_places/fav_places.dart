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
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(centerTitle: false, title: Text(Translate.of(context).favourites)),
      body: RefreshIndicator(
        color: colors.primary,
        onRefresh: controller.getFavouritePlaces,
        child: RequesterConsumer<List<PlaceModel>>(
          requester: controller.getFavPlacesRequester,
          // Used to print the raw exception text to users.
          failureBuilder: (context, error, callback) => ListView(
            children: [const SizedBox(height: 24), SectionErrorView(onRetry: callback)],
          ),
          loadingBuilder: (context) => ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            itemCount: 3,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (context, index) => const PlaceItemShimmer(allWidth: true),
          ),
          successBuilder: (context, data, isLoading) {
            if (data.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(height: MediaQuery.sizeOf(context).height * 0.15),
                  EmptyStateView(
                    icon: Icons.favorite_border_rounded,
                    title: Translate.of(context).noFavouritePlaces,
                    actionLabel: Translate.of(context).browse_categories,
                    onAction: () => AutoRouter.of(context).maybePop(),
                  ),
                ],
              );
            }
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              itemCount: data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, index) => PlaceItemWidget(
                key: ValueKey(data[index].id),
                model: data[index],
                isMyPlace: false,
                onTap: () => controller.removeFavourite(data[index], context),
                onRecallData: controller.getFavouritePlaces,
              ),
            );
          },
        ),
      ),
    );
  }
}
