part of './more_w_imports.dart';

class MoreItemList extends StatelessWidget {
  final MoreController controller;

  const MoreItemList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        padding: const EdgeInsets.only(right: 36, left: 36),
        children: [
          MoreItemWidget(
            assetName: Res.voucher,
            title: Translate.of(context).favourites,
            shadowColor: context.colors.primary,
            controller: controller,
            tab: MoreTabs.fav,
          ),
          MoreItemWidget(
            assetName: Res.voucher,
            title: Translate.of(context).myPlaces,
            shadowColor: context.colors.primary,
            controller: controller,
            tab: MoreTabs.myPlaces,
          ),
          MoreItemWidget(
            assetName: Res.passwordMore,
            title: Translate.of(context).change_password,
            shadowColor: context.colors.primary,
            controller: controller,
            tab: MoreTabs.changePassword,
            width: 35, height: 35,
          ),
          // MoreItemWidget(
          //   assetName: Res.settings,
          //   title: Translate.of(context).settings,
          //   shadowColor: context.colors.primary,
          //   controller: controller,
          //   tab: MoreTabs.settings,
          // ),
          // MoreItemWidget(
          //   assetName: Res.jobIcon,
          //   title: Translate.of(context).jobs,
          //   width: 25, height: 25,
          //   shadowColor: context.colors.primary,
          //   controller: controller,
          //   tab: MoreTabs.jobs,
          // ),
          MoreItemWidget(
            assetName: Res.userJobIcon,
            title: Translate.of(context).my_jobs,
            width: 25, height: 25,
            shadowColor: context.colors.primary,
            controller: controller,
            tab: MoreTabs.userJob,
          ),
          MoreItemWidget(
            assetName: Res.subscription,
            title: Translate.of(context).mySubscriptions,
            shadowColor: context.colors.primary,
            controller: controller,
            tab: MoreTabs.subscriptions,
            isSvg: false,
          ),
          MoreItemWidget(
            assetName: Res.building,
            isSvg: false,
            title: Translate.of(context).myRealEstate,
            shadowColor: context.colors.primary,
            controller: controller,
            tab: MoreTabs.myRealEstate,
          ),
          MoreItemWidget(
            assetName: Res.contact,
            title: Translate.of(context).contact,
            shadowColor: context.colors.primary,
            controller: controller,
            tab: MoreTabs.contact,
          ),
          MoreItemWidget(
            assetName: Res.logout,
            title: Translate.of(context).logout,
            shadowColor: context.colors.primary,
            controller: controller,
            tab: MoreTabs.logout,
          ),
          InkWell(
            onTap: () => controller.getMoreItemRoot(context, MoreTabs.deleteAccount),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      const SizedBox(width: 11),
                      Text(
                        Translate.of(context).deleteAccount,
                        style:
                            AppTextStyle.s14_w400(color: context.colors.black),
                      ),
                    ],
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
