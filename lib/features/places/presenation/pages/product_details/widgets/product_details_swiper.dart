part of 'product_details_widgets_imports.dart';

class ProductDetailsSwiper extends StatelessWidget {
  const ProductDetailsSwiper({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170.h,
      margin: const EdgeInsets.only(top: 10),
      child: Stack(
        children: [
          Swiper(
            itemBuilder: (context, index) {
              return CachedImage(
                zoomImage: false,
                haveRadius: true,
                fit: BoxFit.fill,
                url: '',
                placeHolder: Center(child: Image.asset(Res.logo, width: 50, height: 50)),
                bgColor: context.colors.greyWhite,
              );
            },
            autoplay: true,
            duration: 800,
            itemCount: 10,
          ),
          Positioned(
            bottom: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: context.colors.black.withOpacity(.6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '01/10',
                style: AppTextStyle.s12_w400(color: context.colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
