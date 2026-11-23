import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/custom_tab_widget.dart';

class CustomTabBar extends StatelessWidget {
  final ObsValue<int> observable;
  final void Function(int index) onTap;
  final String firstVal;

  final String secondVal;

  const CustomTabBar({
    super.key,
    required this.observable,
    required this.onTap,
    required this.firstVal,
    required this.secondVal,
  });

  @override
  Widget build(BuildContext context) {
    return ObsValueConsumer<int>(
      observable: observable,
      builder: (context, tab) => Container(
        margin: const EdgeInsets.only(bottom: 10, right: 15, left: 15),
        padding: const EdgeInsets.all(4),
        height: 45,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: context.colors.cardPrimary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomTabWidget(
              selected: tab == 1,
              title: firstVal,
              index: 1,
              onTap: () => onTap(1),
            ),
            Gaps.hGap8,
            CustomTabWidget(
              selected: tab == 2,
              title: secondVal,
              index: 2,
              onTap: () => onTap(2),
            ),
          ],
        ),
      ),
    );
  }
}
