part of 'edit_real_state_imports.dart';

@RoutePage(name: "EditRealStateRoute")
class EditRealState extends StatefulWidget {
  final RealStateModel model;
  const EditRealState({super.key, required this.model});

  @override
  State<EditRealState> createState() => _EditRealStateState();
}

class _EditRealStateState extends State<EditRealState> {
   EditRealStateController controller = EditRealStateController();

   @override
  void initState() {
    controller.setDefaultData(widget.model);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  DefaultAppBar(
        title: Translate.of(context).editRealEstate,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 10.h),
        children: [
          Form(
            key: controller.formKey,
            child: Column(
              children: [
                 PlacesHeaderWidget(title:Translate.of(context).realEstateImage ),
                EditRealEstateImagesWidget(controller: controller,),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => controller.pickImage(context),
                  child: Container(
                    height: 52,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: context.colors.primarySoft,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppIcon(AppIcons.camera, size: 20, color: context.colors.primary),
                        const SizedBox(width: 8),
                        Text(
                          Translate.of(context).realEstateImage,
                          style: AppTextStyle.s14_w500(color: context.colors.primary),
                        ),
                      ],
                    ),
                  ),
                ),
                 PlacesHeaderWidget(title:Translate.of(context).realEstateName ),
                GenericTextField(
                  fillColor: context.colors.surface,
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
                  fillColor: context.colors.surface,
                  fieldTypes: FieldTypes.normal,
                  type: TextInputType.name,
                  action: TextInputAction.next,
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
                RealStateDetailFields(
                  price: controller.priceController,
                  area: controller.areaController,
                  rooms: controller.roomsController,
                  bathrooms: controller.bathroomsController,
                  floor: controller.floorController,
                ),
                PlacesHeaderWidget(
                    title: Translate.of(context).location_on_map),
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
                  fillColor: context.colors.surface,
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
          onPressed: () => controller.editRealState(widget.model.id,context),
          text: Translate.of(context).save,
          bgColor: context.colors.primary,
          txtColor: context.colors.white,
        ),
      ),
    );
  }
}
