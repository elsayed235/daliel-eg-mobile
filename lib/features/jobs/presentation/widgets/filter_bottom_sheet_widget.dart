import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/location_cubit/location_cubit.dart';
import 'package:flutter_tdd/features/jobs/presentation/widgets/price_range_slider_widget.dart';

class FilterBottomSheetWidget extends StatelessWidget {
  final TextEditingController jobFiledController;
  final TextEditingController locationFiledController;
  final ObsValue<RangeValues?> rangeValueObs;
  final LocationCubit locationCubit;
  final GlobalKey<FormState> formKey;
  final Function() onApplyFilter;
  final Function() onLocationClick;

  const FilterBottomSheetWidget(
      {super.key,
      required this.jobFiledController,
      required this.rangeValueObs,
      required this.onApplyFilter,
      required this.onLocationClick,
      required this.locationFiledController,
      required this.locationCubit,
      required this.formKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
      ),
      child: Form(
        key: formKey,
        child: ListView(
          children: [
            GenericTextField(
              controller: jobFiledController,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.text,
              label: Translate.of(context).job,
              action: TextInputAction.done,
              margin: const EdgeInsets.only(top: 25),
              validate: (value) => value?.validateEmpty(),
            ),
            Gaps.vGap20,
            BlocConsumer<LocationCubit, LocationState>(
              bloc: locationCubit,
              listener: (context, state) {
                locationFiledController.text = state.model?.address ?? "";
                locationCubit.onLocationUpdated(state.model!);
              },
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
                  onTab: onLocationClick,
                );
              },
            ),
            Gaps.vGap20,
            ObsValueConsumer(
                observable: rangeValueObs,
                builder: (context, values) {
                  return Row(
                    children: [
                      Text(
                        "${Translate.of(context).salary_values}: ",
                        style:
                            AppTextStyle.s16_w500(color: context.colors.black),
                      ),
                      Gaps.hGap10,
                      Text(
                        Translate.of(context).from,
                        style:
                            AppTextStyle.s16_w500(color: context.colors.black),
                      ),
                      Text(
                        " ${values!.start.toInt()}",
                        style: AppTextStyle.s16_w500(
                            color: context.colors.primary),
                      ),
                      Gaps.hGap5,
                      Text(
                        Translate.of(context).to,
                        style:
                            AppTextStyle.s16_w500(color: context.colors.black),
                      ),
                      Text(
                        " ${values.end.toInt()}",
                        style: AppTextStyle.s16_w500(
                            color: context.colors.primary),
                      ),
                    ],
                  );
                }),
            Gaps.vGap15,
            PriceRangeSliderWidget(rangeValueObs: rangeValueObs),
            Gaps.vGap32,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppTextButton.minCustom(
                  text: Translate.of(context).apply_filter,
                  onPressed: onApplyFilter,
                  bgColor: context.colors.primary,
                  maxHeight: 50,
                  txtColor: context.colors.white,
                ),
                Gaps.hGap15,
                AppTextButton.minCustom(
                  text: Translate.of(context).cancel,
                  onPressed: (){
                    Navigator.pop(context);
                    jobFiledController.clear();
                    locationFiledController.clear();
                  } ,
                  bgColor: context.colors.primary,
                  maxHeight: 50,
                  txtColor: context.colors.white,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
