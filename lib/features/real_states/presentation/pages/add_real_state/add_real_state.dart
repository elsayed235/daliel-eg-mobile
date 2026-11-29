part of 'add_real_state_imports.dart';

@RoutePage(name: "AddRealStateRoute")
class AddRealState extends StatefulWidget {
  const AddRealState({super.key});

  @override
  State<AddRealState> createState() => _AddRealStateState();
}

class _AddRealStateState extends State<AddRealState> {
  AddRealStateController controller = AddRealStateController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: Translate.of(context).addNewRealEState,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Form(
            key: controller.formKey,
            child: Column(
              children: [
                PlacesHeaderWidget(
                    title: Translate.of(context).realEstateImage),
                RealEStateImageWidget(
                  observable: controller.imageObs,
                  addImage: () => controller.addImages(context),
                ),
                PlacesHeaderWidget(title: Translate.of(context).realEstateName),
                GenericTextField(
                  fillColor: context.colors.surface,
                  fieldTypes: FieldTypes.normal,
                  type: TextInputType.name,
                  action: TextInputAction.next,
                  controller: controller.titleController,
                  validate: (value) => value!.validateEmpty(),
                  hint: Translate.of(context).realEstateName,
                  margin: const EdgeInsets.only(bottom: 2),
                ),
                PlacesHeaderWidget(title: Translate.of(context).details),
                GenericTextField(
                  fillColor: context.colors.surface,
                  fieldTypes: FieldTypes.rich,
                  type: TextInputType.multiline,
                  max: 5,
                  action: TextInputAction.newline,
                  controller: controller.descController,
                  validate: (value) => value!.validateEmpty(),
                  hint: Translate.of(context).details,
                  margin: const EdgeInsets.only(bottom: 2),
                ),
                const SizedBox(height: 16),
                SelectTypeWidget(
                  observable: controller.typeObs,
                ),
                ObsValueConsumer(
                  observable: controller.typeObs,
                  builder: (context, typeValue) => AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    child: typeValue.isEven
                        ? ObsValueConsumer<bool>(
                            observable: controller.isFurnishedApartment,
                            builder: (context, furnished) => Container(
                              margin: const EdgeInsets.only(top: 12),
                              padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
                              decoration: BoxDecoration(
                                color: context.colors.surface,
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                border: Border.all(color: context.colors.borderColor),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      Translate.of(context).furnished,
                                      style: AppTextStyle.s14_w500(color: context.colors.ink),
                                    ),
                                  ),
                                  Switch(
                                    value: furnished,
                                    activeColor: Colors.white,
                                    activeTrackColor: context.colors.primary,
                                    onChanged: (v) {
                                      controller.isFurnishedApartment.setValue(v);
                                      controller.isFurnishedApartment.refresh();
                                    },
                                  ),
                                ],
                              ),
                            ),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ),
                RealStateDetailFields(
                  price: controller.priceController,
                  area: controller.areaController,
                  rooms: controller.roomsController,
                  bathrooms: controller.bathroomsController,
                  floor: controller.floorController,
                ),
                PlacesHeaderWidget(
                  title: Translate.of(context).location_on_map,
                ),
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
                      suffixIcon: AppIcon(
                        AppIcons.myLocation,
                        size: 20,
                        color: context.colors.primary,
                      ),
                      margin: const EdgeInsets.only(bottom: 2),
                      onTab: () => controller.onLocationClick(context),
                    );
                  },
                ),
                PlacesHeaderWidget(title: Translate.of(context).mobile_number),
                GenericTextField(
                  fieldTypes: FieldTypes.normal,
                  controller: controller.phoneController,
                  type: TextInputType.phone,
                  action: TextInputAction.next,
                  validate: (value) => value!.validatePhone(),
                  fillColor: context.colors.surface,
                  hint: Translate.of(context).mobile_number,
                  margin: const EdgeInsets.only(bottom: 2),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: AppTextButton.minCustom(
          onPressed: () => controller.addRealState(context),
          text: Translate.of(context).add,
          bgColor: context.colors.primary,
          txtColor: context.colors.white,
        ),
      ),
    );
  }
}
