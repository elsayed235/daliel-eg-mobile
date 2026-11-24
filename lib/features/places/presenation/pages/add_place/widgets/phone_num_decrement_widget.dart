part of 'add_place_w_imports.dart';
class PhoneNumIncrementWidget extends StatelessWidget {
  final AddPlaceController controller;
  const PhoneNumIncrementWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.addPhoneItem();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.colors.selectedCard,
        ),
        child: AppIcon(
          AppIcons.plus,
          color: context.colors.black,
          size: 20,
        ),
      ),
    );
  }
}
