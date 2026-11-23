part of 'all_places_widgets_imports.dart';

class AllPlacesLoadingView extends StatelessWidget {
  const AllPlacesLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate(
          4,
          (context) => const PlaceItemShimmer(allWidth: true),
        ),
      ),
    );
  }
}
