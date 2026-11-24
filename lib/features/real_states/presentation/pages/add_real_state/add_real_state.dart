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
        padding: EdgeInsets.symmetric(horizontal: 10.h),
        children: [
          Form(
            key: controller.formKey,
            child: Column(
              children: [
                PlacesHeaderWidget(
                    title: Translate.of(context).realEstateImage),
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
                RealEStateImageWidget(
                  observable: controller.imageObs,
                  addImage: () => controller.addImages(context),
                ),
                PlacesHeaderWidget(title: Translate.of(context).realEstateName),
                GenericTextField(
                  fillColor: context.colors.selectedCard,
                  fieldTypes: FieldTypes.normal,
                  type: TextInputType.name,
                  action: TextInputAction.next,
                  controller: controller.titleController,
                  validate: (value) => value!.validateEmpty(),
                  hint: Translate.of(context).realEstateName,
                  margin: const EdgeInsets.only(bottom: 10),
                ),
                PlacesHeaderWidget(title: Translate.of(context).details),
                GenericTextField(
                  fillColor: context.colors.selectedCard,
                  fieldTypes: FieldTypes.rich,
                  type: TextInputType.multiline,
                  max: 5,
                  action: TextInputAction.newline,
                  controller: controller.descController,
                  validate: (value) => value!.validateEmpty(),
                  hint: Translate.of(context).details,
                  margin: const EdgeInsets.only(bottom: 10),
                ),
                SelectTypeWidget(
                  observable: controller.typeObs,
                ),
                ObsValueConsumer(
                  observable: controller.typeObs,
                  builder: (context, typeValue) => Visibility(
                    visible: typeValue.isEven,
                    child: ObsValueConsumer(
                      observable: controller.isFurnishedApartment,
                      builder: (context, isFurnishedApartment) => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ObsValueConsumer<bool>(
                            observable: controller.isFurnishedApartment,
                            builder: (context, obsVale) => Checkbox(
                              side: BorderSide(
                                  color:
                                      context.colors.greyWhite.withOpacity(0.5),
                                  width: 1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              value: obsVale,
                              activeColor: context.colors.primary,
                              checkColor: context.colors.white,
                              onChanged: (bool? value) {
                                controller.isFurnishedApartment
                                    .setValue(!obsVale);
                                controller.isFurnishedApartment.refresh();
                              },
                            ),
                          ),
                          Text(
                            Translate.of(context).furnished,
                            style: AppTextStyle.s14_w500(
                              color: context.colors.black,
                            ),
                          ),
                          const Spacer()
                        ],
                      ),
                    ),
                  ),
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
                      fillColor: context.colors.selectedCard,
                      suffixIcon: AppIcon(
                        AppIcons.myLocation,
                        size: 20,
                        color: context.colors.primary,
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 10),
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
                  fillColor: context.colors.selectedCard,
                  hint: Translate.of(context).mobile_number,
                  margin: const EdgeInsets.only(bottom: 10),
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
