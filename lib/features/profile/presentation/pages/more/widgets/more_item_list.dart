part of './more_w_imports.dart';

class MoreItemList extends StatelessWidget {
  final MoreController controller;

  const MoreItemList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    return Expanded(
      child: ListView(
        // White page; full-width grey bands separate the sections.
        padding: const EdgeInsets.only(bottom: 140),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: MoreHeader(controller: controller),
          ),
          MoreGroup(
            children: [
              MoreItemWidget(
                icon: AppIcons.building,
                title: t.myRealEstate,
                controller: controller,
                tab: MoreTabs.myRealEstate,
              ),
              MoreItemWidget(icon: AppIcons.briefcase, title: t.my_jobs, controller: controller, tab: MoreTabs.userJob),
              MoreItemWidget(
                icon: AppIcons.lock,
                title: t.change_password,
                controller: controller,
                tab: MoreTabs.changePassword,
              ),
              MoreItemWidget(icon: AppIcons.support, title: t.contact, controller: controller, tab: MoreTabs.contact),
            ],
          ),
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
