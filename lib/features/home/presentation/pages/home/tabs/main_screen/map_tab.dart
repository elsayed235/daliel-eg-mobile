part of 'main_screen_imports.dart';

/// Map tab. For now it hosts the existing nearby-places map (sharing the home
/// controller, so places are not loaded twice); it is rebuilt as a full
/// explore map in the next phase.
class MapTab extends StatelessWidget {
  final HomeController controller;

  const MapTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: context.colors.background,
        body: SafeArea(child: MapViewWidget(controller: controller.mainController)),
      ),
    );
  }
}
