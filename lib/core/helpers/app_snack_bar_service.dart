import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/errors/custom_error.dart';
import 'package:flutter_tdd/core/errors/base_error.dart';
import 'package:flutter_tdd/core/errors/unknown_error.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/svg_icon_wrapper.dart';
import 'package:flutter_tdd/res.dart';
import 'package:fluttertoast/fluttertoast.dart';

enum ToastType { success, error, info }
abstract class AppSnackBar {
  const AppSnackBar._();

  static bool _isSnackBarActive = false;

  static Map<ToastType, Color> toastBgColors = {
    ToastType.success: AppColors.snackBarGreenSuccess,
    ToastType.error: AppColors.snackBarRedError,
    ToastType.info: AppColors.snackBarYellowAlert,
  };

  static void showSuccessSnackBar(String message) {
    _showSnackBar(_CustomSnackBar(
        color: AppColors.snackBarGreenSuccess, icon: Res.successSnackBar, message: message));
  }
  static void showSnakeBar(msg,
      {Color? color, Color? textColor, ToastGravity? toastGravity, ToastType type = ToastType.error}) {
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_LONG,
      gravity: toastGravity ?? ToastGravity.BOTTOM,
      backgroundColor: color ?? toastBgColors[type],
      textColor: textColor ?? Colors.white,
      fontSize: 16.0,
    );
  }

  static void showErrorSnackBar({
    required BaseError error,
    VoidCallback? callback,
  }) {
    _showSnackBar(_CustomSnackBar(
        color: AppColors.snackBarRedError,
        icon: Res.errorSnackBar,
        callback: callback,
        message: error.message));
  }

  static void showUnknownErrorSnackBar({VoidCallback? callback}) {
    showErrorSnackBar(error: UnknownError(), callback: callback);
  }

  static void showWarningSnackBar({required String message}) {
    _showSnackBar(_CustomSnackBar(
      color: AppColors.snackBarYellowAlert,
      icon: Res.warningSnackBar,
      message: message,
    ));
  }

  static void _showSnackBar(_CustomSnackBar snackBar,
      {
      // if true, show snackBar even if another snackBar is active
      bool forceShow = false}) {
    BuildContext context = getIt.get<GlobalContext>().context();
    if (_isSnackBarActive && !forceShow) return;
    _isSnackBarActive = true;
    ScaffoldMessenger.of(context).showSnackBar(snackBar).closed.then((value) {
      _isSnackBarActive = false;
    });
  }


  /// Short feedback message.
  ///
  /// This used to be a grey `Fluttertoast` box floating in the middle of the
  /// screen: it covered the content the message was about and matched nothing
  /// else in the app. It now goes through the same floating snack bar as every
  /// other message, so feedback looks the same everywhere.
  static void showSimpleToast(
      {required String msg,
        Color? color,
        Color? textColor,
        ToastType type = ToastType.error}) {
    if (msg.trim().isEmpty) return;
    switch (type) {
      case ToastType.success:
        showSuccessSnackBar(msg);
        break;
      case ToastType.info:
        showWarningSnackBar(message: msg);
        break;
      case ToastType.error:
        showErrorSnackBar(error: CustomError(msg: msg));
        break;
    }
  }
}

class _CustomSnackBar extends SnackBar {
  final String message;
  final VoidCallback? callback;
  final String icon;
  final Color color;
  final String? callbackMessage;

  _CustomSnackBar({
    required this.color,
    required this.icon,
    required this.message,
    this.callback,
    this.callbackMessage, Color? iconColor,
  }) : super(
            padding: EdgeInsets.zero,
            backgroundColor: Colors.transparent,
            elevation: 0,
            // Floating, so it sits above the bottom bar instead of being
            // pinned edge-to-edge against it.
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            duration: const Duration(seconds: 3),
            dismissDirection: DismissDirection.horizontal,
            content: _SnackBarWidget(
              color: color,
              message: message,
              icon: icon,
              iconColor: iconColor,
              callback: callback,
              callbackMessage: callbackMessage,
            ));
}

class _SnackBarWidget extends StatelessWidget {
  final String icon;
  final String message;
  final Color color;
  final VoidCallback? callback;
  final String? callbackMessage;
  final Color? iconColor;

  const _SnackBarWidget({
    required this.icon,
    required this.message,
    required this.color,
    this.callback,
    this.callbackMessage, required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final white = AppColors.fixedColors.white;
    // A near-black card with a coloured icon chip and a thin accent rail,
    // instead of a flat block of red/green/amber. The meaning still reads at a
    // glance, but it sits with the rest of the app's surfaces.
    const surface = Color(0xFF14161A);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: surface,
        border: Border.all(color: color.withValues(alpha: 0.45)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // Accent rail: the only place the status colour is solid.
              Container(width: 4, color: color),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                child: Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                  child: SvgIconWrapper(size: 17, iconPath: icon, color: iconColor ?? color),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  child: Text(
                    message,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.s13_w500(color: white).copyWith(height: 1.35),
                  ),
                ),
              ),
              if (callback != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 8, end: 6),
                  child: TextButton(
                    onPressed: callback,
                    style: TextButton.styleFrom(
                      foregroundColor: color,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                      backgroundColor: color.withValues(alpha: 0.16),
                    ),
                    child: Text(
                      callbackMessage ?? Translate.s.retry,
                      style: AppTextStyle.s12_w500(color: color)
                          .copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                )
              else
                const SizedBox(width: 6),
            ],
          ),
        ),
      ),
    );
  }
}
