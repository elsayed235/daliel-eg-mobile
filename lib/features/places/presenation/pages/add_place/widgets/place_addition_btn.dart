part of 'add_place_w_imports.dart';
class PlaceAdditionBtn extends StatelessWidget {
  final AddPlaceController controller ;
  const PlaceAdditionBtn({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => controller.appPlace(context),
          child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: context.colors.primary,
              ),
              child: Text(
                Translate.of(context).add,
                style: AppTextStyle.s16_w500(color: context.colors.white),
              )
          ),
        ),
      ],
    );
  }
}
