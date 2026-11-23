part of 'all_places_widgets_imports.dart';

class AllPlacesLoadingView extends StatelessWidget {
  const AllPlacesLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        3,
        (_) => const Padding(
          padding: EdgeInsets.only(bottom: 14),
          child: PlaceItemShimmer(allWidth: true),
        ),
      ),
    );
  }
}
