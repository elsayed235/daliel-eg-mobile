part of 'real_e_state_details_w_imports.dart';

class RealEStateAppBar extends StatefulWidget implements PreferredSizeWidget {
  final RealStateModel model;

  const RealEStateAppBar({super.key, required this.model});

  @override
  State<RealEStateAppBar> createState() => _RealEStateAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(192);
}

class _RealEStateAppBarState extends State<RealEStateAppBar> {
  final ObsValue<int> tabObs = ObsValue.withInit(0);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: SizedBox(
        height: 320,
        child: Visibility(
          visible: widget.model.images.isNotEmpty && widget.model.images.length > 1,
          replacement: Visibility(
            visible: widget.model.images.isNotEmpty && widget.model.images.length == 1,
            child: CachedImage(
              zoomImage: false,
              haveRadius: true,
              fit: BoxFit.fill,
              url: widget.model.images.first.image,
            ),
          ),
          child: Swiper(
            itemCount: widget.model.images.length,
            pagination: SwiperPagination(
              builder: DotSwiperPaginationBuilder(
                activeColor: context.colors.primary,   // Active dot color
                color: Colors.white,        // Inactive dot color
                size: 8.0,                 // Inactive dot size
                activeSize: 10.0,          // Active dot size
              ),
            ),
            control: const SwiperControl(color: Colors.white),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  AutoRouter.of(context).push(
                    ImageZoomRoute(
                      images: widget.model.images.map((e) => e.image).toList(),
                      position: index,
                    ),
                  );
                },
                child: CachedImage(
                  zoomImage: false,
                  haveRadius: true,
                  fit: BoxFit.fill,
                  url: widget.model.images[index].image,
                ),
              );
            },
            autoplay: false,
            loop: widget.model.images.isNotEmpty ? true : false,
            duration: 800,
          ),
        ),
      ),
      automaticallyImplyLeading: false,
      leading: InkWell(
        onTap: () => AutoRouter.of(context).pop(),
        child: Container(
          height: 50,
          width: 50,
          margin: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.cardPrimary,
          ),
          child: AppIcon(
            color: context.colors.white,
            AppIcons.back,
          ),
        ),
      ),
    );
  }

}
