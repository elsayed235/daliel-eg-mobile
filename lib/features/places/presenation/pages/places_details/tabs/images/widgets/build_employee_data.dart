part of 'images_w_imports.dart';
class BuildEmployeeData extends StatelessWidget {
  const BuildEmployeeData({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String image =
        "https://iso.500px.com/wp-content/uploads/2016/11/stock-photo-159533631-1500x1000.jpg";
    return  Row(children: [
      CachedImage(
        url: image,
        width: 36,
        height: 36,
        borderRadius: BorderRadius.circular(5),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
               "JOHN Doe",
              style: AppTextStyle.s14_w800(color: context.colors.ink),
            ),
            Row(
              children: [
                Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    child:  AppIcon(
                      AppIcons.starFill,
                      color: context.colors.primary,
                    )),
                Text(
                     "5",
                    style: AppTextStyle.s12_w700(color: context.colors.primary),
                ),
              ],
            ),
          ],
        ),
      ),
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: context.colors.lightGreen, borderRadius:  BorderRadius.circular(20)),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        child:  Text(
             "25 jan 2022",
            style: AppTextStyle.s12_w700(color: context.colors.primary),
        ),
      ),
    ],);
  }
}
