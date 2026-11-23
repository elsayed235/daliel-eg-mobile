part of 'edit_place_w_imports.dart';

class EditPlaceForm extends StatelessWidget {
  final EditPlacesController controller;
  final PlaceModel model ;

  const EditPlaceForm({super.key, required this.controller, required this.model});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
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
          ObsValueConsumer<File?>(
            observable: controller.image,
            builder: (context, state) {
              if (state == null) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CachedImage(
                      alignment: Alignment.center,
                      url: controller.placeImage!,
                      height: 100,
                      width: 100,
                    ),
                  ],
                );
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
                        controller.image.setValue(null);
                        controller.image.refresh();
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.clear,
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
          EditPlacePhoneNumbers(
            controller: controller,
          ),
          PlacesHeaderWidget(title: Translate.of(context).cat),
          BaseFormOption<CatModel, String>(
            hintText: model.catName??"",
            bottomSheetTitle: Translate.of(context).cat,
            showSearch: true,
            showDecoration: true,
            isMultiple: false,
            onClearPressed: () => controller.selectedCats = [],
            onSaveValue: (values, iMultiple) {
              controller.selectedCats = [];
              controller.selectedCats = values!;
              controller.subCatsObs.setValue(true);
              controller.subCatsRequester.request();
            },
            optionsRequester: BaseOptionsRequester(
                isRemotelySearch: true,
                immediatelyRequestOptions: true,
                optionMatcher: StringOptionMatcher(stringGetter: (item) => item.id.toString()),
                fetcher: (c) => controller.catsRequester.request()),
            selectedItems: controller.selectedCats,
            valueIdGetter: (cat) => cat?.id.toString(),
            valueMainTitleGetter: (service) => service?.name,
            selectedOptionBuilder: (list) {
              return BaseOptionsDisplayWidget<CatModel>(
                selectedOptions: list,
                titleGetter: (value) => value.name,
              );
            },
          ),
          PlacesHeaderWidget(title: Translate.of(context).subCat),
          ObsValueConsumer<bool>(
            observable: controller.subCatsObs,
            builder:(context, value) =>  BaseFormOption<CatModel, String>(
              hintText: !value ? model.subCatName??"" :Translate.of(context).subCat,
              bottomSheetTitle: Translate.of(context).subCat,
              showSearch: true,
              showDecoration: true,
              isMultiple: false,
              onClearPressed: () => controller.selectedSubCats = [],
              onSaveValue: (values, iMultiple) {
                controller.selectedSubCats = [];
                controller.selectedSubCats = values!;
              },
              optionsRequester: controller.subCatsRequester,
              selectedItems: controller.selectedSubCats,
              valueIdGetter: (cat) => cat?.id.toString(),
              valueMainTitleGetter: (cat) => cat?.name,
              selectedOptionBuilder: (list) {
                return BaseOptionsDisplayWidget<CatModel>(
                  selectedOptions: list,
                  titleGetter: (value) => value.name,
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                  child: Column(children: [
                PlacesHeaderWidget(title: Translate.of(context).workTimeFrom),
                GenericTextField(
                  fieldTypes: FieldTypes.clickable,
                  controller: controller.timeFrom,
                  type: TextInputType.datetime,
                  onTab: () => controller.setStartTime(context),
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
              ])),
              const SizedBox(width: 10),
              Expanded(
                  child: Column(children: [
                PlacesHeaderWidget(title: Translate.of(context).workTimeTo),
                GenericTextField(
                  fieldTypes: FieldTypes.clickable,
                  type: TextInputType.datetime,
                  action: TextInputAction.next,
                  onTab: () => controller.setFinishTime(context),
                  validate: (value) {},
                  controller: controller.timeTo,
                  fillColor: context.colors.selectedCard,
                  hint: Translate.of(context).workTimeTo,
                  margin: const EdgeInsets.only(bottom: 10),
                  suffixIcon: Icon(
                    Icons.access_time_outlined,
                    color: Colors.grey.withOpacity(0.5),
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
          PlacesHeaderWidget(title: Translate.of(context).facebookLink),
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            type: TextInputType.visiblePassword,
            action: TextInputAction.next,
            controller: controller.facebook,
            validate: (value) => value!.validateEmpty(),
            fillColor: context.colors.selectedCard,
            hint: Translate.of(context).facebookLink,
            margin: const EdgeInsets.only(bottom: 10),
          ),
          PlacesHeaderWidget(title: Translate.of(context).twitterLink),
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            type: TextInputType.visiblePassword,
            action: TextInputAction.next,
            controller: controller.twitter,
            validate: (value) => value!.validateEmpty(),
            fillColor: context.colors.selectedCard,
            hint: Translate.of(context).twitterLink,
            margin: const EdgeInsets.only(bottom: 10),
          ),
          PlacesHeaderWidget(title: Translate.of(context).instagramLink),
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            type: TextInputType.visiblePassword,
            action: TextInputAction.next,
            controller: controller.instagram,
            validate: (value) => value!.validateEmpty(),
            fillColor: context.colors.selectedCard,
            // controller: registerController.passwordConfirm,
            hint: Translate.of(context).instagramLink,
            margin: const EdgeInsets.only(bottom: 10),
          ),
          PlacesHeaderWidget(title: Translate.of(context).whatsappNumber),
          GenericTextField(
            controller: controller.whatsUp,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.visiblePassword,
            action: TextInputAction.next,
            validate: (value) => value!.validatePhone(),
            fillColor: context.colors.selectedCard,
            hint: Translate.of(context).whatsappNumber,
            margin: const EdgeInsets.only(bottom: 10),
          ),

        ],
      ),
    );
  }
}
