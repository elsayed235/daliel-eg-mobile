part of 'home_w_imports.dart';

class BuildHomePersistent extends StatelessWidget {
  final HomeController controller;

  const BuildHomePersistent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<DeviceCubit>().state.model.auth;
    return SizedBox(
      height: Platform.isAndroid? 75 : 100,
      child: ObsValueConsumer<int>(
        observable: controller.homeTabsObs,
        builder: (context, value) {
          return AnimatedBottomNavigationBar.builder(
            itemCount: 4,
            tabBuilder: (int index, bool isActive) => BuildTabIcon(
              index: index,
              active: isActive,
              isFist: value == 0,
              data: controller.tabsData(auth)[index],
            ),
            elevation: 10,
            blurEffect: false,
            gapWidth: 15,
            hideAnimationCurve: Curves.fastOutSlowIn,
            notchSmoothness: NotchSmoothness.sharpEdge,
            notchMargin: 5,
            backgroundColor: context.colors.white,
            splashColor: context.colors.primary,
            activeIndex: value,
            gapLocation: GapLocation.center,
            splashSpeedInMilliseconds: 300,
            height: Platform.isAndroid? 75 : 100,
            onTap: (index) => controller.animateTabsPages(index),
          );
        },
      ),
    );
  }
}
