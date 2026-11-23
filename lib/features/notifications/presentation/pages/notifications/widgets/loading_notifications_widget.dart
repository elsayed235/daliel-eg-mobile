part of 'notifications_widgets_imports.dart';

class LoadingNotifyItem extends StatelessWidget {
  const LoadingNotifyItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5).r,
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.circular(8).r,
      ),
      child: Row(
        children: [
          BaseShimmerWidget(
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(6),
                ),
              ),
            ),
          ),                Gaps.hGap10,
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextShimmer(),
                TextShimmer(lineWidthPercent: 1,),
              ],
            ),
          )
        ],
      ),
    );
  }
}
