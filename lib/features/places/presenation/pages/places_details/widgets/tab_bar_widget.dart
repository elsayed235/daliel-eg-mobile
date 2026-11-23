part of 'place_details_w_imports.dart';

/// Segmented control (pill) for Details / Reviews / Offers.
class TabBarWidget extends StatelessWidget {
  final PlaceDetailsController businessDetailsController;

  const TabBarWidget({super.key, required this.businessDetailsController});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final titles = [
      Translate.of(context).details,
      Translate.of(context).reviews,
      Translate.of(context).offers,
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 8),
      child: ObsValueConsumer<int>(
        observable: businessDetailsController.tabObs,
        builder: (context, selected) => Container(
          height: 48,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: colors.offWhite,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              for (var i = 0; i < titles.length; i++)
                Expanded(
                  child: Semantics(
                    selected: selected == i,
                    button: true,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        businessDetailsController.tabObs.setValue(i);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOut,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected == i ? colors.surface : Colors.transparent,
                          borderRadius: BorderRadius.circular(11),
                          boxShadow: selected == i
                              ? [BoxShadow(color: colors.shadowColor, blurRadius: 8, offset: const Offset(0, 2))]
                              : const [],
                        ),
                        child: Text(
                          titles[i],
                          style: AppTextStyle.s14_w600(color: selected == i ? colors.ink : colors.textColor)
                              .copyWith(height: 1.2),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
