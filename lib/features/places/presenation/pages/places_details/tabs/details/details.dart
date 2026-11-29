part of 'details_imports.dart';

class Details extends StatelessWidget {
  final PlaceModel model;
  final PlaceDetailsController controller;

  const Details({super.key, required this.model, required this.controller});

  double? get _lat => double.tryParse(model.lat ?? '');

  double? get _lng => double.tryParse(model.lng ?? '');

  bool get _hasLocation => _lat != null && _lng != null && !(_lat == 0 && _lng == 0);

  /// All distinct, valid phone numbers (the extra `phoneNumbers` list was
  /// never shown before – only `phone`).
  List<String> get _phones {
    final seen = <String>{};
    final out = <String>[];
    for (final p in [model.phone, ...?model.phoneNumbers]) {
      final v = (p ?? '').trim();
      if (ContactActions.isValidPhone(v) && seen.add(v.replaceAll(RegExp(r'[^0-9]'), ''))) out.add(v);
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final socialItems = socials(context);
    final description = (model.description ?? '').trim();
    final time = (model.time ?? '').trim();
    final phones = _phones;

    // The old check was always true (`description != null || description != ''`)
    // and crashed when phoneNumbers was null.
    final hasHours = model.workingHours.isNotEmpty;
    final hasAnything = description.isNotEmpty || time.isNotEmpty || hasHours || phones.isNotEmpty || socialItems.isNotEmpty || _hasLocation;

    if (!hasAnything) {
      return Padding(
        padding: const EdgeInsets.only(top: 40),
        child: EmptyStateView(icon: AppIcons.info, title: Translate.of(context).no_data),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (description.isNotEmpty) ...[
            _SectionTitle(Translate.of(context).about_place),
            _ExpandableText(text: description),
            const SizedBox(height: 20),
          ],
          // "Open now" goes above the schedule: it is the answer most people
          // actually want, and the hours are the detail behind it.
          if (model.isOpenNow != null) ...[
            OpenNowBadge(isOpen: model.isOpenNow!),
            const SizedBox(height: 12),
          ],
          if (time.isNotEmpty || hasHours || phones.isNotEmpty) ...[
            _Card(
              children: [
                // Structured hours when the dashboard has them, otherwise
                // the old free-text line.
                if (hasHours)
                  WorkingHoursTile(hours: model.workingHours)
                else if (time.isNotEmpty)
                  _InfoTile(
                    icon: AppIcons.clock,
                    title: Translate.of(context).working_hours,
                    value: formatPlaceHours(context, time),
                  ),
                for (final p in phones)
                  _InfoTile(
                    icon: AppIcons.call,
                    title: Translate.of(context).phone,
                    value: p,
                    ltrValue: true,
                    onTap: () => ContactActions.call(p),
                    onLongPress: () => ContactActions.copy(p),
                    trailing: AppIcons.arrowUpForward,
                  ),
              ],
            ),
            const SizedBox(height: 20),
          ],
          if (socialItems.isNotEmpty) ...[
            _SectionTitle(Translate.of(context).social_links),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final item in socialItems)
                  Semantics(
                    button: true,
                    child: Material(
                      color: context.colors.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(color: context.colors.borderColor),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: item.onTap,
                        child: SizedBox(
                          width: 48,
                          height: 48,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: item.icon.contains("svg") ? SvgPicture.asset(item.icon) : Image.asset(item.icon),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
          ],
          if (_hasLocation) ...[
            _SectionTitle(Translate.of(context).location_on_map),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              child: Stack(
                children: [
                  ImageMapView(height: 170, longitude: _lng!, latitude: _lat!, borderRadius: AppRadius.lg),
                  PositionedDirectional(
                    bottom: 10,
                    end: 10,
                    child: ElevatedButton.icon(
                      onPressed: () => ContactActions.directions(lat: model.lat, lng: model.lng),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                      ),
                      icon: const AppIcon(AppIcons.directions, size: 18),
                      label: Text(Translate.of(context).directions),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
          BaseBlocBuilder<List<ImgModel>>(
            bloc: controller.imagesBloc,
            onLoadingWidget: (context) => Gaps.empty,
            onSuccessWidget: (images) {
              if (images.isEmpty) return Gaps.empty;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionTitle(Translate.of(context).images),
                  SizedBox(
                    height: 104,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: images.length,
                      separatorBuilder: (_, __) => Gaps.hGap8,
                      itemBuilder: (context, index) => GestureDetector(
                        onTap: () => AutoRouter.of(context).push(
                          ImageZoomRoute(images: images.map((e) => e.img).toList(), position: index),
                        ),
                        child: CachedImage(
                          url: images[index].img,
                          height: 104,
                          width: 104,
                          fit: BoxFit.cover,
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  List<SocialMediaModel> socials(BuildContext context) => [
        if ((model.facebook ?? '').isNotEmpty)
          SocialMediaModel(
            icon: Res.facebook,
            value: model.facebook,
            onTap: () => getIt<Utilities>().launchFacebook(model.facebook!, context),
          ),
        if ((model.instagram ?? '').isNotEmpty)
          SocialMediaModel(
            icon: Res.instagram,
            value: model.instagram,
            onTap: () => getIt<Utilities>().launchInstagram(model.instagram ?? "", context),
          ),
        if ((model.shapChat ?? '').isNotEmpty)
          SocialMediaModel(
            icon: Res.snapChat,
            value: model.shapChat,
            onTap: () => getIt<Utilities>().launchSnapchat(model.shapChat ?? "", context),
          ),
        if ((model.youtupe ?? '').isNotEmpty)
          SocialMediaModel(
            icon: Res.youtube,
            value: model.youtupe,
            onTap: () => getIt<Utilities>().launchYouTube(model.youtupe ?? "", context),
          ),
        if ((model.whatsUp ?? '').isNotEmpty)
          SocialMediaModel(
            icon: Res.whatsapp,
            value: model.whatsUp,
            onTap: () => ContactActions.whatsApp(model.whatsUp!),
          ),
        if ((model.twitter ?? '').isNotEmpty)
          SocialMediaModel(
            icon: Res.twitter,
            value: model.twitter,
            onTap: () => getIt<Utilities>().launchTwitter(model.twitter ?? "", context),
          ),
      ];
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text, style: AppTextStyle.s16_w700(color: context.colors.ink).copyWith(height: 1.3)),
    );
  }
}

class _Card extends StatelessWidget {
  final List<Widget> children;

  const _Card({required this.children});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final items = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) items.add(Divider(height: 1, indent: 64, color: colors.borderColor));
      items.add(children[i]);
    }
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.borderColor),
      ),
      child: Column(children: items),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String icon;
  final String title;
  final String value;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final String? trailing;
  final bool ltrValue;

  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
    this.onLongPress,
    this.trailing,
    this.ltrValue = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: colors.primarySoft, borderRadius: BorderRadius.circular(12)),
              child: AppIcon(icon, size: 20, color: colors.primaryDeep),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyle.s12_w400(color: colors.textColor).copyWith(height: 1.3)),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    // Phone numbers must read left-to-right inside Arabic UI.
                    textDirection: ltrValue ? TextDirection.ltr : null,
                    style: AppTextStyle.s14_w600(color: colors.ink).copyWith(height: 1.4),
                  ),
                ],
              ),
            ),
            if (trailing != null) AppIcon(trailing!, size: 20, color: colors.primary),
          ],
        ),
      ),
    );
  }
}

class _ExpandableText extends StatefulWidget {
  final String text;

  const _ExpandableText({required this.text});

  @override
  State<_ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<_ExpandableText> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final style = AppTextStyle.s14_w400(color: colors.grey600).copyWith(height: 1.7);
    return LayoutBuilder(builder: (context, c) {
      final painter = TextPainter(
        text: TextSpan(text: widget.text, style: style),
        maxLines: 4,
        textDirection: Directionality.of(context),
      )..layout(maxWidth: c.maxWidth);
      final overflow = painter.didExceedMaxLines;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            alignment: AlignmentDirectional.topStart,
            child: Text(
              widget.text,
              style: style,
              maxLines: _expanded ? null : 4,
              overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
            ),
          ),
          if (overflow)
            TextButton(
              onPressed: () => setState(() => _expanded = !_expanded),
              style: TextButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: colors.primaryDeep,
                padding: EdgeInsets.zero,
                minimumSize: const Size(44, 36),
              ),
              child: Text(
                _expanded ? Translate.of(context).show_less : Translate.of(context).show_more,
                style: AppTextStyle.s13_w500(color: colors.primaryDeep),
              ),
            ),
        ],
      );
    });
  }
}
