part of 'add_place_w_imports.dart';

class PhoneNumDecrementWidget extends StatelessWidget {
  final AddPlaceController controller;
  final int index;

  const PhoneNumDecrementWidget(
      {super.key, required this.controller, required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.removePhoneItem(index);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.colors.selectedCard,
        ),
        child: const AppIcon(
          AppIcons.minus,
          color: Colors.red,
          size: 20,
        ),
      ),
    );
  }
}
