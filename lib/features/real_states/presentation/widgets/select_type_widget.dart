
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class SelectTypeWidget extends StatelessWidget {
  final ObsValue<int> observable ;
  const SelectTypeWidget({super.key,  required this.observable});

  @override
  Widget build(BuildContext context) {
    return   ObsValueConsumer(
      observable: observable,
      builder:(context, type) =>  Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text( Translate.of(context).rent, style: AppTextStyle.s14_w500(color: context.colors.black),),
          Radio(
            value: 0,
            groupValue: type,
            onChanged: (value) {
              observable.setValue(0);
              observable.refresh();
            },
          ),
          Text( Translate.of(context).ownerShip, style: AppTextStyle.s14_w500(color: context.colors.black),),
          Radio(
            value: 1,
            groupValue: type,
            onChanged: (value) {
              observable.setValue(1);
              observable.refresh();
            },
          ),
          const Spacer(),
        ],
      ),
    );

  }
}
