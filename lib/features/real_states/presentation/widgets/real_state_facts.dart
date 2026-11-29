import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/features/real_states/data/models/real_state_model/real_state_model.dart';
import 'package:intl/intl.dart';

/// The facts a property is judged on: area, rooms, bathrooms, floor.
///
/// None of these existed on the server until now, so a listing could only
/// show a title and a photo. The row hides itself when nothing is filled in.
class RealStateFacts extends StatelessWidget {
  final RealStateModel model;

  const RealStateFacts({super.key, required this.model});

  static final NumberFormat _format = NumberFormat.decimalPattern('en');

  static String price(num value, BuildContext context) =>
      '${_format.format(value)} ${Translate.of(context).market_egp}';

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final facts = <(String, String)>[
      if ((model.area ?? 0) > 0) (AppIcons.grid, t.re_area(model.area!)),
      if ((model.rooms ?? 0) > 0) (AppIcons.home, t.re_rooms(model.rooms!)),
      if ((model.bathrooms ?? 0) > 0) (AppIcons.shapes, t.re_bathrooms(model.bathrooms!)),
      if ((model.floor ?? 0) > 0) (AppIcons.building, t.re_floor(model.floor!)),
    ];
    if (facts.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(5, 6, 5, 0),
      child: Wrap(
        spacing: 8,
        runSpacing: 6,
        children: [
          for (final (icon, label) in facts)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: colors.offWhite,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(icon, size: 13, color: colors.textColor),
                  const SizedBox(width: 5),
                  Text(label, style: AppTextStyle.s11_w500(color: colors.ink)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
