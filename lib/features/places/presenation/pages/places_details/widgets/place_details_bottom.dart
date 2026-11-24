part of "place_details_w_imports.dart";

/// Sticky primary action. In a city directory the #1 goal on a place page is
/// to contact it, so "Call now" leads (it used to be "Add to favourites").
class PlaceDetailsBottom extends StatelessWidget {
  final PlaceDetailsController controller;

  const PlaceDetailsBottom({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<PlaceModel>(
      requester: controller.getPlacesByIdRequester,
      failureBuilder: (context, error, callback) => Gaps.empty,
      loadingBuilder: (BuildContext context) => Gaps.empty,
      successBuilder: (context, PlaceModel data, isLoading) {
        final colors = context.colors;
        final phone = _primaryPhone(data);
        final whatsapp = _whatsAppNumber(data) ?? phone;
        final hasLocation = (double.tryParse(data.lat ?? '') ?? 0) != 0;

        Widget primary;
        if (data.hasOrder) {
          primary = ElevatedButton.icon(
            onPressed: () => controller.showDeliverySheet(context),
            icon: const AppIcon(AppIcons.truck, size: 22),
            label: Text(Translate.of(context).order_now),
          );
        } else if (phone != null) {
          primary = ElevatedButton.icon(
            onPressed: () => ContactActions.call(phone),
            icon: const AppIcon(AppIcons.call, size: 20),
            label: Text(Translate.of(context).call_now),
          );
        } else if (hasLocation) {
          primary = ElevatedButton.icon(
            onPressed: () => ContactActions.directions(lat: data.lat, lng: data.lng),
            icon: const AppIcon(AppIcons.directions, size: 20),
            label: Text(Translate.of(context).directions),
          );
        } else {
          return const SizedBox.shrink();
        }

        // Secondary: call when ordering is primary, otherwise WhatsApp.
        final secondaryIsCall = data.hasOrder && phone != null;
        final showSecondary = secondaryIsCall || (!data.hasOrder && whatsapp != null && phone != null);

        // Floating card with rounded top and a soft shadow (was a flat bar).
        return Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 24, offset: const Offset(0, -6))],
          ),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                Expanded(child: SizedBox(height: 52, child: primary)),
                if (showSecondary) ...[
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 52,
                    height: 52,
                    child: OutlinedButton(
                      onPressed: () => secondaryIsCall ? ContactActions.call(phone) : ContactActions.whatsApp(whatsapp!),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(52, 52),
                        foregroundColor: colors.primaryDeep,
                        side: BorderSide(color: colors.primaryLight, width: 1.4),
                      ),
                      child: AppIcon(secondaryIsCall ? AppIcons.call : AppIcons.chat, size: 22),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
