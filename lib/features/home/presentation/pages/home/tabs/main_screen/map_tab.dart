part of 'main_screen_imports.dart';

/// Map tab: the explore map, sharing the home controller so places that home
/// already loaded show immediately.
class MapTab extends StatelessWidget {
  final HomeController controller;

  const MapTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) => ExploreMap(controller: controller.mainController);
}
