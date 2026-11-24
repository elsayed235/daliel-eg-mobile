part of './more_w_imports.dart';

class MoreItemList extends StatelessWidget {
  final MoreController controller;

  const MoreItemList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    return Expanded(
      child: ListView(
        // The hero scrolls with the list. Favourites, my places and
        // subscriptions live in the hero's quick tiles.
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 140),
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 4, 14),
            child: Text(t.account_section, style: AppTextStyle.s24_w700(color: context.colors.ink)),
          ),
          MoreHeader(controller: controller),
          const SizedBox(height: 8),
          MoreGroup(
            title: t.more_options,
            children: [
              MoreItemWidget(
                icon: AppIcons.building,
                title: t.myRealEstate,
                controller: controller,
                tab: MoreTabs.myRealEstate,
              ),
              MoreItemWidget(icon: AppIcons.briefcase, title: t.my_jobs, controller: controller, tab: MoreTabs.userJob),
            ],
          ),
          MoreGroup(
            title: t.support_section,
            children: [
              MoreItemWidget(icon: AppIcons.globe, title: t.settings, controller: controller, tab: MoreTabs.settings),
              MoreItemWidget(
                icon: AppIcons.lock,
                title: t.change_password,
                controller: controller,
                tab: MoreTabs.changePassword,
              ),
              MoreItemWidget(icon: AppIcons.support, title: t.contact, controller: controller, tab: MoreTabs.contact),
            ],
          ),
          const SizedBox(height: 20),
          MoreGroup(
            children: [
              MoreItemWidget(icon: AppIcons.logout, title: t.logout, controller: controller, tab: MoreTabs.logout, danger: true),
              MoreItemWidget(
                icon: AppIcons.trash,
                title: t.deleteAccount,
                controller: controller,
                tab: MoreTabs.deleteAccount,
                danger: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
