import 'package:flutter/widgets.dart';
import 'package:flutter_tdd/core/localization/translate.dart';

/// "الآن" / "منذ 5 دقيقة" / "2025-04-11" for an ISO-8601 timestamp.
///
/// Used by notifications and by marketplace listings, so a date reads the same
/// wherever it appears. Falls back to the raw string when the server sends
/// something that is not a date.
class RelativeDate {
  RelativeDate._();

  static String format(String raw, BuildContext context) {
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) return raw;
    final t = Translate.of(context);
    final diff = DateTime.now().difference(parsed);
    if (diff.isNegative) return _ymd(parsed);
    if (diff.inMinutes < 1) return t.notify_just_now;
    if (diff.inMinutes < 60) return t.notify_minutes_ago(diff.inMinutes);
    if (diff.inHours < 24) return t.notify_hours_ago(diff.inHours);
    if (diff.inDays < 30) return t.notify_days_ago(diff.inDays);
    return _ymd(parsed);
  }

  static String _ymd(DateTime d) =>
      '${d.year}-${_two(d.month)}-${_two(d.day)}';

  static String _two(int value) => value.toString().padLeft(2, '0');
}
