part of 'products_widgets_imports.dart';

class ProductItemWidget extends StatelessWidget {
  const ProductItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=> AutoRouter.of(context).push(const ProductDetailsRoute()),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: context.colors.greyWhite),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedImage(
              url: '',
              width: 50,
              height: 50,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(10),
              placeHolder: Center(child: Image.asset(Res.logo, width: 30, height: 30)),
              bgColor: context.colors.greyWhite,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'سندوتش شاورما',
                    style: AppTextStyle.s14_w500(color: context.colors.black),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'طعام مميزة تجمع بين الأجواء الراقية والمأكولات الشهية المحضرة بأفضل المكونات.',
                    style: AppTextStyle.s12_w400(color: context.colors.grey600),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '15 ج.م',
                    style: AppTextStyle.s16_w600(color: context.colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
