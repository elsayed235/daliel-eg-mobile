import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/app_settings_cubit/app_settings_cubit.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/features/profile/data/models/settings_model/settings_model.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'dart:io' show Platform;

/// Sits between the app and its content and takes the whole screen over when
/// the dashboard says it should: maintenance mode, or a build older than the
/// minimum with force-update on.
///
/// Both are deliberately *blocking* — a dismissible dialog is pointless when
/// the server cannot serve this build at all. Everything else (a newer
/// version that is merely suggested) is left to the existing store prompt.
class AppGate extends StatefulWidget {
  final Widget child;

  const AppGate({super.key, required this.child});

  @override
  State<AppGate> createState() => _AppGateState();
}

class _AppGateState extends State<AppGate> {
  String _version = '';

  @override
  void initState() {
    super.initState();
    _readVersion();
  }

  Future<void> _readVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted) setState(() => _version = info.version);
    } catch (_) {
      // Leave it empty: an unknown version never blocks the user.
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettingsCubit>().state;
    if (settings == null) return widget.child;

    if (settings.maintenanceMode) {
      return _BlockingScreen(
        icon: AppIcons.settings,
        title: Translate.of(context).maintenance_title,
        message: (settings.maintenanceMessage ?? '').trim().isNotEmpty
            ? settings.maintenanceMessage!
            : Translate.of(context).maintenance_message,
      );
    }

    if (_shouldForceUpdate(settings)) {
      return _BlockingScreen(
        icon: AppIcons.refresh,
        title: Translate.of(context).force_update_title,
        message: Translate.of(context).force_update_message,
        actionLabel: Translate.of(context).updateNow,
        onAction: () => Utilities.lunchUrl(_storeUrl()),
      );
    }

    return widget.child;
  }

  bool _shouldForceUpdate(SettingsModel settings) {
    // Only when the dashboard actually asked for it, and only once we know
    // which build this is.
    if (!settings.forceUpdate || _version.isEmpty) return false;
    return settings.needsUpdate(current: _version, isIos: Platform.isIOS);
  }

  String _storeUrl() => Platform.isIOS
      ? 'https://apps.apple.com/app/id0000000000'
      : 'https://play.google.com/store/apps/details?id=ta.daleel.masr.eg';
}

class _BlockingScreen extends StatelessWidget {
  final String icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _BlockingScreen({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 92,
                  height: 92,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
                  child: AppIcon(icon, size: 40, color: colors.primary),
                ),
                const SizedBox(height: 24),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.s20_w600(color: colors.ink).copyWith(height: 1.3),
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.s14_w400(color: colors.textColor).copyWith(height: 1.6),
                ),
                if (actionLabel != null) ...[
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    child: AppTextButton.minCustom(
                      onPressed: onAction,
                      text: actionLabel!,
                      bgColor: colors.primary,
                      txtColor: Colors.white,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
