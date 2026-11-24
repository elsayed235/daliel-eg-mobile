part of 'edit_real_state_w_imports.dart';

class EditRealEstateImagesWidget extends StatelessWidget {
  final EditRealStateController controller;

  const EditRealEstateImagesWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ObsValueConsumer<EditImageModel>(
      observable: controller.editImageObs,
      builder: (context, images) {
        return Wrap(
          children: [
            ...List.generate(
              images.existedItems.length,
              (index) => Stack(alignment: Alignment.topLeft, children: [
                Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: CachedImage(
                    borderRadius: BorderRadius.circular(10),
                    height: 80,
                    width: 80,
                    url: images.existedItems[index].image,
                  ),
                ),
                GestureDetector(
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                    child: AppIcon(
                      AppIcons.close,
                      color: Colors.red,
                      size: 20,
                    ),
                  ),
                  onTap: () => controller.removeExitedImage(
                    images.existedItems[index],
                  ),
                ),
              ]),
            ),
            ...List.generate(
              images.addedItems.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                alignment: AlignmentDirectional.topEnd,
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  border: Border.all(color: context.colors.primary),
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: FileImage(
                      images.addedItems[index],
                    ),
                  ),
                ),
                child: InkWell(
                  onTap: () => controller.removeAddedImage(images.addedItems[index]),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: AppIcon(
                      AppIcons.close,
                      color: Colors.red,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () =>controller.pickImage(context),
              child: Container(
                padding: const EdgeInsets.all(5),
                margin: const EdgeInsets.only(top: 30),
                decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(15)
                ),
                child: AppIcon(
                  size: 20,
                  AppIcons.plus,
                  color: context.colors.white,
                ),
              ),
            )
          ],
        );
      },
    );
  }
}
