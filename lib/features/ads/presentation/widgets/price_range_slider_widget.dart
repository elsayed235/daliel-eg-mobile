
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

class PriceRangeSliderWidget extends StatelessWidget {
  final ObsValue<RangeValues?> rangeValueObs;
  const PriceRangeSliderWidget({super.key, required this.rangeValueObs,});

  @override
  Widget build(BuildContext context) {

    return ObsValueConsumer(
        observable: rangeValueObs,
        builder: (context, values) {
          RangeLabels labels =   RangeLabels( "${values!.start.toInt()} LE",
              "${values.end.toInt()} LE");
          return SliderTheme(
            data: SliderThemeData(
                trackHeight: 10,
                thumbColor: context.colors.white,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 50)
            ),
            child: RangeSlider(
                values: values,
                min: 0,
                max: 1000000,
                divisions: 500,
                labels: labels,
                inactiveColor: context.colors.greyWhite.withOpacity(0.3),
                onChanged: (newValue) => duringSlide(newValue,rangeValueObs)),
          );
        },);
  }
  void duringSlide(RangeValues newValue, ObsValue<RangeValues?> rangeValueObs) {
   rangeValueObs.setValue(newValue);
   rangeValueObs.refresh();
  }
}
