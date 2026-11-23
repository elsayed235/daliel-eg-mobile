part of 'place_details_w_imports.dart';

class AddressNameWidget extends StatelessWidget {
  final String? address;
  final String lat;

  final String long;

  const AddressNameWidget({super.key, required this.address, required this.lat, required this.long});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: address != null,
      child: Row(
        children: [
          Expanded(
            child: Text(
              address ?? "",
              style: AppTextStyle.s14_w400(color: context.colors.black).copyWith(height: 1.5),
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          InkWell(
            onTap: () => getIt<Utilities>().navigateToMapWithDirections(
              lat,
              long,
            ),
            child: Icon(
              Icons.location_on_outlined,
              color: context.colors.primary,
              size: 20,
            ),
          )
        ],
      ),
    );
  }
}
