part of 'review_w_imports.dart';

class BuildServiceCard extends StatelessWidget {
  const BuildServiceCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String image =
        "https://iso.500px.com/wp-content/uploads/2016/11/stock-photo-159533631-1500x1000.jpg";
    return Expanded(
      child: Row(
        children: [
          Text(
            "Service: ",
            style: AppTextStyle.s12_w600(
              color: context.colors.blackOpacity,
            ),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              "Deep Tissue Massage",
              style: AppTextStyle.s12_w500(
                color: context.colors.ink,
              ),
            ),
          ),
          CachedImage(
            url: image,
            width: 23,
            height: 23,
            borderRadius: BorderRadius.circular(10),
          ),
          const SizedBox(width: 5),
          Text(
            "Joao phelix",
            style: AppTextStyle.s12_w500(
              color: context.colors.ink,
            ),
          )
        ],
      ),
    );
  }
}
