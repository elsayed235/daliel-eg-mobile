part of 'add_place_w_imports.dart';

class PlacePhoneNumbersView extends StatelessWidget {
  final AddPlaceController controller;

  const PlacePhoneNumbersView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ObsValueConsumer<List<TextEditingController>>(
      observable: controller.phonesObs,
      builder: (context, phones) => Column(
        children: List.generate(
          phones.length,
          (index) => Row(
            children: [
              Expanded(
                child: GenericTextField(
                  fieldTypes: FieldTypes.normal,
                  controller: phones[index],
                  type: TextInputType.phone,
                  action: TextInputAction.next,
                  validate: (value) =>value!.validateEmpty(),
                  fillColor: context.colors.selectedCard,
                  hint: Translate.of(context).mobile_number,
                  margin: const EdgeInsets.only(bottom: 10),
                ),
              ),
              const SizedBox(width: 10),
              Visibility(
                visible: index != 0,
                replacement: PhoneNumIncrementWidget(
                  controller: controller,
                ),
                child: PhoneNumDecrementWidget(
                  controller: controller,
                  index: index,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
