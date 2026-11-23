part of './more_w_imports.dart';

class MoreItemList extends StatelessWidget {
  final MoreController controller;

  const MoreItemList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    return Expanded(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 140),
        children: [
          MoreGroup(
            title: t.account_section,
            children: [
              MoreItemWidget(icon: Icons.favorite_rounded, title: t.favourites, controller: controller, tab: MoreTabs.fav),
              MoreItemWidget(icon: Icons.storefront_rounded, title: t.myPlaces, controller: controller, tab: MoreTabs.myPlaces),
              MoreItemWidget(
                icon: Icons.notifications_active_rounded,
                title: t.mySubscriptions,
                controller: controller,
                tab: MoreTabs.subscriptions,
              ),
              MoreItemWidget(
                icon: Icons.apartment_rounded,
                title: t.myRealEstate,
                controller: controller,
                tab: MoreTabs.myRealEstate,
              ),
              MoreItemWidget(icon: Icons.work_rounded, title: t.my_jobs, controller: controller, tab: MoreTabs.userJob),
            ],
          ),
          MoreGroup(
            title: t.support_section,
            children: [
              MoreItemWidget(
                icon: Icons.lock_rounded,
                title: t.change_password,
                controller: controller,
                tab: MoreTabs.changePassword,
              ),
              MoreItemWidget(icon: Icons.support_agent_rounded, title: t.contact, controller: controller, tab: MoreTabs.contact),
            ],
          ),
          const SizedBox(height: 20),
          MoreGroup(
            children: [
              MoreItemWidget(icon: Icons.logout_rounded, title: t.logout, controller: controller, tab: MoreTabs.logout, danger: true),
              MoreItemWidget(
                icon: Icons.delete_outline_rounded,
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
