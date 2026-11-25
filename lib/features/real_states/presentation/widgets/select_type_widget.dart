import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';

/// Rent / Ownership as a two-segment pill switch.
class SelectTypeWidget extends StatelessWidget {
  final ObsValue<int> observable;

  const SelectTypeWidget({super.key, required this.observable});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final labels = [Translate.of(context).rent, Translate.of(context).ownerShip];
    return ObsValueConsumer<int>(
      observable: observable,
      builder: (context, type) => Container(
        height: 48,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: colors.borderColor),
        ),
        child: Row(
          children: [
            for (var i = 0; i < labels.length; i++)
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    observable.setValue(i);
                    observable.refresh();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: type == i ? colors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      labels[i],
                      style: AppTextStyle.s14_w500(color: type == i ? Colors.white : colors.textColor)
                          .copyWith(fontWeight: type == i ? FontWeight.w600 : FontWeight.w500),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
