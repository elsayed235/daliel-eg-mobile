part of 'home_w_imports.dart';

/// Floating white pill bar: every tab shows its icon and label; the active one
/// turns orange.
class BuildHomePersistent extends StatelessWidget {
  final HomeController controller;

  const BuildHomePersistent({super.key, required this.controller});

  static const double barHeight = 60;

  /// Space screens should leave at the bottom so content can scroll clear of
  /// the floating bar.
  static double reservedSpace(BuildContext context) => barHeight + 32 + MediaQuery.viewPaddingOf(context).bottom;

  @override
  Widget build(BuildContext context) {
    // Hide the bar while the keyboard is open (it used to sit on top of it).
    if (MediaQuery.viewInsetsOf(context).bottom > 0) return const SizedBox.shrink();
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
              borderRadius: BorderRadius.circular(AppRadius.pill),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 28, offset: const Offset(0, 10)),
              ],
            ),
            child: LayoutBuilder(builder: (context, box) {
              final w = box.maxWidth / tabs.length;
              return Stack(
                children: [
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
