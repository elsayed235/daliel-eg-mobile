part of 'place_details_w_imports.dart';

/// Underline tabs (Details / Reviews / Offers) with an orange indicator that
/// slides to the selected tab, like the reference "Overview / Detail /
/// Reviews" row.
class TabBarWidget extends StatelessWidget {
  final PlaceDetailsController businessDetailsController;

  /// Adds the products tab. Only true when the place has listings.
  final bool showProducts;

  const TabBarWidget({
    super.key,
    required this.businessDetailsController,
    this.showProducts = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final titles = [
      Translate.of(context).details,
      Translate.of(context).reviews,
      Translate.of(context).offers,
      if (showProducts) Translate.of(context).products,
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 8),
      child: ObsValueConsumer<int>(
        observable: businessDetailsController.tabObs,
        builder: (context, selected) => SizedBox(
          height: 46,
          child: LayoutBuilder(
            builder: (context, box) {
              final w = box.maxWidth / titles.length;
              return Stack(
                children: [
                  // Hairline track.
                  PositionedDirectional(
                    start: 0,
                    end: 0,
                    bottom: 0,
                    child: Container(height: 1, color: colors.borderColor),
                  ),
                  // Sliding indicator.
                  AnimatedPositionedDirectional(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutQuint,
                    start: w * selected + w * 0.2,
                    width: w * 0.6,
                    bottom: 0,
                    child: Container(
                      height: 3,
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                  ),
                  Row(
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
                              child: Center(
                                child: AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 200),
                                  style: AppTextStyle.s15_w500(color: selected == i ? colors.ink : colors.textColor)
                                      .copyWith(
                                    fontFamily: AppTheme.fontFamily,
                                    fontWeight: selected == i ? FontWeight.w700 : FontWeight.w500,
                                    height: 1.2,
                                  ),
                                  child: Text(titles[i]),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
