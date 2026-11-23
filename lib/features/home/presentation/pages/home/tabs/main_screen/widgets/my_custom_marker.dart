part of 'main_screen_w_imports.dart';

class MyCustomMarker extends StatelessWidget {
  final PlaceModel place;

  const MyCustomMarker({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110.h,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.circular(25.r),
        image: const DecorationImage(
          image: AssetImage(Res.marker),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                place.distance.toStringAsFixed(2),
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.s12_w700(color: context.colors.black),
              )),
          Image.asset(
            Res.marker,
            fit: BoxFit.fill,
          ),
        ],
      ),
    );
  }
}
