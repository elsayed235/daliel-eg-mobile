part of 'servies_w_imports.dart';

class BuildServicesItem extends StatelessWidget {
  final int index;

  const BuildServicesItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    Size screen = MediaQuery.of(context).size;
    String image = "https://iso.500px.com/wp-content/uploads/2016/11/stock-photo-159533631-1500x1000.jpg";
    return Container(
      decoration: BoxDecoration(
        color: index == 1 ? context.colors.selectedCard : Colors.transparent,
        border: Border.symmetric(
          horizontal: BorderSide(
            color: index == 1 ? context.colors.primary : Colors.transparent,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 112,
      width: screen.width,
      child: Row(
        children: [
          CachedImage(
            url: image,
            width: 56,
            height: 65,
            borderRadius: BorderRadius.circular(5),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Anti Aging Facial",
                  style: AppTextStyle.s14_w500(color: context.colors.primary),
                ),
                Gaps.vGap8,
                Row(
                  children: [
                    Text(
                      "AED 180",
                      style: AppTextStyle.s12_w700(color: context.colors.primary),
                    ),
                    Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        child: const Icon(
                          Icons.access_time,
                          color: Colors.grey,
                        )),
                    const Text(
                      "45 min",
                      style: AppTextStyle.s12_w700(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Icon(
            Icons.visibility_outlined,
            color: Colors.grey,
          ),
          Container(
            margin: const EdgeInsets.only(left: 5),
            decoration: BoxDecoration(shape: BoxShape.circle, color: context.colors.primary),
            padding: const EdgeInsets.all(5),
            child: Icon(
              Icons.done,
              color: context.colors.white,
              size: 15,
            ),
          )
        ],
      ),
    );
  }
}
