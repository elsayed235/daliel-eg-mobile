part of 'settings_imports.dart';

/// Settings: appearance (light / dark / automatic) and language.
@RoutePage(name: 'SettingsRoute')
class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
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
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final mode = AdaptiveTheme.of(context).mode;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(centerTitle: false, title: Text(t.settings)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _Title(t.appearance),
          Row(
            children: [
              _ThemeOption(icon: AppIcons.sun, label: t.theme_light, selected: mode == AdaptiveThemeMode.light, onTap: () => _setTheme(AdaptiveThemeMode.light)),
              const SizedBox(width: 10),
              _ThemeOption(icon: AppIcons.moon, label: t.theme_dark, selected: mode == AdaptiveThemeMode.dark, onTap: () => _setTheme(AdaptiveThemeMode.dark)),
              const SizedBox(width: 10),
              _ThemeOption(icon: AppIcons.monitor, label: t.theme_system, selected: mode == AdaptiveThemeMode.system, onTap: () => _setTheme(AdaptiveThemeMode.system)),
            ],
          ),
          const SizedBox(height: 24),
          _Title(t.label_app_language),
          ObsValueConsumer(
            observable: controller.langObs,
            builder: (context, langs) => Container(
              decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(AppRadius.xl)),
              child: Column(
                children: [
                  for (var i = 0; i < langs.length; i++)
                    ListTile(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
                      leading: AppIcon(AppIcons.globe, size: 20, color: colors.primary),
                      title: Text(langs[i].name, style: AppTextStyle.s15_w500(color: colors.ink)),
                      trailing: langs[i].selected ? AppIcon(AppIcons.check, size: 20, color: colors.primary) : null,
                      onTap: () => controller.onUpdateLang(i, context),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final String text;

  const _Title(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 12),
        child: Text(text, style: AppTextStyle.s16_w700(color: context.colors.ink)),
      );
}

class _ThemeOption extends StatelessWidget {
  final String icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ThemeOption({required this.icon, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selected ? colors.primarySoft : colors.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: selected ? colors.primary : colors.borderColor, width: selected ? 1.6 : 1),
          ),
          child: Column(
            children: [
              AppIcon(icon, size: 26, color: selected ? colors.primary : colors.ink),
              const SizedBox(height: 8),
              Text(label, style: AppTextStyle.s13_w500(color: colors.ink).copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}
