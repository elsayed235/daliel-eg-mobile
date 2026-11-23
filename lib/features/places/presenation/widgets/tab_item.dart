import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class TabItemWidget extends StatelessWidget {
  final String title;

  final ObsValue<int> bloc;

  final int value;

  const TabItemWidget({super.key, required this.value, required this.title, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => bloc.setValue(value),
      child: Container(
        height: 30,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: bloc.getValue() == value ? context.colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(60),
        ),
        child: Text(
          title,
          style: AppTextStyle.s12_w700(
            color: bloc.getValue() == value ? context.colors.black : context.colors.textColor,
          ),
        ),
      ),
    );
  }
}
