part of 'review_w_imports.dart';
class BuildDetailsRateItem extends StatelessWidget {
  final int value;
  final double percent;

  const BuildDetailsRateItem({
    super.key,
    required this.value,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 16,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "$value",
            style: AppTextStyle.s10_w400(color: context.colors.textColor),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8).r,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5.r),
                child: LinearProgressIndicator(
                  value: percent,
                  color: context.colors.gold,
                  minHeight: 5,
                  backgroundColor: context.colors.greyWhite,
                ),
              ),
            ),
          ),
          Text(
            "${(percent * 100).toInt()}%",
            style: AppTextStyle.s10_w400(color: context.colors.textColor),
          ),
        ],
      ),
    );
  }
}
