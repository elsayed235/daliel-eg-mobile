part of '../pages/add_place/widgets/add_place_w_imports.dart';

class PlacesHeaderWidget extends StatelessWidget {
  final String title ;
  const PlacesHeaderWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return  Row(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            child: Text(
              title,
              style: AppTextStyle.s14_w400(color: context.colors.black),
            ),
          )
        ]
    );
  }
}
