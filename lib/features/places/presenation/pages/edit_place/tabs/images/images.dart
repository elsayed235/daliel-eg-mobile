 part of 'images_imports.dart';
class EditPlaceImages extends StatelessWidget {
  final EditPlacesController controller;
  final int placeId ;
  const EditPlaceImages({super.key, required this.controller, required this.placeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: InkWell(
        onTap: () => controller.getImages(context, placeId),
        child: Container(
          decoration: BoxDecoration(
            color: context.colors.primary,
            shape: BoxShape.circle,
          ),
          padding: const EdgeInsets.all(10),
          child: AppIcon(
            AppIcons.plus,
            color: context.colors.white,
            size: 30,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ObsValueConsumer(
          observable: controller.placeImagesObs,
          builder: (context, images) {
            return Visibility(
              visible: images.isNotEmpty,
              replacement: Container(
                alignment: Alignment.center,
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
              child: ListView(
                children: List.generate(
                  images.length,
                      (index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Stack(
                        alignment: AlignmentDirectional.topEnd,
                        children: [
                          CachedImage(
                            borderRadius: BorderRadius.circular(10),
                            url: images[index].img,
                            height: 150,
                            width: double.infinity,
                          ),
                          InkWell(
                            onTap: () => controller.confirmDeleteImage(images[index].id, context, index),
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: AppIcon(
                                AppIcons.close,
                                color: context.colors.ink,
                                size: 25,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
