part of 'add_place_w_imports.dart';

class OptionsWidget extends StatelessWidget {
  final AddPlaceController controller ;
  const OptionsWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PlacesHeaderWidget(title: Translate.of(context).cat),
        BaseFormOption<CatModel, String>(
          hintText: Translate.of(context).cat,
          bottomSheetTitle: Translate.of(context).cat,
          showSearch: true,
          showDecoration: true,
          isMultiple: false,
          onClearPressed: () => controller.selectedCats = [],
          onSaveValue: (values, iMultiple)  {
            controller.selectedCats = [];
            controller.selectedCats = values!;
            controller.selectedSubCatsObs.setValue([]);
            controller.subCatsRequester.clear();
            controller.subCatsRequester.request();
          },
          optionsRequester: BaseOptionsRequester(
              isRemotelySearch: true,
              immediatelyRequestOptions: true,
              optionMatcher: StringOptionMatcher(stringGetter: (item) => item.id.toString()),
              fetcher: (c) => controller.catsRequester.request()
          ),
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
        ObsValueConsumer(
          observable: controller.selectedSubCatsObs,
          builder: (context, cats) {
            return BaseFormOption<CatModel, String>(
              hintText: Translate.of(context).subCat,
              bottomSheetTitle: Translate.of(context).subCat,
              showSearch: true,
              showDecoration: true,
              isMultiple: false,
              onClearPressed: () => controller.selectedSubCatsObs.setValue([]),
              onSaveValue: (values, iMultiple) {
                controller.selectedSubCatsObs.setValue(values??[]);
              },
              optionsRequester: controller.subCatsRequester,
              selectedItems: cats,
              valueIdGetter: (cat) => cat?.id.toString(),
              valueMainTitleGetter: (cat) => cat?.name,
              selectedOptionBuilder: (list) {
                return BaseOptionsDisplayWidget<CatModel>(
                  selectedOptions: list,
                  titleGetter: (value) => value.name,
                );
              },
            );
          }
        ),
      ],
    );
  }
}
