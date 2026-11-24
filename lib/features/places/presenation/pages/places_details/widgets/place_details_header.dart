part of 'place_details_w_imports.dart';

/// Identity (chips, name, views, address) → three stat tiles (distance /
/// hours / rating, like the reference "Location · Open · Temp" row) →
/// round quick actions.
class PlaceDetailsHeader extends StatelessWidget {
  final PlaceDetailsController controller;

  const PlaceDetailsHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<PlaceModel>(
      requester: controller.getPlacesByIdRequester,
      failureBuilder: (context, error, callback) => Gaps.empty,
      loadingBuilder: (BuildContext context) => Gaps.empty,
      successBuilder: (context, PlaceModel data, isLoading) {
        final colors = context.colors;
        final t = Translate.of(context);
        final category = (data.subCatName ?? data.catName ?? '').trim();
        final hasRating = (data.rate ?? 0) > 0 && data.totalRatings > 0;
        final phone = _primaryPhone(data);
        final whatsapp = _whatsAppNumber(data) ?? phone;
        final hasLocation = (double.tryParse(data.lat ?? '') ?? 0) != 0;
        final address = (data.address ?? data.governorateName ?? '').trim();

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  if (category.isNotEmpty)
                    _Chip(
                      text: category,
                      color: colors.primaryDeep,
                      bg: colors.primarySoft,
                      icon: CategoryIcons.forName(data.catName) ?? CategoryIcons.forName(category),
                    ),
                  if (data.isSpecial)
                    _Chip(
                      text: t.special,
                      color: Colors.white,
                      bg: colors.inverseSurface,
                      icon: AppIcons.medal,
                      iconColor: colors.secondary,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(data.name, style: AppTextStyle.s24_w700(color: colors.ink).copyWith(height: 1.3)),
              const SizedBox(height: 6),
              Row(
                children: [
                  AppIcon(AppIcons.eye, color: colors.textColor, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    "${data.countView} ${t.views}",
                    style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400),
                  ),
                  if (address.isNotEmpty) ...[
                    _dot(colors.grey),
                    AppIcon(AppIcons.location, color: colors.textColor, size: 16),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        address,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              // ---- stat tiles
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _StatTile(
                        icon: AppIcons.location,
                        label: t.distance,
                        value: _distanceText(context, data),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatTile(
                        icon: AppIcons.clock,
                        label: t.hours_label,
                        value: _hoursText(context, data.time),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatTile(
                        icon: AppIcons.starFill,
                        iconColor: colors.star,
                        label: t.rating,
                        value: hasRating ? "${(data.rate ?? 0).toStringAsFixed(1)} (${data.totalRatings})" : t.new_place,
                        onTap: () => controller.tabObs.setValue(1),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              // ---- quick actions
              Row(
                children: [
                  _QuickAction(
                    icon: AppIcons.call,
                    label: t.call,
                    onTap: phone == null ? null : () => ContactActions.call(phone),
                  ),
                  _QuickAction(
                    icon: AppIcons.chat,
                    label: t.whatsapp,
                    onTap: whatsapp == null ? null : () => ContactActions.whatsApp(whatsapp),
                  ),
                  _QuickAction(
                    icon: AppIcons.directions,
                    label: t.directions,
                    onTap: !hasLocation ? null : () => ContactActions.directions(lat: data.lat, lng: data.lng),
                  ),
                  _QuickAction(
                    icon: AppIcons.star,
                    label: t.rate,
                    onTap: () => controller.showRateCommentDialog(context),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// The details API returns distance 0, so compute it from the user's
  /// location when needed.
  static String _distanceText(BuildContext context, PlaceModel p) {
    double d = p.distance.toDouble();
    final lat = double.tryParse(p.lat ?? '');
    final lng = double.tryParse(p.lng ?? '');
    if (d <= 0 && lat != null && lng != null && !(lat == 0 && lng == 0)) {
      final me = context.read<CurrentLocCubit>().state;
      d = _haversineKm(me.lat, me.lng, lat, lng);
    }
    if (!(d > 0 && d < 300)) return "—";
    final t = Translate.of(context);
    return d < 1 ? "${(d * 1000).round()} ${t.meter_short}" : "${d.toStringAsFixed(d < 10 ? 1 : 0)} ${t.km}";
  }

  static double _haversineKm(double lat1, double lng1, double lat2, double lng2) {
    const r = 6371.0;
    double rad(double v) => v * math.pi / 180;
    final dLat = rad(lat2 - lat1);
    final dLng = rad(lng2 - lng1);
    final a = math.pow(math.sin(dLat / 2), 2) +
        math.cos(rad(lat1)) * math.cos(rad(lat2)) * math.pow(math.sin(dLng / 2), 2);
    return 2 * r * math.asin(math.sqrt(a));
  }

  /// "12:00 ص - 12:00 ص" (same open and close) means open all day.
  static String _hoursText(BuildContext context, String? time) {
    final s = (time ?? '').trim();
    if (s.isEmpty) return "—";
    final parts = s.split('-').map((e) => e.trim()).toList();
    if (parts.length == 2 && parts[0] == parts[1]) return Translate.of(context).open_24h;
    return s;
  }

  Widget _dot(Color c) => Container(
        width: 4,
        height: 4,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(color: c, shape: BoxShape.circle),
      );
}

class _Chip extends StatelessWidget {
  final String text;
  final Color color;
  final Color bg;
  final String? icon;
  final Color? iconColor;

  const _Chip({required this.text, required this.color, required this.bg, this.icon, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(AppRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[AppIcon(icon!, size: 14, color: iconColor ?? color), const SizedBox(width: 5)],
          Text(text, style: AppTextStyle.s12_w600(color: color).copyWith(height: 1.3)),
        ],
      ),
    );
  }
}

/// White tile: icon in a soft circle, small label, bold value.
class _StatTile extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  final Color? iconColor;
  final VoidCallback? onTap;

  const _StatTile({required this.icon, required this.label, required this.value, this.iconColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tile = Container(
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [BoxShadow(color: colors.shadowColor, blurRadius: 14, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: AppIcon(icon, size: 17, color: iconColor ?? colors.primary),
          ),
          const SizedBox(height: 10),
          Text(label, style: AppTextStyle.s11_w500(color: colors.textColor).copyWith(height: 1.2)),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.s14_w700(color: colors.ink).copyWith(height: 1.3),
          ),
        ],
      ),
    );
    if (onTap == null) return tile;
    return PressableScale(onTap: onTap, semanticLabel: label, child: tile);
  }
}

/// Round labelled action. Disabled (greyed, not hidden) when the place has no
/// data for it, so the row layout stays stable between places.
class _QuickAction extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback? onTap;

  const _QuickAction({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = onTap != null;
    return Expanded(
      child: PressableScale(
        onTap: onTap,
        semanticLabel: label,
        child: Opacity(
          opacity: enabled ? 1 : 0.4,
          child: Column(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: colors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.borderColor),
                ),
                alignment: Alignment.center,
                child: AppIcon(icon, color: colors.ink, size: 21),
              ),
              const SizedBox(height: 6),
              Text(label, style: AppTextStyle.s12_w600(color: colors.ink).copyWith(height: 1.3)),
            ],
          ),
        ),
      ),
    );
  }
}
