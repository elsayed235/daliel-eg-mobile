import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/location_cubit/location_cubit.dart';

class LocationFiledWidget extends StatelessWidget {
  final LocationCubit locationCubit;
  final TextEditingController locationFiledController;
  final Function()? onTap;
  final bool? formatAddress;

  const LocationFiledWidget(
      {super.key,
      required this.locationCubit,
      required this.locationFiledController,
      this.onTap,
      this.formatAddress});

  @override
  Widget build(BuildContext context) {
    bool langIsArabic = context.read<DeviceCubit>().state.model.locale == const Locale('ar');
    return BlocConsumer<LocationCubit, LocationState>(
      bloc: locationCubit,
      listener: (context, state) => _afterSelectLocation(state, langIsArabic),
      builder: (context, state) {
        return GenericTextField(
          fieldTypes: FieldTypes.clickable,
          hint: Translate.of(context).location_on_map,
          controller: locationFiledController,
          validate: (value) => value!.validateEmpty(),
          type: TextInputType.text,
          action: TextInputAction.next,
          suffixIcon: AppIcon(
            AppIcons.myLocation,
            size: 20,
            color: context.colors.primary,
          ),
          onTab:  () => getIt<Utilities>().onLocationClick(context, locationCubit),
        );
      },
    );
  }

  void _afterSelectLocation(LocationState state, bool langIsArabic) {
    // print("<<<<<<<<<<<<<<enter>>>>>>>>>>>");
    // if (formatAddress ?? false) {
    //   List<String>? location = state.model?.address.split(', ');
    //   if(langIsArabic){
    //     location = location?.reversed.toList();
    //   }
    //   String? result = location?.sublist(location.length-1, location.length-2).join(',').trim();
    //   print("<<<<<<<<<<<<<<$result>>>>>>>>>>>");
    //   locationFiledController.text = result ?? "";
    // }else{
    //   locationFiledController.text = state.model?.address ?? "";
    // }
    locationFiledController.text = state.model?.address ?? "";
    locationCubit.onLocationUpdated(state.model!);
  }
}
