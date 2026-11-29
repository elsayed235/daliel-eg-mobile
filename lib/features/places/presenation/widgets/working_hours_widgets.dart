import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/features/home/data/models/working_hour_model/working_hour_model.dart';

/// "Open now" / "Closed now".
///
/// Only shown when the server actually knows — a place that has not filled in
/// its hours gets no badge at all, because "closed" and "we don't know" are
/// very different things to tell someone deciding whether to drive over.
class OpenNowBadge extends StatelessWidget {
  final bool isOpen;

  const OpenNowBadge({super.key, required this.isOpen});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = isOpen ? colors.success : colors.error;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            isOpen
                ? Translate.of(context).place_open_now
                : Translate.of(context).place_closed_now,
            style: AppTextStyle.s13_w500(color: color).copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

/// The weekly schedule, with today's row highlighted.
class WorkingHoursTile extends StatelessWidget {
  final List<WorkingHourModel> hours;

  const WorkingHoursTile({super.key, required this.hours});

  /// Dart's `DateTime.weekday` is 1 (Mon) … 7 (Sun); the server uses
  /// 0 (Sun) … 6 (Sat), so Sunday has to wrap.
  static int get _todayIndex => DateTime.now().weekday % 7;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final names = [
      t.sunday,
      t.monday,
      t.tuesday,
      t.wednesday,
      t.thursday,
      t.friday,
      t.saturday,
    ];
    final sorted = List.of(hours)..sort((a, b) => a.day.compareTo(b.day));
    final today = _todayIndex;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIcon(AppIcons.clock, size: 18, color: colors.primary),
              const SizedBox(width: 10),
              Text(
                t.working_hours,
                style: AppTextStyle.s13_w500(color: colors.textColor),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final row in sorted)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  SizedBox(
                    width: 86,
                    child: Text(
                      row.day >= 0 && row.day < names.length ? names[row.day] : '',
                      style: AppTextStyle.s13_w500(
                        color: row.day == today ? colors.ink : colors.textColor,
                      ).copyWith(
                        fontWeight: row.day == today ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                  Text(
                    row.isClosed
                        ? t.closed
                        // Times are LTR even in Arabic.
                        : '${row.from ?? ''} - ${row.to ?? ''}',
                    textDirection: TextDirection.ltr,
                    style: AppTextStyle.s13_w500(
                      color: row.isClosed ? colors.error : colors.ink,
                    ).copyWith(
                      fontWeight: row.day == today ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
