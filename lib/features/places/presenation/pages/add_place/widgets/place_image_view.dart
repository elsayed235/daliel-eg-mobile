part of 'add_place_w_imports.dart';

class PlaceImageView extends StatelessWidget {
  final AddPlaceController controller;

  const PlaceImageView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ObsValueConsumer<File?>(
      observable: controller.image,
      builder: (context, state) {
        if (state == null) {
          return Container();
        }
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Stack(
            alignment: AlignmentDirectional.topEnd,
            children: [
              Container(
                height: 100,
                decoration: BoxDecoration(
                    image: DecorationImage(
                  image: FileImage(state),
                )),
              ),
              InkWell(
                onTap: () {
                  controller.image.setValue(null);
                  controller.image.refresh();
                },
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: AppIcon(
                    AppIcons.close,
                    color: Colors.red,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
