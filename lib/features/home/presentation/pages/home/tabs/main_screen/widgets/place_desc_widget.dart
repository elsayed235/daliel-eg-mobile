part of 'main_screen_w_imports.dart';

class PlaceDescWidget extends StatelessWidget {
  final String placeName;
  final String placeRate;
  final String countViews;
  final double rate;
  final String? category;

  const PlaceDescWidget({
    super.key,
    required this.placeName,
    required this.placeRate,
    required this.countViews,
    required this.rate,
    this.category,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          placeName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.s15_w500(color: colors.ink).copyWith(fontWeight: FontWeight.w700, height: 1.35),
        ),
        if ((category ?? '').isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            category!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.s12_w500(color: colors.primaryDeep).copyWith(height: 1.3),
          ),
        ],
      ],
    );
  }
}
