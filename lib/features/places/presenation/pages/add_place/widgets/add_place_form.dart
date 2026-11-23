part of 'add_place_w_imports.dart';

class AddPlaceForm extends StatelessWidget {
  final AddPlaceController controller;

  const AddPlaceForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      children: [
        Form(
          key: controller.formKey,
          child: Column(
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
                suffixIcon: Icon(
                  Icons.camera_alt,
                  color: context.colors.primary,
                ),
              ),
              PlaceImageView(controller: controller),
              PlacesHeaderWidget(title: Translate.of(context).placeName),
              GenericTextField(
                fillColor: context.colors.selectedCard,
                fieldTypes: FieldTypes.normal,
                type: TextInputType.name,
                action: TextInputAction.next,
                controller: controller.name,
                // controller: registerController.firstName,
                validate: (value) {},
                hint: Translate.of(context).placeName,
                margin: const EdgeInsets.only(bottom: 10),
              ),
              PlacesHeaderWidget(title: Translate.of(context).description),
              GenericTextField(
                fieldTypes: FieldTypes.rich,
                type: TextInputType.multiline,
                max: 6,
                action: TextInputAction.newline,
                controller: controller.description,
                validate: (value) => value!.validateEmpty(),
                fillColor: context.colors.selectedCard,
                hint: Translate.of(context).description,
                margin: const EdgeInsets.only(bottom: 10),
              ),
              PlacesHeaderWidget(title: Translate.of(context).mobile_number),
              PlacePhoneNumbersView(
                controller: controller,
              ),
              OptionsWidget(
                controller: controller,
              ),
              Row(
                children: [
                  Expanded(
                      child: Column(children: [
                    PlacesHeaderWidget(title: Translate.of(context).workTimeFrom),
                    ObsValueConsumer(
                      observable: controller.timeFromObs,
                      builder: (context, value) => GenericTextField(
                        fieldTypes: FieldTypes.clickable,
                        controller: controller.timeFrom,
                        onTab: () => controller.setStartTime(context),
                        type: TextInputType.datetime,
                        action: TextInputAction.next,
                        validate: (value) {},
                        fillColor: context.colors.selectedCard,
                        hint: Translate.of(context).workTimeFrom,
                        margin: const EdgeInsets.only(bottom: 10),
                        suffixIcon: Icon(
                          Icons.access_time_outlined,
                          color: Colors.grey.withOpacity(0.5),
                        ),
                      ),
                    ),
                  ])),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Column(children: [
                    PlacesHeaderWidget(title: Translate.of(context).workTimeTo),
                    ObsValueConsumer(
                      observable: controller.timeToObs,
                      builder: (context, value) => GenericTextField(
                        fieldTypes: FieldTypes.clickable,
                        // controller: registerController.phoneNumber,
                        type: TextInputType.datetime,
                        action: TextInputAction.next,
                        validate: (value) {},
                        controller: controller.timeTo,
                        fillColor: context.colors.selectedCard,
                        hint: Translate.of(context).workTimeTo,
                        onTab: () => controller.setFinishTime(
                          context,
                        ),
                        margin: const EdgeInsets.only(bottom: 10),
                        suffixIcon: Icon(
                          Icons.access_time_outlined,
                          color: Colors.grey.withOpacity(0.5),
                        ),
                      ),
                    ),
                  ]))
                ],
              ),
              PlacesHeaderWidget(title: Translate.of(context).address),
              GenericTextField(
                fieldTypes: FieldTypes.normal,
                type: TextInputType.streetAddress,
                action: TextInputAction.next,
                validate: (value) => value!.validateEmpty(),
                fillColor: context.colors.selectedCard,
                controller: controller.address,
                hint: Translate.of(context).address,
                margin: const EdgeInsets.only(bottom: 10),
              ),
              PlacesHeaderWidget(title: Translate.of(context).location_on_map),
              BlocConsumer<LocationCubit, LocationState>(
                bloc: controller.locationCubit,
                listener: (context, state) {
                  controller.location.text = state.model?.address ?? "";
                  controller.locationCubit.onLocationUpdated(state.model!);
                },
                builder: (context, state) {
                  return GenericTextField(
                    fieldTypes: FieldTypes.clickable,
                    hint: Translate.of(context).location_on_map,
                    controller: controller.location,
                    validate: (value) => value!.validateEmpty(),
                    type: TextInputType.text,
                    action: TextInputAction.next,
                    fillColor: context.colors.selectedCard,
                    suffixIcon: Icon(
                      Icons.my_location,
                      size: 20,
                      color: context.colors.primary,
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    onTab: () => controller.onLocationClick(context),
                  );
                },
              ),
            ],
          ),
        ),
        PlacesHeaderWidget(title: Translate.of(context).facebookLink),
        GenericTextField(
          fieldTypes: FieldTypes.normal,
          type: TextInputType.text,
          action: TextInputAction.next,
          controller: controller.facebook,
          validate: (value) => value!.noValidate(),
          fillColor: context.colors.selectedCard,
          hint: Translate.of(context).facebookLink,
          margin: const EdgeInsets.only(bottom: 10),
        ),
        PlacesHeaderWidget(title: Translate.of(context).twitterLink),
        GenericTextField(
          fieldTypes: FieldTypes.normal,
          type: TextInputType.text,
          action: TextInputAction.next,
          controller: controller.twitter,
          validate: (value) => value!.noValidate(),
          fillColor: context.colors.selectedCard,
          hint: Translate.of(context).twitterLink,
          margin: const EdgeInsets.only(bottom: 10),
        ),
        PlacesHeaderWidget(title: Translate.of(context).instagramLink),
        GenericTextField(
          fieldTypes: FieldTypes.normal,
          type: TextInputType.text,
          action: TextInputAction.next,
          controller: controller.instagram,
          validate: (value) => value!.noValidate(),
          fillColor: context.colors.selectedCard,
          // controller: registerController.passwordConfirm,
          hint: Translate.of(context).instagramLink,
          margin: const EdgeInsets.only(bottom: 10),
        ),
        PlacesHeaderWidget(title: Translate.of(context).whatsappNumber),
        GenericTextField(
          controller: controller.whatsUp,
          fieldTypes: FieldTypes.normal,
          type: TextInputType.phone,
          action: TextInputAction.next,
          validate: (value) => value!.noValidate(),
          fillColor: context.colors.selectedCard,
          hint: Translate.of(context).whatsappNumber,
          margin: const EdgeInsets.only(bottom: 10),
        ),
      ],
    );
  }
}
