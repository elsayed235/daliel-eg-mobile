part of 'add_place_w_imports.dart';

/// The add-place form split into steps. Each step is its own Form so it can
/// be validated before moving on; the fields and their settings are the same
/// as the old single long form.
class AddPlaceStepBasic extends StatelessWidget {
  final AddPlaceController controller;

  const AddPlaceStepBasic({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PlacesHeaderWidget(title: Translate.of(context).placeImage),
        GenericTextField(
          fillColor: context.colors.surface,
          fieldTypes: FieldTypes.clickable,
          type: TextInputType.name,
          onTab: () => controller.pickImage(context),
          action: TextInputAction.next,
          validate: (value) {},
          hint: Translate.of(context).placeImage,
          margin: const EdgeInsets.only(bottom: 10),
          suffixIcon: AppIcon(AppIcons.camera, color: context.colors.primary),
        ),
        PlaceImageView(controller: controller),
        PlacesHeaderWidget(title: Translate.of(context).placeName),
        GenericTextField(
          fillColor: context.colors.surface,
          fieldTypes: FieldTypes.normal,
          type: TextInputType.name,
          action: TextInputAction.next,
          controller: controller.name,
          validate: (value) => value!.validateEmpty(),
          hint: Translate.of(context).placeName,
          margin: const EdgeInsets.only(bottom: 10),
        ),
        PlacesHeaderWidget(title: Translate.of(context).description),
        GenericTextField(
          fieldTypes: FieldTypes.rich,
          type: TextInputType.multiline,
          max: 5,
          action: TextInputAction.newline,
          controller: controller.description,
          validate: (value) => value!.validateEmpty(),
          fillColor: context.colors.surface,
          hint: Translate.of(context).description,
          margin: const EdgeInsets.only(bottom: 10),
        ),
        OptionsWidget(controller: controller),
      ],
    );
  }
}

class AddPlaceStepContact extends StatelessWidget {
  final AddPlaceController controller;

  const AddPlaceStepContact({super.key, required this.controller});

  Widget _time(BuildContext context, {required bool from}) {
    return Expanded(
      child: Column(
        children: [
          PlacesHeaderWidget(title: from ? Translate.of(context).workTimeFrom : Translate.of(context).workTimeTo),
          ObsValueConsumer(
            observable: from ? controller.timeFromObs : controller.timeToObs,
            builder: (context, value) => GenericTextField(
              fieldTypes: FieldTypes.clickable,
              controller: from ? controller.timeFrom : controller.timeTo,
              onTab: () => from ? controller.setStartTime(context) : controller.setFinishTime(context),
              type: TextInputType.datetime,
              action: TextInputAction.next,
              validate: (value) {},
              fillColor: context.colors.surface,
              hint: from ? Translate.of(context).workTimeFrom : Translate.of(context).workTimeTo,
              margin: const EdgeInsets.only(bottom: 10),
              suffixIcon: AppIcon(AppIcons.clock, color: context.colors.primary),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PlacesHeaderWidget(title: Translate.of(context).mobile_number),
        PlacePhoneNumbersView(controller: controller),
        PlacesHeaderWidget(title: Translate.of(context).whatsappNumber),
        GenericTextField(
          controller: controller.whatsUp,
          fieldTypes: FieldTypes.normal,
          type: TextInputType.phone,
          action: TextInputAction.next,
          validate: (value) => value!.noValidate(),
          fillColor: context.colors.surface,
          hint: Translate.of(context).whatsappNumber,
          margin: const EdgeInsets.only(bottom: 10),
        ),
        Row(
          children: [
            _time(context, from: true),
            const SizedBox(width: 10),
            _time(context, from: false),
          ],
        ),
      ],
    );
  }
}

class AddPlaceStepLocation extends StatelessWidget {
  final AddPlaceController controller;

  const AddPlaceStepLocation({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PlacesHeaderWidget(title: Translate.of(context).address),
        GenericTextField(
          fieldTypes: FieldTypes.normal,
          type: TextInputType.streetAddress,
          action: TextInputAction.next,
          validate: (value) => value!.validateEmpty(),
          fillColor: context.colors.surface,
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
              fillColor: context.colors.surface,
              suffixIcon: AppIcon(AppIcons.myLocation, size: 20, color: context.colors.primary),
              margin: const EdgeInsets.only(bottom: 10),
              onTab: () => controller.onLocationClick(context),
            );
          },
        ),
      ],
    );
  }
}

class AddPlaceStepSocial extends StatelessWidget {
  final AddPlaceController controller;

  const AddPlaceStepSocial({super.key, required this.controller});

  Widget _field(BuildContext context, String title, TextEditingController c) {
    return Column(
      children: [
        PlacesHeaderWidget(title: title),
        GenericTextField(
          fieldTypes: FieldTypes.normal,
          type: TextInputType.url,
          action: TextInputAction.next,
          controller: c,
          validate: (value) => value!.noValidate(),
          fillColor: context.colors.surface,
          hint: title,
          margin: const EdgeInsets.only(bottom: 10),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    return Column(
      children: [
        _field(context, t.facebookLink, controller.facebook),
        _field(context, t.twitterLink, controller.twitter),
        _field(context, t.instagramLink, controller.instagram),
      ],
    );
  }
}
