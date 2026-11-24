part of 'edit_place_w_imports.dart';
class EditPlacePhoneNumbers extends StatelessWidget {
  final EditPlacesController controller;
  const EditPlacePhoneNumbers({super.key, required this.controller});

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
                  validate: (value) =>value!.validatePhone(),
                  fillColor: context.colors.selectedCard,
                  hint: Translate.of(context).mobile_number,
                  margin: const EdgeInsets.only(bottom: 10),
                ),
              ),
              const SizedBox(width: 10),
              Visibility(
                visible: index != 0,
                replacement: InkWell(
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
                  ),),
                child: InkWell(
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
                ),
              ),
            ],
          ),
        ),
      ),
    );;
  }
}
