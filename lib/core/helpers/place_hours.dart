import 'package:flutter/widgets.dart';
import 'package:flutter_tdd/core/localization/translate.dart';

/// Formats a place's opening hours as sent by the API, e.g.
/// "09:00 ص :09:00 م" (space before the colon only) or "09:00 ص - 09:00 م".
///
/// - same open and close time → "24 hours"
/// - otherwise "from – to", wrapped in RTL marks so the colon-separated times
///   aren't reordered by the bidi algorithm (they rendered jumbled).
String formatPlaceHours(BuildContext context, String? time) {
  final s = (time ?? '').trim();
  if (s.isEmpty) return '';
  final parts = s.split(RegExp(r'\s+[-:–]\s*|\s*[-–]\s+')).map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
  if (parts.length != 2) return s;
  if (parts[0] == parts[1]) return Translate.of(context).open_24h;
  const rlm = '‏';
  return '$rlm${parts[0]}$rlm – $rlm${parts[1]}$rlm';
}
