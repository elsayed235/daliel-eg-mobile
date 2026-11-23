part of 'services_imports.dart';

class Services extends StatefulWidget {
  final PlaceDetailsController controller;

  const Services({super.key, required this.controller});

  @override
  State<Services> createState() => _ServicesState();
}

class _ServicesState extends State<Services> {

  @override
  void setState(VoidCallback fn) {
    widget.controller.getOffers(widget.controller.getPlacesByIdRequester.params.id);
    super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return BuildServicesList(controller: widget.controller);
  }
}
