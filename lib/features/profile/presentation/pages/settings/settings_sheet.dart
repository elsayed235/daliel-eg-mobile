part of 'settings_imports.dart';

/// Settings as a simple bottom sheet: appearance (segmented light / dark /
/// automatic) and language.
Future<void> showSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    // The sheet grew (appearance, language, three switches) past the default
    // half-screen, so it used to overflow at the bottom. It now sizes itself
    // and scrolls instead of clipping.
    isScrollControlled: true,
    backgroundColor: context.colors.surface,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.sizeOf(context).height * 0.88,
    ),
    builder: (_) => const _SettingsSheet(),
  );
}

class _SettingsSheet extends StatefulWidget {
  const _SettingsSheet();

  @override
  State<_SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<_SettingsSheet> {
  final SettingsController controller = SettingsController();

  @override
  void initState() {
    controller.getInitialLang(context);
    controller.getInitialNotify(context);
    controller.getInitialAlerts(context);
    super.initState();
  }

  void _setTheme(AdaptiveThemeMode mode) {
    HapticFeedback.selectionClick();
    final theme = AdaptiveTheme.of(context);
    switch (mode) {
      case AdaptiveThemeMode.light:
        theme.setLight();
      case AdaptiveThemeMode.dark:
        theme.setDark();
      case AdaptiveThemeMode.system:
        theme.setSystem();
    }
    context.read<DeviceCubit>().updateThemeMode(mode);
    // The sheet lives in its own route built from the theme that was current
    // when it opened, so switching to dark repainted the whole app behind it
    // and left the sheet itself light. Closing it is both the honest fix and
    // what you want anyway: you see the new theme immediately.
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final mode = AdaptiveTheme.of(context).mode;
    final options = [
      (AdaptiveThemeMode.light, AppIcons.sun, t.theme_light),
      (AdaptiveThemeMode.dark, AppIcons.moon, t.theme_dark),
      (AdaptiveThemeMode.system, AppIcons.monitor, t.theme_system),
    ];
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.settings, style: AppTextStyle.s18_w700(color: colors.ink)),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          Text(t.appearance, style: AppTextStyle.s13_w500(color: colors.textColor)),
          const SizedBox(height: 8),
          // Segmented control.
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: colors.offWhite, borderRadius: BorderRadius.circular(AppRadius.pill)),
            child: Row(
              children: [
                for (final (m, icon, label) in options)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _setTheme(m),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        height: 40,
                        decoration: BoxDecoration(
                          color: mode == m ? colors.surface : Colors.transparent,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          boxShadow: mode == m
                              ? [BoxShadow(color: colors.shadowColor, blurRadius: 8, offset: const Offset(0, 2))]
                              : const [],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppIcon(icon, size: 17, color: mode == m ? colors.primary : colors.textColor),
                            const SizedBox(width: 6),
                            Text(
                              label,
                              style: AppTextStyle.s13_w500(color: mode == m ? colors.ink : colors.textColor)
                                  .copyWith(fontWeight: mode == m ? FontWeight.w700 : FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(t.label_app_language, style: AppTextStyle.s13_w500(color: colors.textColor)),
          const SizedBox(height: 4),
          ObsValueConsumer(
            observable: controller.langObs,
            builder: (context, langs) => Column(
              children: [
                for (var i = 0; i < langs.length; i++)
                  InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    onTap: () => controller.onUpdateLang(i, context),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          Expanded(child: Text(langs[i].name, style: AppTextStyle.s15_w500(color: colors.ink))),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 22,
                            height: 22,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: langs[i].selected ? colors.primary : Colors.transparent,
                              border: Border.all(color: langs[i].selected ? colors.primary : colors.disableGray, width: 1.6),
                            ),
                            child: langs[i].selected
                                ? const AppIcon(AppIcons.check, size: 14, color: Colors.white)
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // Push notifications. The ChangeNotify endpoint has always been
          // there; the app simply never offered the switch.
          if (context.read<DeviceCubit>().state.model.auth) ...[
            const SizedBox(height: 10),
            ObsValueConsumer<bool>(
              observable: controller.notifyObs,
              builder: (context, enabled) => Container(
                padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: colors.borderColor),
                ),
                child: Row(
                  children: [
                    AppIcon(AppIcons.bell, size: 18, color: colors.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        t.notify_push_enabled,
                        style: AppTextStyle.s15_w500(color: colors.ink),
                      ),
                    ),
                    Switch(
                      value: enabled,
                      activeColor: Colors.white,
                      activeTrackColor: colors.primary,
                      onChanged: (v) => controller.onToggleNotify(v, context),
                    ),
                  ],
                ),
              ),
            ),
            // What the user wants to hear about. Only when signed in:
            // these are per-account subscriptions.
            const SizedBox(height: 10),
            _AlertSwitch(
              label: t.alerts_jobs,
              observable: controller.jobAlertsObs,
              onChanged: (v) => controller.onToggleAlert(AlertKind.jobs, v),
            ),
            const SizedBox(height: 10),
            _AlertSwitch(
              label: t.alerts_real_estate,
              observable: controller.realEstateAlertsObs,
              onChanged: (v) => controller.onToggleAlert(AlertKind.realEstate, v),
            ),
          ],
        ],
      ),
    );
  }
}

/// A labelled switch row, same shape as the notifications one.
class _AlertSwitch extends StatelessWidget {
  final String label;
  final ObsValue<bool> observable;
  final ValueChanged<bool> onChanged;

  const _AlertSwitch({
    required this.label,
    required this.observable,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ObsValueConsumer<bool>(
      observable: observable,
      builder: (context, enabled) => Container(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: colors.borderColor),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: AppTextStyle.s15_w500(color: colors.ink)),
            ),
            Switch(
              value: enabled,
              activeColor: Colors.white,
              activeTrackColor: colors.primary,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
