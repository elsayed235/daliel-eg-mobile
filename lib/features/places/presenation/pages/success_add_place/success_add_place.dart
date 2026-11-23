part of 'success_add_place_imports.dart';

@RoutePage(name: 'SuccessAddPlaceRoute')
class SuccessAddPlace extends StatefulWidget {
  const SuccessAddPlace({super.key});

  @override
  State<SuccessAddPlace> createState() => _SuccessAddPlaceState();
}

class _SuccessAddPlaceState extends State<SuccessAddPlace> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  DefaultAppBar(title: Translate.of(context).placeAddedSuccessfully),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 40, right: 40, bottom: 80),
          child: Text(
            Translate.of(context).successAddPlace,
            textAlign: TextAlign.center,
            style: AppTextStyle.s20_w500(color: context.colors.black).copyWith(height: 1.5),
          ),
        ),
      ),
    );
  }
}
