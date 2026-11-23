part of 'home_w_imports.dart';

class BuildHomePersistent extends StatelessWidget {
  final HomeController controller;

  const BuildHomePersistent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final auth = context.select<DeviceCubit, bool>((c) => c.state.model.auth);
    // The package adds the real safe-area inset itself; the old hard-coded
    // 75 (Android) / 100 (iOS) doubled it on some devices.
    const height = 64.0;
    return ObsValueConsumer<int>(
      observable: controller.homeTabsObs,
      builder: (context, value) {
        final showFab = value == 0;
        return AnimatedBottomNavigationBar.builder(
          itemCount: 4,
          tabBuilder: (int index, bool isActive) => BuildTabIcon(
            index: index,
            active: isActive,
            isFist: showFab,
            data: controller.tabsData(auth)[index],
          ),
          elevation: 12,
          shadow: BoxShadow(color: context.colors.shadowColor, blurRadius: 16, offset: const Offset(0, -2)),
          blurEffect: false,
          height: height,
          // The centre notch only makes sense while the add-place button is
          // visible (home tab); other tabs used to show an empty gap.
          gapLocation: showFab ? GapLocation.center : GapLocation.none,
          gapWidth: 72,
          notchSmoothness: NotchSmoothness.softEdge,
          notchMargin: 6,
          leftCornerRadius: 22,
          rightCornerRadius: 22,
          backgroundColor: context.colors.surface,
          splashColor: context.colors.primary.withOpacity(0.15),
          splashSpeedInMilliseconds: 250,
          activeIndex: value,
          onTap: (index) {
            HapticFeedback.selectionClick();
            controller.animateTabsPages(index);
          },
        );
      },
    );
  }
}
