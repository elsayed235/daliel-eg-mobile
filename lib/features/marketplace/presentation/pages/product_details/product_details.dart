import 'package:auto_route/auto_route.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/contact_actions.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/features/general/domain/moderation/moderation_service.dart';
import 'package:flutter_tdd/features/general/presentation/widgets/report_sheet.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_model/product_model.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/product_details/product_details_controller.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/product_details/widgets/product_comments.dart';
import 'package:flutter_tdd/features/marketplace/presentation/widgets/product_card.dart' show ProductImageFallback;
import 'package:flutter_tdd/features/marketplace/presentation/widgets/product_price.dart';
import 'package:flutter_tdd/core/helpers/relative_date.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/more/widgets/more_w_imports.dart';

/// One listing, laid out like a place page: a collapsing photo hero with round
/// glass buttons, then the identity block, three stat tiles, quick actions,
/// and cards for the description, the seller and the questions.
@RoutePage(name: 'ProductDetailsRoute')
class MarketProductDetails extends StatefulWidget {
  final String id;

  const MarketProductDetails({super.key, @PathParam('id') required this.id});

  @override
  State<MarketProductDetails> createState() => _MarketProductDetailsState();
}

class _MarketProductDetailsState extends State<MarketProductDetails> {
  late final ProductDetailsController controller;

