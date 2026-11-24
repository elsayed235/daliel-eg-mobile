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
            GenericTextField(
              fillColor: context.colors.selectedCard,
              fieldTypes: FieldTypes.clickable,
              type: TextInputType.name,
              onTab: () => controller.pickImage(context),
              action: TextInputAction.next,
              validate: (value) {},
              hint: Translate.of(context).placeImage,
              margin: const EdgeInsets.only(bottom: 10),
              suffixIcon: AppIcon(
                AppIcons.camera,
                color: context.colors.primary,
              ),
            ),
            ObsValueConsumer<File?>(
              observable: controller.imageObs,
              builder: (context, state) {
                if (state == null) {
                  return Container();
                }
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Stack(
                    alignment: AlignmentDirectional.topEnd,
                    children: [
                      Container(
                        height: 100,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: FileImage(state),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          controller.imageObs.setValue(null);
                          controller.imageObs.refresh();
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: AppIcon(
                            AppIcons.close,
                            color: Colors.red,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            PlacesHeaderWidget(title: Translate.of(context).offerName),
            GenericTextField(
              fillColor: context.colors.selectedCard,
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
              fillColor: context.colors.selectedCard,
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
