part of 'place_details_w_imports.dart';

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
        final category = (data.subCatName ?? data.catName ?? '').trim();
        final hasRating = (data.rate ?? 0) > 0 && data.totalRatings > 0;
        final phone = _primaryPhone(data);
        final whatsapp = _whatsAppNumber(data) ?? phone;
        final hasLocation = (double.tryParse(data.lat ?? '') ?? 0) != 0;

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  if (category.isNotEmpty) _Chip(text: category, color: colors.primaryDeep, bg: colors.primarySoft),
                  if (data.isSpecial)
                    _Chip(
                      text: Translate.of(context).special,
                      color: Colors.white,
                      bg: colors.primary,
                      icon: Icons.workspace_premium_rounded,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                data.name,
                style: AppTextStyle.s24_w700(color: colors.ink).copyWith(height: 1.35),
              ),
              const SizedBox(height: 8),
              // Meta row: rating (taps to reviews) · views
              Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => controller.tabObs.setValue(1),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star_rounded, color: colors.star, size: 20),
                          const SizedBox(width: 3),
                          Text(
                            hasRating ? (data.rate ?? 0).toStringAsFixed(1) : Translate.of(context).new_badge,
                            style: AppTextStyle.s14_w700(color: colors.ink),
                          ),
                          if (hasRating) ...[
                            const SizedBox(width: 4),
                            Text(
                              "(${data.totalRatings} ${Translate.of(context).rates})",
                              style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  _dot(colors.grey),
                  Icon(Icons.visibility_outlined, color: colors.textColor, size: 17),
                  const SizedBox(width: 4),
                  Text(
                    "${data.countView} ${Translate.of(context).views}",
                    style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400),
                  ),
                ],
              ),
              if ((data.address ?? '').trim().isNotEmpty) ...[
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(Icons.location_on_outlined, color: colors.textColor, size: 18),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        data.address!.trim(),
                        style: AppTextStyle.s14_w400(color: colors.textColor).copyWith(height: 1.5),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 18),
              Row(
                children: [
                  _QuickAction(
                    icon: Icons.call_rounded,
                    label: Translate.of(context).call,
                    onTap: phone == null ? null : () => ContactActions.call(phone),
                  ),
                  _QuickAction(
                    icon: Icons.chat_rounded,
                    label: Translate.of(context).whatsapp,
                    onTap: whatsapp == null ? null : () => ContactActions.whatsApp(whatsapp),
                  ),
                  _QuickAction(
                    icon: Icons.directions_rounded,
                    label: Translate.of(context).directions,
                    onTap: !hasLocation ? null : () => ContactActions.directions(lat: data.lat, lng: data.lng),
                  ),
                  _QuickAction(
                    icon: Icons.star_outline_rounded,
                    label: Translate.of(context).rate,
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
  final IconData? icon;

  const _Chip({required this.text, required this.color, required this.bg, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(100)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 14, color: color), const SizedBox(width: 4)],
          Text(text, style: AppTextStyle.s12_w600(color: color).copyWith(height: 1.3)),
        ],
      ),
    );
  }
}

/// Large labelled action. Disabled (greyed, not hidden) when the place has no
/// data for it, so the row layout stays stable between places.
class _QuickAction extends StatelessWidget {
  final IconData icon;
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
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: colors.borderColor),
                  boxShadow: [BoxShadow(color: colors.shadowColor, blurRadius: 10, offset: const Offset(0, 3))],
                ),
                child: Icon(icon, color: colors.primary, size: 24),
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
