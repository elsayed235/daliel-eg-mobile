part of 'add_place_imports.dart';
@RoutePage(name: "AddPlace")
class AddPlace extends StatefulWidget {
  const AddPlace({super.key});

  @override
  State<AddPlace> createState() => _AddPlaceState();
}

class _AddPlaceState extends State<AddPlace> {
 late AddPlaceController controller;
 @override
  void initState() {
   controller = AddPlaceController();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: const AddPLaceAppBar(),
      body: AddPlaceForm(controller: controller,),
      bottomNavigationBar:  PlaceAdditionBtn(controller: controller,)
    );
  }
}
