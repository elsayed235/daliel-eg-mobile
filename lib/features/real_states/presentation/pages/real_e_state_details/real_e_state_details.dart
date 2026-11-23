part of 'real_e_state_details_imports.dart';

@RoutePage(name: 'RealEstateDetailsRoute')
class RealEstateDetails extends StatefulWidget {
  final RealStateModel model;

  const RealEstateDetails({super.key, required this.model});

  @override
  State<RealEstateDetails> createState() => _RealEstateDetailsState();
}

class _RealEstateDetailsState extends State<RealEstateDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: RealEStateAppBar(model: widget.model),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  textAlign: TextAlign.start,
                  widget.model.title ?? "",
                  style:
                      const AppTextStyle.s16_w500(color: Colors.black).copyWith(
                    height: 1.5,
                  ),
                ),
                Text(
                  textAlign: TextAlign.start,
                  widget.model.desc ?? "",
                  style:
                      const AppTextStyle.s14_w400(color: Colors.black).copyWith(
                    height: 1.5,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      textAlign: TextAlign.start,
                      widget.model.type == 0
                          ? Translate.of(context).rent
                          : Translate.of(context).ownerShip,
                      style: AppTextStyle.s14_w500(
                        color: context.colors.primary,
                      ).copyWith(
                        height: 1.5,
                      ),
                    ),
                    Gaps.hGap10,
                    if (widget.model.isFurnishedApartment)
                      Text(
                        textAlign: TextAlign.start,
                        Translate.of(context).furnished,
                        style: AppTextStyle.s14_w500(
                          color: context.colors.primary,
                        ).copyWith(
                          height: 1.5,
                        ),
                      ),
                  ],
                ),
                if (widget.model.location != null)
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.model.location ?? "",
                          style: AppTextStyle.s14_w400(
                            color: context.colors.blackOpacity,
                          ).copyWith(
                            height: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      InkWell(
                        onTap: () =>
                            getIt<Utilities>().navigateToMapWithDirections(
                          widget.model.lat ?? "0.0",
                          widget.model.lng ?? "0.0",
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(top: 10),
                          decoration: const BoxDecoration(
                              color: Colors.red, shape: BoxShape.circle),
                          padding: const EdgeInsets.all(7),
                          child: const Icon(Icons.location_on_outlined,
                              color: Colors.white),
                        ),
                      )
                    ],
                  ),
              ],
            ),
          ),
          Divider(
            color: context.colors.blackOpacity.withOpacity(0.1),
            thickness: 1,
          ),
          if (widget.model.phoneNumber != null)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Text(
                    widget.model.phoneNumber ?? "",
                    style: AppTextStyle.s12_w600(
                      color: context.colors.black,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () => getIt<Utilities>().launchPhoneCall(
                      widget.model.phoneNumber ?? "",
                      context,
                    ),
                    onLongPress: () => getIt<ShareServices>().copyToClipBoard(
                      widget.model.phoneNumber ?? "",
                    ),
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: context.colors.selectedCard,
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(
                        Res.call,
                        color: context.colors.primary,
                        height: 20,
                        width: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
