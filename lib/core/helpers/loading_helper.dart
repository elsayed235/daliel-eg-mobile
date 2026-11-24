import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:injectable/injectable.dart';

/// Request loader (used for POST / PUT / PATCH / DELETE with showLoader).
///
/// Replaces the old full-screen mask with a big logo: the screen stays fully
/// visible (no dimming) while a thin orange progress bar runs along the top
/// and a small pill ("One moment…") slides in under the status bar. Taps are
/// absorbed so nothing is submitted twice. It only appears if the request
/// takes longer than [_delay], so fast requests don't flash.
@singleton
class LoadingHelper {
  ObsValue<bool> isShowObs = ObsValue.withInit(false);

  static const _delay = Duration(milliseconds: 300);

  OverlayEntry? _entry;
  Timer? _timer;
  int _count = 0;

  void showLoadingDialog({bool dismissOnTap = false}) {
    _count++;
    if (_count > 1) return;
    isShowObs.setValue(true);
    _timer?.cancel();
    _timer = Timer(_delay, _insert);
  }

  void dismissDialog() {
    if (_count == 0) return;
    _count--;
    if (_count > 0) return;
    _timer?.cancel();
    _entry?.remove();
    _entry = null;
    isShowObs.setValue(false);
  }

  void _insert() {
    if (_count == 0 || _entry != null) return;
    final ctx = getIt<GlobalContext>().maybeContext();
    final overlay = ctx == null ? null : Navigator.maybeOf(ctx)?.overlay;
    if (overlay == null) return;
    _entry = OverlayEntry(builder: (_) => const _RequestLoader());
    overlay.insert(_entry!);
  }
}

class _RequestLoader extends StatelessWidget {
  const _RequestLoader();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final top = MediaQuery.paddingOf(context).top;
    return Stack(
      children: [
        // Block taps (no dim) so the action can't be fired twice.
        const Positioned.fill(child: AbsorbPointer(child: SizedBox.expand())),
        // Thin indeterminate bar along the very top.
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: LinearProgressIndicator(
            minHeight: 3,
            color: colors.primary,
            backgroundColor: colors.primary.withOpacity(0.12),
          ),
        ),
        // Floating pill under the status bar.
        Positioned(
          top: top + 10,
          left: 0,
          right: 0,
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutBack,
              builder: (context, v, child) => Opacity(
                opacity: v.clamp(0.0, 1.0),
                child: Transform.translate(offset: Offset(0, (1 - v) * -16), child: child),
              ),
              child: Material(
                color: colors.surface,
                elevation: 0,
                borderRadius: BorderRadius.circular(100),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(14, 9, 16, 9),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 20, offset: const Offset(0, 6)),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          strokeCap: StrokeCap.round,
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        Translate.of(context).one_moment,
                        style: AppTextStyle.s13_w500(color: colors.ink).copyWith(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
