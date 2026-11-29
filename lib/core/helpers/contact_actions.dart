import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// One place for the actions a city directory lives on: call, WhatsApp,
/// directions, share. All of them fail gracefully with a toast instead of
/// throwing (several old helpers threw "Could not launch" exceptions).
class ContactActions {
  ContactActions._();

  /// Normalises Egyptian numbers to international digits without "+":
  /// "010 1234 5678" → "201012345678", "+20 10…" → "2010…", "0020…" → "20…".
  /// The old WhatsApp helper always prefixed "+2", breaking numbers that were
  /// already stored as 20…
  static String toInternational(String raw) {
    var d = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (d.startsWith('00')) d = d.substring(2);
    if (d.startsWith('20')) return d;
    if (d.startsWith('0')) return '2$d';
    return '20$d';
  }

  static bool isValidPhone(String? raw) => (raw ?? '').replaceAll(RegExp(r'[^0-9]'), '').length >= 6;

  static Future<void> call(String phone) async {
    HapticFeedback.lightImpact();
    final cleaned = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    await _launch(Uri(scheme: 'tel', path: cleaned), fallbackMsg: Translate.s.errorLunchPhone);
  }

  static Future<void> whatsApp(String phone, {String? message}) async {
    HapticFeedback.lightImpact();
    final number = toInternational(phone);
    final text = (message ?? '').isEmpty ? '' : '?text=${Uri.encodeComponent(message!)}';
    await _launch(Uri.parse('https://wa.me/$number$text'));
  }

  static Future<void> directions({required String? lat, required String? lng, String? label}) async {
    final la = double.tryParse(lat ?? '');
    final lo = double.tryParse(lng ?? '');
    if (la == null || lo == null || (la == 0 && lo == 0)) {
      AppSnackBar.showSimpleToast(msg: Translate.s.something_went_wrong);
      return;
    }
    HapticFeedback.lightImpact();
    await _launch(Uri.parse('https://www.google.com/maps/dir/?api=1&destination=$la,$lo'));
  }

  static Future<void> sharePlace({
    required String name,
    String? phone,
    String? address,
    String? lat,
    String? lng,
  }) async {
    final la = double.tryParse(lat ?? '');
    final lo = double.tryParse(lng ?? '');
    final lines = <String>[
      name,
      if ((address ?? '').isNotEmpty) '📍 $address',
      if (isValidPhone(phone)) '📞 $phone',
      if (la != null && lo != null && !(la == 0 && lo == 0)) 'https://maps.google.com/?q=$la,$lo',
      '',
      Translate.s.share_place_text,
    ];
    await Share.share(lines.join('\n'));
  }

  /// Shares a marketplace listing: title, price, and whatever contact detail
  /// the listing carries, so the person receiving it can act on it.
  static Future<void> shareProduct({
    required String name,
    required String price,
    String? address,
    String? phone,
  }) async {
    final lines = <String>[
      name,
      price,
      if ((address ?? '').isNotEmpty) '📍 $address',
      if (isValidPhone(phone)) '📞 $phone',
    ];
    await Share.share(lines.join('\n'));
  }

  static Future<void> copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    HapticFeedback.selectionClick();
    AppSnackBar.showSimpleToast(msg: Translate.s.copied, type: ToastType.success);
  }

  static Future<void> _launch(Uri uri, {String? fallbackMsg}) async {
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) AppSnackBar.showSimpleToast(msg: fallbackMsg ?? Translate.s.something_went_wrong);
    } catch (_) {
      AppSnackBar.showSimpleToast(msg: fallbackMsg ?? Translate.s.something_went_wrong);
    }
  }
}
