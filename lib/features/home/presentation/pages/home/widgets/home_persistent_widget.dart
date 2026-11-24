part of 'home_w_imports.dart';

/// Floating white bottom bar: every tab shows its icon and label; the active
/// one turns orange with a short underline that slides between tabs.
class BuildHomePersistent extends StatelessWidget {
  final HomeController controller;

  const BuildHomePersistent({super.key, required this.controller});

  static const double barHeight = 70;

  /// Space screens should leave at the bottom so content can scroll clear of
  /// the floating bar.
  static double reservedSpace(BuildContext context) => barHeight + 32 + MediaQuery.viewPaddingOf(context).bottom;

  @override
  Widget build(BuildContext context) {
    final auth = context.select<DeviceCubit, bool>((c) => c.state.model.auth);
    final colors = context.colors;
    final tabs = controller.tabsData(auth);
    // Float clear of the gesture bar / screen corners.
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, bottom + 14),
      child: ObsValueConsumer<int>(
        observable: controller.homeTabsObs,
        builder: (context, value) {
          return Container(
            height: barHeight,
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 28, offset: const Offset(0, 10)),
              ],
            ),
            child: LayoutBuilder(builder: (context, box) {
              final w = box.maxWidth / tabs.length;
              return Stack(
                children: [
                  // Sliding underline under the active label.
                  AnimatedPositionedDirectional(
                    duration: const Duration(milliseconds: 320),
                    curve: Curves.easeOutQuint,
                    start: w * value + (w - 30) / 2,
                    bottom: 9,
                    child: Container(
                      width: 30,
                      height: 3,
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      for (var i = 0; i < tabs.length; i++)
                        Expanded(
                          child: BuildTabIcon(
                            index: i,
                            active: i == value,
                            isFist: i == 0,
                            data: tabs[i],
                            onTap: () {
                              HapticFeedback.selectionClick();
                              controller.animateTabsPages(i);
                            },
                          ),
                        ),
                    ],
                  ),
                ],
              );
            }),
          );
        },
      ),
    );
  }
}
