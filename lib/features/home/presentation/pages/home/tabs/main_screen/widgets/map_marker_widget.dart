part of 'main_screen_w_imports.dart';

class MapMarkerWidget extends StatefulWidget {
  final String image;


  const MapMarkerWidget({super.key, required this.image});

  @override
  State<MapMarkerWidget> createState() => _MapMarkerWidgetState();
}

class _MapMarkerWidgetState extends State<MapMarkerWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 30,
      decoration:  const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child:  CachedImage(
        url: widget.image,
        height: 20,
        width: 20,
      ),
    );
  }
}
