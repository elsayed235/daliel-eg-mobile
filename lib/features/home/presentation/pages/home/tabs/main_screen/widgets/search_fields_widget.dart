part of 'main_screen_w_imports.dart';

class SearchFieldsWidget extends StatelessWidget {
  final MainScreenController controller;
  final MainScreenViews mainScreenView;

  const SearchFieldsWidget({super.key, required this.controller, required this.mainScreenView});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenericTextField(
          hint: Translate.of(context).findFavoritePlaceAroundLocation,
          prefixIcon: Transform.scale(
            scale: 0.4,
            child: SvgPicture.asset(Res.search,color: context.colors.textColor),
          ),
          fillColor: context.colors.surface,
          enableBorderColor:  const Color(0xffF2F4F7),
          contentPadding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10).r,
          margin: const EdgeInsets.only(top: 7).r,
          fieldTypes: FieldTypes.clickable,
          radius: BorderRadius.circular(30),
          onTab: () => AutoRouter.of(context).push(const FilterRoute()),
          type: TextInputType.name,
          action: TextInputAction.search,
          validate: (value) => value!.noValidate(),
        ),
        if (mainScreenView == MainScreenViews.maps)
          BlocConsumer<LocationCubit, LocationState>(
            bloc: controller.locationCubit,
            listener: (context, state) {
              controller.searchByLocation.text = state.model?.address ?? "";
              controller.locationCubit.onLocationUpdated(state.model!);
              controller.reCallData();
            },
            builder: (context, state) {
              return GenericTextField(
                hint: Translate.of(context).selectLocation,
                prefixIcon: AppIcon(AppIcons.location, color: context.colors.greyWhite),
                fillColor: context.colors.surface,
                contentPadding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10).r,
                controller: controller.searchByLocation,
                margin: const EdgeInsets.only(top: 8).r,
                fieldTypes: FieldTypes.clickable,
                type: TextInputType.name,
                action: TextInputAction.search,
                onTab: () => controller.onLocationClick(context),
                validate: (value) => value!.noValidate(),
              );
            },
          )
      ],
    );
  }
}
