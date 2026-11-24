part of 'settings_imports.dart';

/// Settings as a simple bottom sheet: appearance (segmented light / dark /
/// automatic) and language.
Future<void> showSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    backgroundColor: context.colors.surface,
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
    setState(() {});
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.settings, style: AppTextStyle.s18_w700(color: colors.ink)),
          const SizedBox(height: 8),
          // Change password.
          InkWell(
            borderRadius: BorderRadius.circular(AppRadius.md),
            onTap: () {
              Navigator.of(context).pop();
              getIt<AppRouter>().push(const ChangePassRoute());
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  AppIcon(AppIcons.lock, size: 21, color: colors.ink),
                  const SizedBox(width: 12),
                  Expanded(child: Text(t.password_security, style: AppTextStyle.s15_w500(color: colors.ink))),
                  AppIcon(AppIcons.arrowForward, size: 16, color: colors.ink),
                ],
              ),
            ),
          ),
          Divider(height: 1, color: colors.borderColor),
          const SizedBox(height: 16),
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
        ],
      ),
    );
  }
}
