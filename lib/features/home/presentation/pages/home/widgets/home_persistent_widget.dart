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
          // Frosted glass: the content scrolling underneath shows through,
          // blurred. BackdropFilter is drawn by Flutter itself, so this looks
          // the same on Android as it does on iOS.
          final dark = Theme.of(context).brightness == Brightness.dark;
          return Container(
            height: barHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 28, offset: const Offset(0, 10)),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surface.withOpacity(dark ? 0.62 : 0.72),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(
                      color: (dark ? Colors.white : Colors.white).withOpacity(dark ? 0.10 : 0.55),
                      width: 1,
                    ),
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
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
