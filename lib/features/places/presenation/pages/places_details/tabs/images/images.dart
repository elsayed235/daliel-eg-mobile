part of 'images_imports.dart';

class Images extends StatelessWidget {
  final PlaceDetailsController controller;

   Images({
    super.key,
    required this.controller,
  }){
    controller.getImages(controller.getPlacesByIdRequester.params.id);
  }
  @override
  Widget build(BuildContext context) {
    return BaseBlocBuilder<List<ImgModel>>(
      bloc: controller.imagesBloc,
      onLoadingWidget: (context) {
        return const Padding(
          padding: EdgeInsets.only(top: 180),
          child: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
      onSuccessWidget: (images) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Visibility(
            visible: images.isNotEmpty,
            replacement: Container(
              alignment: Alignment.center,
              margin: const EdgeInsets.only(top: 150.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Res.emptyFolder,
                    color: context.colors.primary,
                    height: 100,
                    width: 100,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    Translate.of(context).noImages,
                    style: AppTextStyle.s14_w400(color: context.colors.primary),
                  ),
                ],
              ),
            ),
            child: Column(
              children: List.generate(
                images.length,
                (index) {
                  return InkWell(
                    onTap: () => AutoRouter.of(context).push(
                      ImageZoomRoute(images: [images[index].img], position: 0),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: context.colors.greyWhite),
                          boxShadow: [
                            BoxShadow(
                              color: context.colors.offWhite,
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ]),
                      margin: const EdgeInsets.only(bottom: 10),
                      child: CachedImage(
                        zoomImage: true,
                        borderRadius: BorderRadius.circular(10),
                        url: images[index].img,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