  @override
  void initState() {
    controller = ProductDetailsController(widget.id);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  /// Deleting is irreversible, so it is confirmed first; on success the page
  /// closes and tells the list it changed.
  Future<void> _confirmDelete() {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => ConfirmDialog(
        icon: AppIcons.trash,
        danger: true,
        confirmText: Translate.of(context).market_delete_confirm,
        confirmLabel: Translate.of(context).market_delete,
        cancelLabel: Translate.of(context).cancel,
        onPressed: () async {
          Navigator.of(dialogContext).pop();
          final removed = await controller.removeProduct(context);
          if (removed && mounted) AutoRouter.of(context).pop(true);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: RequesterConsumer<ProductDetailsModel>(
        requester: controller.requester,
        successBuilder: (context, item, isLoading) => _Body(
          item: item,
          controller: controller,
          onDelete: _confirmDelete,
        ),
        failureBuilder: (context, error, callback) => SafeArea(
          child: EmptyStateView.error(onRetry: callback, message: error.message),
        ),
        loadingBuilder: (context) => const _DetailsSkeleton(),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final ProductDetailsModel item;
  final ProductDetailsController controller;
  final VoidCallback onDelete;

  const _Body({required this.item, required this.controller, required this.onDelete});

  static const double _expanded = 340;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final description = (item.product.description ?? '').trim();
    final mine = controller.isMine(context);

    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            controller: controller.scrollController,
            physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            slivers: [
              ObsValueConsumer<bool>(
                observable: controller.collapsedObs,
                builder: (context, collapsed) => SliverAppBar(
                  pinned: true,
                  stretch: true,
                  expandedHeight: _expanded,
                  backgroundColor: colors.surface,
                  surfaceTintColor: Colors.transparent,
                  automaticallyImplyLeading: false,
                  systemOverlayStyle:
                      collapsed && Theme.of(context).brightness != Brightness.dark
                          ? SystemUiOverlayStyle.dark
                          : SystemUiOverlayStyle.light,
                  titleSpacing: 0,
                  leading: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 8),
                    child: _CircleAction(
                      icon: AppIcons.back,
                      label: Translate.of(context).back,
                      flat: collapsed,
                      onTap: () => AutoRouter.of(context).pop(controller.changed),
                    ),
                  ),
                  title: AnimatedOpacity(
                    opacity: collapsed ? 1 : 0,
                    duration: const Duration(milliseconds: 180),
                    child: Text(
                      item.product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s16_w700(color: colors.ink),
                    ),
                  ),
                  actions: [
                    _CircleAction(
                      icon: AppIcons.share,
                      label: Translate.of(context).share,
                      flat: collapsed,
                      onTap: () => _shareProduct(context, item.product),
                    ),
                    if (!mine) ...[
                      const SizedBox(width: 8),
                      _CircleAction(
                        icon: AppIcons.info,
                        label: Translate.of(context).report_content,
                        flat: collapsed,
                        onTap: () => showReportSheet(
                          context,
                          targetType: ReportTargets.product,
                          targetId: item.product.id,
                        ),
                      ),
                    ],
                    const SizedBox(width: 8),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    stretchModes: const [StretchMode.zoomBackground],
                    background: _Hero(item: item, controller: controller),
                  ),
                  // Rounded "sheet" edge the content slides out of.
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(20),
                    child: Container(
                      height: 20,
                      decoration: BoxDecoration(
                        color: colors.background,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(child: _Head(item: item)),
              SliverToBoxAdapter(child: _StatTiles(item: item)),
              SliverToBoxAdapter(child: _QuickActions(item: item, mine: mine)),
              if (description.isNotEmpty)
                SliverToBoxAdapter(child: _Description(text: description)),
              SliverToBoxAdapter(child: _SellerCard(item: item)),
              SliverToBoxAdapter(
                child: ProductComments(
                  productId: item.product.id,
                  enabled: item.product.hasComments,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
            ],
          ),
        ),
        _BottomBar(
          item: item,
          controller: controller,
          mine: mine,
          onDelete: onDelete,
        ),
      ],
    );
  }
}

void _shareProduct(BuildContext context, ProductModel product) {
  ContactActions.shareProduct(
    name: product.name,
    price: ProductPrice.label(product, context),
    address: (product.address ?? product.place?.location ?? '').trim(),
    phone: product.contactPhone,
  );
}

// ------------------------------------------------------------------ hero

class _Hero extends StatelessWidget {
  final ProductDetailsModel item;
  final ProductDetailsController controller;

  const _Hero({required this.item, required this.controller});

  @override
  Widget build(BuildContext context) {
    final images = item.gallery;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (images.isEmpty)
          const ProductImageFallback(padding: 56)
        else
          Swiper(
            itemCount: images.length,
            loop: images.length > 1,
            onIndexChanged: (i) {
              controller.pageObs.setValue(i);
              controller.pageObs.refresh();
            },
            onTap: (i) => AutoRouter.of(context).push(
              ImageZoomRoute(images: images, position: i),
            ),
            itemBuilder: (context, index) => CachedImage(
              url: images[index],
              fit: BoxFit.cover,
              haveRadius: false,
              zoomImage: false,
            ),
          ),
        // Soft top shade so the white buttons and the status bar stay legible
        // on bright photos, and a bottom one under the badges.
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0, 0.32, 0.78, 1],
              colors: [
                Color(0x66000000),
                Color(0x00000000),
                Color(0x00000000),
                Color(0x4D000000),
              ],
            ),
          ),
        ),
        PositionedDirectional(
          bottom: 26,
          start: 16,
          end: 16,
          child: Row(
            children: [
              _HeroBadges(product: item.product),
              const Spacer(),
              if (images.length > 1)
                ObsValueConsumer<int>(
                  observable: controller.pageObs,
                  builder: (context, page) => _PhotoCounter(
                    current: page + 1,
                    total: images.length,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Auction / condition / sold, over the photo.
class _HeroBadges extends StatelessWidget {
  final ProductModel product;

  const _HeroBadges({required this.product});

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    final colors = context.colors;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        if (product.isSold)
          _GlassBadge(label: t.market_sold, bg: colors.error, fg: Colors.white),
        if (product.isAuction)
          _GlassBadge(label: t.market_auction, bg: colors.primary, fg: Colors.white),
        _GlassBadge(
          label: product.isNew ? t.market_condition_new : t.market_condition_used,
          bg: Colors.white.withValues(alpha: 0.92),
          fg: const Color(0xFF14161A),
        ),
      ],
    );
  }
}

class _GlassBadge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _GlassBadge({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(AppRadius.pill)),
      child: Text(
        label,
        style: AppTextStyle.s11_w500(color: fg).copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _PhotoCounter extends StatelessWidget {
  final int current;
  final int total;

  const _PhotoCounter({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(AppIcons.camera, size: 13, color: Colors.white),
          const SizedBox(width: 5),
          Text(
            '$current/$total',
            style: AppTextStyle.s11_w500(color: Colors.white)
                .copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

/// Round header button: white disc over the photo, flat once collapsed.
class _CircleAction extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool flat;

  const _CircleAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.flat = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: Semantics(
        button: true,
        label: label,
        child: Material(
          color: flat ? colors.background : Colors.white.withValues(alpha: 0.92),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 40,
              height: 40,
              child: AppIcon(icon, size: 20, color: colors.ink),
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------------------------- head

class _Head extends StatelessWidget {
  final ProductDetailsModel item;

  const _Head({required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final product = item.product;
    final department =
        (product.subDepartment ?? product.mainDepartment ?? '').trim();
    final address = (product.address ?? product.place?.location ?? '').trim();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (department.isNotEmpty || product.isNegotiable)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  if (department.isNotEmpty)
                    _Chip(
                      text: department,
                      color: colors.primaryDeep,
                      bg: colors.primarySoft,
                      icon: AppIcons.tag,
                    ),
                  if (product.isNegotiable)
                    _Chip(
                      text: t.market_negotiable,
                      color: colors.onInverseSurface,
                      bg: colors.inverseSurface,
                      icon: AppIcons.offer,
                    ),
                ],
              ),
            ),
          Text(
            product.name,
            style: AppTextStyle.s24_w700(color: colors.ink).copyWith(height: 1.3),
          ),
          const SizedBox(height: 8),
          ProductPriceText(product: product, size: 20),
          if (address.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                AppIcon(AppIcons.location, color: colors.textColor, size: 16),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    address,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.s13_w500(color: colors.textColor)
                        .copyWith(fontWeight: FontWeight.w400),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  final Color color;
  final Color bg;
  final String? icon;

  const _Chip({required this.text, required this.color, required this.bg, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(AppRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            AppIcon(icon!, size: 14, color: color),
            const SizedBox(width: 5),
          ],
          Text(text, style: AppTextStyle.s12_w600(color: color).copyWith(height: 1.3)),
        ],
      ),
    );
  }
}

/// Condition · views · posted, in the same three tiles a place uses.
class _StatTiles extends StatelessWidget {
  final ProductDetailsModel item;

  const _StatTiles({required this.item});

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    final product = item.product;
    final posted = (product.creationDate ?? '').trim();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _StatTile(
                icon: AppIcons.medal,
                label: t.market_product_condition,
                value: product.isNew ? t.market_condition_new : t.market_condition_used,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _StatTile(
                icon: AppIcons.eye,
                label: t.market_views,
                value: '${product.countView}',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _StatTile(
                icon: AppIcons.clock,
                label: t.market_posted,
                value: posted.isEmpty ? '—' : RelativeDate.format(posted, context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String icon;
  final String label;
  final String value;

  const _StatTile({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(color: colors.shadowColor, blurRadius: 10, offset: const Offset(0, 3)),
        ],
      ),
      // Centred: with the icon in the middle and the text against one edge
      // the tile read as half empty on the other side.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: AppIcon(icon, size: 17, color: colors.primary),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyle.s11_w500(color: colors.textColor).copyWith(height: 1.2),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.s14_w700(color: colors.ink).copyWith(height: 1.3),
          ),
        ],
      ),
    );
  }
}

/// Round labelled actions, disabled rather than hidden so the row never
/// changes shape between listings.
class _QuickActions extends StatelessWidget {
  final ProductDetailsModel item;
  final bool mine;

  const _QuickActions({required this.item, required this.mine});

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    final product = item.product;
    final phone = ContactActions.isValidPhone(product.contactPhone) ? product.contactPhone : null;
    final whatsapp =
        ContactActions.isValidPhone(product.whatsappPhone) ? product.whatsappPhone : phone;
    final hasLocation = (double.tryParse(product.lat ?? '') ?? 0) != 0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
      child: Row(
        children: [
          _QuickAction(
            icon: AppIcons.call,
            label: t.call,
            onTap: phone == null ? null : () => ContactActions.call(phone),
          ),
          _QuickAction(
            icon: AppIcons.chat,
            label: t.whatsapp,
            onTap: whatsapp == null
                ? null
                : () => ContactActions.whatsApp(
                      whatsapp,
                      message: '${product.name} — ${ProductPrice.label(product, context)}',
                    ),
          ),
          _QuickAction(
            icon: AppIcons.directions,
            label: t.directions,
            onTap: !hasLocation
                ? null
                : () => ContactActions.directions(lat: product.lat, lng: product.lng),
          ),
          _QuickAction(
            icon: AppIcons.share,
            label: t.share,
            onTap: () => _shareProduct(context, product),
          ),
        ],
      ),
    );
  }
}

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

class _Description extends StatelessWidget {
  final String text;

  const _Description({required this.text});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: colors.borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(Translate.of(context).details, style: AppTextStyle.s16_w700(color: colors.ink)),
            const SizedBox(height: 8),
            Text(
              text,
              style: AppTextStyle.s14_w400(color: colors.textColor).copyWith(height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}

class _SellerCard extends StatelessWidget {
  final ProductDetailsModel item;

  const _SellerCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final product = item.product;
    final name = product.sellerName;
    if (name.isEmpty) return const SizedBox.shrink();
    final goToPlace = product.placeId == null
        ? null
        : () => AutoRouter.of(context).push(
              PlaceDetailsRoute(id: product.placeId!, isMyPlace: false),
            );

    final card = Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.borderColor),
      ),
      child: Row(
        children: [
          CachedImage(
            url: product.sellerImage,
            width: 48,
            height: 48,
            fit: BoxFit.cover,
            boxShape: BoxShape.circle,
            bgColor: colors.primarySoft,
            zoomImage: false,
            placeHolder: AppIcon(AppIcons.person, size: 21, color: colors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  Translate.of(context).market_seller,
                  style: AppTextStyle.s11_w400(color: colors.textColor),
                ),
                const SizedBox(height: 2),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.s14_w600(color: colors.ink),
                ),
              ],
            ),
          ),
          if (goToPlace != null)
            AppIcon(AppIcons.chevronForward, size: 18, color: colors.textColor),
        ],
      ),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
      child: goToPlace == null
          ? card
          : PressableScale(onTap: goToPlace, semanticLabel: name, child: card),
    );
  }
}

/// Sticky bar: contact actions for a buyer, management actions for the owner.
class _BottomBar extends StatelessWidget {
  final ProductDetailsModel item;
  final ProductDetailsController controller;
  final bool mine;
  final VoidCallback onDelete;

  const _BottomBar({
    required this.item,
    required this.controller,
    required this.mine,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final product = item.product;
    final phone = ContactActions.isValidPhone(product.contactPhone) ? product.contactPhone : null;
    final whatsapp =
        ContactActions.isValidPhone(product.whatsappPhone) ? product.whatsappPhone : phone;

    return Container(
      padding: EdgeInsets.fromLTRB(16, 10, 16, 10 + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.borderColor)),
        boxShadow: [
          BoxShadow(color: colors.shadowColor, blurRadius: 18, offset: const Offset(0, -4)),
        ],
      ),
      child: mine
          ? Row(
              children: [
                Expanded(
                  child: AppTextButton.minCustom(
                    onPressed: () async {
                      final edited = await AutoRouter.of(context).push(
                        EditProductRoute(item: item),
                      );
                      if (edited == true) {
                        controller.changed = true;
                        controller.requester.request();
                      }
                    },
                    text: t.market_edit,
                    bgColor: colors.primary,
                    txtColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 10),
                _SquareAction(icon: AppIcons.trash, onTap: onDelete, danger: true),
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: AppTextButton.minCustom(
                    onPressed: whatsapp == null
                        ? null
                        : () => ContactActions.whatsApp(
                              whatsapp,
                              message:
                                  '${product.name} — ${ProductPrice.label(product, context)}',
                            ),
                    text: t.market_contact_seller,
                    bgColor: whatsapp == null ? colors.disableGray : colors.primary,
                    txtColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 10),
                _SquareAction(
                  icon: AppIcons.call,
                  onTap: phone == null ? null : () => ContactActions.call(phone),
                ),
              ],
            ),
    );
  }
}

/// Secondary action next to the primary button in the bottom bar.
class _SquareAction extends StatelessWidget {
  final String icon;
  final VoidCallback? onTap;
  final bool danger;

  const _SquareAction({required this.icon, required this.onTap, this.danger = false});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = onTap != null;
    final fg = danger ? colors.error : colors.ink;
    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Material(
        color: danger ? colors.error.withValues(alpha: 0.10) : colors.offWhite,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.md),
          onTap: onTap,
          child: SizedBox(
            width: 52,
            height: 48,
            child: Center(child: AppIcon(icon, size: 19, color: fg)),
          ),
        ),
      ),
    );
  }
}

class _DetailsSkeleton extends StatelessWidget {
  const _DetailsSkeleton();

  @override
  Widget build(BuildContext context) {
    return BaseShimmerWidget(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const SkeletonBox(height: 340, radius: 0),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(width: 110, height: 24, radius: AppRadius.pill),
                SizedBox(height: 12),
                SkeletonBox(width: 230, height: 24, radius: 6),
                SizedBox(height: 10),
                SkeletonBox(width: 120, height: 22, radius: 6),
                SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(child: SkeletonBox(height: 96, radius: AppRadius.lg)),
                    SizedBox(width: 8),
                    Expanded(child: SkeletonBox(height: 96, radius: AppRadius.lg)),
                    SizedBox(width: 8),
                    Expanded(child: SkeletonBox(height: 96, radius: AppRadius.lg)),
                  ],
                ),
                SizedBox(height: 18),
                SkeletonBox(height: 90, radius: AppRadius.lg),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
