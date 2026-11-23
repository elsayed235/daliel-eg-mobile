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
        Icon(Icons.location_on_outlined, size: 15, color: colors.textColor),
        const SizedBox(width: 3),
        // Distance first and never truncated; the address takes what is left.
        if (showDistance) ...[
          Text(distanceText, style: muted.copyWith(color: colors.ink, fontWeight: FontWeight.w600)),
          if (address.isNotEmpty) Text("  ·  ", style: muted),
        ],
        Expanded(
          child: Text(
            address,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: muted,
          ),
        ),
        const SizedBox(width: 8),
        Icon(Icons.visibility_outlined, size: 14, color: colors.grey),
        const SizedBox(width: 3),
        Text(_compact(place.countView), style: muted),
      ],
    );
  }

  static String _compact(int n) {
    if (n >= 1000000) return "${(n / 1000000).toStringAsFixed(1)}M";
    if (n >= 1000) return "${(n / 1000).toStringAsFixed(n >= 10000 ? 0 : 1)}K";
    return "$n";
  }
}
