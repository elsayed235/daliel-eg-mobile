part of 'add_offer_w_imports.dart';

class AddOffersInputs extends StatelessWidget {
  final AddOfferController controller;

  const AddOffersInputs({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: Form(
        key: controller.formKey,
        child: ListView(
          children: [
            PlacesHeaderWidget(title: Translate.of(context).placeImage),
            SinglePhotoPicker(observable: controller.imageObs, onPick: () => controller.pickImage(context)),
            PlacesHeaderWidget(title: Translate.of(context).offerName),
            GenericTextField(
              fillColor: context.colors.surface,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.name,
              action: TextInputAction.next,
              controller: controller.name,
              // controller: registerController.firstName,
              validate: (value) {},
              hint: Translate.of(context).offerName,
              margin: const EdgeInsets.only(bottom: 10),
            ),
            PlacesHeaderWidget(title: Translate.of(context).duration),
            GenericTextField(
              onTab: () => controller.selectDate(context),
              fillColor: context.colors.surface,
              fieldTypes: FieldTypes.clickable,
              type: TextInputType.name,
              action: TextInputAction.next,
              controller: controller.dateController,
              validate: (value) => value!.validateEmpty(),
              suffixIcon: InkWell(
                onTap: () => controller.selectDate(context),
                child: AppIcon(
                  AppIcons.calendar,
                  color: context.colors.primary,
                ),
              ),
              hint: Translate.of(context).duration,
              margin: const EdgeInsets.only(bottom: 10),
            ),
          ],
        ),
      ),
    );
  }
}
