part of 'main_screen_w_imports.dart';

class PlaceLocationNameWidget extends StatelessWidget {
  final PlaceModel? model;

  const PlaceLocationNameWidget({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final place = model;
    if (place == null) return const SizedBox.shrink();
    final muted = AppTextStyle.s12_w400(color: colors.textColor).copyWith(height: 1.3);
    // Distance comes from the API relative to the user's position. Hide it
    // when it is clearly not meaningful instead of showing "0 km" or the
    // thousands of km produced by the old (0,0) default location.
    final d = place.distance.toDouble();
    final showDistance = d > 0 && d < 300;
    final distanceText = d < 1
        ? "${(d * 1000).round()} ${Translate.of(context).meter_short}"
        : "${d.toStringAsFixed(d < 10 ? 1 : 0)} ${Translate.of(context).km}";
    final address = (place.address ?? place.governorateName ?? '').trim();

    return Row(
      children: [
        AppIcon(AppIcons.location, size: 15, color: colors.textColor),
        const SizedBox(width: 3),
        // Distance first and never truncated; the address takes what is left.
        if (showDistance) ...[
          Text(distanceText, style: muted.copyWith(color: colors.ink, fontWeight: FontWeight.w600)),
          if (address.isNotEmpty) Text("  ·  ", style: muted),
        ],
        // The address gets the lion's share of the row. It used to be squeezed
        // between the distance and the view counter and ellipsised around
        // halfway, which hid the part of the address that identifies a place.
        Expanded(
          flex: 3,
          child: Text(
            address,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: muted,
          ),
        ),
        const SizedBox(width: 6),
        // Shrinks before the address does when the row is tight.
        Flexible(
          flex: 1,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(AppIcons.eye, size: 14, color: colors.grey),
              const SizedBox(width: 3),
              Flexible(
                child: Text(
                  compact(place.countView),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: muted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static String compact(int n) {
    if (n >= 1000000) return "${(n / 1000000).toStringAsFixed(1)}M";
    if (n >= 1000) return "${(n / 1000).toStringAsFixed(n >= 10000 ? 0 : 1)}K";
    return "$n";
  }
}
