part of 'product_details_widgets_imports.dart';

class ProductDetailsInfo extends StatelessWidget {
  const ProductDetailsInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "سندوتش شاورما",
                  style: AppTextStyle.s16_w600(color: context.colors.black),
                ),
              ),
              Expanded(
                child: Text(
                  "2,500 ج",
                  style: AppTextStyle.s18_w600(color: context.colors.primary),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          Gaps.vGap5,
          Row(
            children: [
              SvgPicture.asset(Res.locationMark),
              Gaps.hGap5,
              Expanded(
                child: Text(
                  "دمياط الجديدة . 12 كم",
                  style: AppTextStyle.s14_w400(color: context.colors.grey600),
                ),
              ),
            ],
          ),
          Gaps.vGap10,
          Container(
            margin: const EdgeInsets.symmetric(vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "تفاصيل المنتج",
                  style: AppTextStyle.s14_w500(color: context.colors.black),
                ),
                Gaps.vGap5,
                Text(
                  "سندوتش شاورما متحضر بعناية من شرائح لحم/دجاج متبّلة بتتبيلة خاصة، ومطهوّة على الطريقة الأصيلة.  بيجي في عيش طري، ومعاه خضار فريش وصوصات مميزة (تومية / ثومية / صوص حار – حسب اختيارك).  الطعم اللي هيخليك تطلبه تاني!",
                  style: AppTextStyle.s14_w400(color: context.colors.grey600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
