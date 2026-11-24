part of 'home_w_imports.dart';

/// Floating pill bottom bar: a dark capsule over the content; the active tab
/// expands into an orange pill with icon + label, the others are icon-only.
class BuildHomePersistent extends StatelessWidget {
  final HomeController controller;

  const BuildHomePersistent({super.key, required this.controller});

  static const double barHeight = 64;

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
      padding: EdgeInsets.fromLTRB(0, 0, 0, bottom + 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ObsValueConsumer<int>(
          observable: controller.homeTabsObs,
          builder: (context, value) {
            return Container(
              height: barHeight,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: colors.inverseSurface,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.18), blurRadius: 24, offset: const Offset(0, 10)),
                ],
              ),
              // Tab widths animate (the active one gets more room for its label)
              // together with the pill, instead of jumping between layouts.
              child: LayoutBuilder(builder: (context, box) {
                const activeFlex = 5.0, idleFlex = 3.0;
                final unit = box.maxWidth / (activeFlex + idleFlex * (tabs.length - 1));
                var start = 0.0;
                return Stack(children: [
                  for (var i = 0; i < tabs.length; i++)
                    () {
                      final w = unit * (i == value ? activeFlex : idleFlex);
                      final s = start;
                      start += w;
                      return AnimatedPositionedDirectional(
                      key: ValueKey('nav-$i'),
                      duration: const Duration(milliseconds: 320),
                      curve: Curves.easeOutQuint,
                      start: s,
                      width: w,
                      top: 0,
                      bottom: 0,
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
                    );
                    }(),
                ]);
              }),
            );
          },
        ),
      ),
    );
  }
}
