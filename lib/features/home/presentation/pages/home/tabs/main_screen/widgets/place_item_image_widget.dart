part of 'main_screen_w_imports.dart';

class PlaceItemImgWidget extends StatelessWidget {
  final PlaceModel? model;
  final VoidCallback? onTap;
  final bool isMyPlace;
  final VoidCallback refresh;
  final double height;

  final VoidCallback deletePlace;

  const PlaceItemImgWidget({
    super.key,
    required this.model,
    this.onTap,
    required this.isMyPlace,
    required this.refresh,
    required this.deletePlace,
    this.height = 150,
  });

  @override
  Widget build(BuildContext context) {
    final place = model!;
    final colors = context.colors;
    final hasRating = (place.rate ?? 0) > 0 && place.totalRatings > 0;

    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedImage(
            zoomImage: false,
            haveRadius: false,
            width: double.infinity,
            height: height,
            url: place.img ?? '',
            fit: BoxFit.cover,
          ),
          // Soft top scrim so white badges stay legible on bright photos.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.center,
                colors: [Color(0x33000000), Color(0x00000000)],
              ),
            ),
          ),
          PositionedDirectional(
            top: 10,
            start: 10,
            child: hasRating
                ? _Badge(
                    background: colors.surface,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star_rounded, size: 15, color: colors.star),
                        const SizedBox(width: 3),
                        Text(
                          (place.rate ?? 0).toStringAsFixed(1),
                          style: AppTextStyle.s12_w700(color: colors.ink).copyWith(height: 1.2),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          "(${place.totalRatings})",
                          style: AppTextStyle.s11_w400(color: colors.textColor).copyWith(height: 1.2),
                        ),
                      ],
                    ),
                  )
                : _Badge(
                    background: colors.surface,
                    child: Text(
                      Translate.of(context).new_badge,
                      style: AppTextStyle.s11_w700(color: colors.primaryDeep).copyWith(height: 1.2),
                    ),
                  ),
          ),
          if (onTap != null)
            PositionedDirectional(
              top: 6,
              end: 6,
              child: _FavButton(isFav: place.isFav, onTap: onTap!),
            ),
          if (place.isSpecial)
            PositionedDirectional(
              bottom: 10,
              start: 10,
              child: _Badge(
                background: colors.primary,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.workspace_premium_rounded, size: 14, color: Colors.white),
                    const SizedBox(width: 3),
                    Text(
                      Translate.of(context).special,
                      style: const AppTextStyle.s11_w700(color: Colors.white).copyWith(height: 1.2),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final Widget child;
  final Color background;

  const _Badge({required this.child, required this.background});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(100),
        boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 2))],
      ),
      child: child,
    );
  }
}

/// 44x44 touch target with a 34px visual, animated heart.
class _FavButton extends StatelessWidget {
  final bool isFav;
  final VoidCallback onTap;

  const _FavButton({required this.isFav, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: isFav ? Translate.of(context).itemDeletedFromFav : Translate.of(context).itemAddedToFav,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 2))],
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                transitionBuilder: (child, anim) => ScaleTransition(
                  scale: CurvedAnimation(parent: anim, curve: Curves.easeOutBack),
                  child: child,
                ),
                child: Icon(
                  isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  key: ValueKey(isFav),
                  size: 19,
                  color: isFav ? const Color(0xFFE11D48) : context.colors.ink,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
