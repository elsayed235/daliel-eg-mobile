part of './more_w_imports.dart';

class MoreItemList extends StatelessWidget {
  final MoreController controller;

  const MoreItemList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    final mode = AdaptiveTheme.of(context).mode;
    final themeLabel = switch (mode) {
      AdaptiveThemeMode.light => t.theme_light,
      AdaptiveThemeMode.dark => t.theme_dark,
      AdaptiveThemeMode.system => t.theme_system,
    };
    Widget item(String icon, String title, MoreTabs tab, {String? trailing, VoidCallback? onTap, bool danger = false}) =>
        MoreItemWidget(
          icon: icon,
          title: title,
          controller: controller,
          tab: tab,
          trailing: trailing,
          onTap: onTap,
          danger: danger,
        );

    return Expanded(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 140),
        children: [
          MoreHeader(controller: controller),
          MoreGroup(
            title: t.sec_account,
            children: [
              item(AppIcons.person, t.editProfile, MoreTabs.editProfile),
              item(AppIcons.lock, t.password_security, MoreTabs.changePassword),
              item(AppIcons.bell, t.notifications, MoreTabs.settings,
                  onTap: () => AutoRouter.of(context).push(const NotificationsRoute())),
              item(AppIcons.globe, t.label_app_language, MoreTabs.settings,
                  trailing: t.lang_name, onTap: () => showSettingsSheet(context)),
            ],
          ),
          MoreGroup(
            title: t.sec_activity,
            children: [
              item(AppIcons.heart, t.favourites, MoreTabs.fav),
              item(AppIcons.store, t.myPlaces, MoreTabs.myPlaces),
              item(AppIcons.tag, t.mySubscriptions, MoreTabs.subscriptions),
              item(AppIcons.building, t.myRealEstate, MoreTabs.myRealEstate),
              item(AppIcons.briefcase, t.my_jobs, MoreTabs.userJob),
            ],
          ),
          MoreGroup(
            title: t.sec_preferences,
            children: [
              item(AppIcons.sun, t.appearance, MoreTabs.settings,
                  trailing: themeLabel, onTap: () => showSettingsSheet(context)),
            ],
          ),
          MoreGroup(
            title: t.sec_about,
            children: [
              item(AppIcons.info, t.whoAreWe, MoreTabs.settings,
                  onTap: () => AutoRouter.of(context).push(const Terms())),
              item(AppIcons.briefcase, t.terms_conditions, MoreTabs.settings,
                  onTap: () => TermsConditionsPage.open(context)),
            ],
          ),
          MoreGroup(
            title: t.sec_support,
            children: [
              item(AppIcons.support, t.contact, MoreTabs.contact),
              item(AppIcons.chat, t.faq_short, MoreTabs.faq),
            ],
          ),
          MoreGroup(
            children: [
              item(AppIcons.logout, t.logout, MoreTabs.logout, danger: true),
              item(AppIcons.trash, t.deleteAccount, MoreTabs.deleteAccount, danger: true),
            ],
          ),
        ],
      ),
    );
  }
}
