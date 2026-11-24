part of 'servies_w_imports.dart';

class BuildServicesHeader extends StatelessWidget {
  final String title;

  final String count;

  const BuildServicesHeader(
      {super.key, required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Text(
            title,
            style: AppTextStyle.s14_w500(color: context.colors.ink),
          ),
          Container(
            margin: const EdgeInsets.only(left: 10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: context.colors.primary, shape: BoxShape.circle),
            child: Text(
              count,
              style: AppTextStyle.s12_w400(color: context.colors.white),
            ),
          )
        ],
      ),
    );
  }
}
