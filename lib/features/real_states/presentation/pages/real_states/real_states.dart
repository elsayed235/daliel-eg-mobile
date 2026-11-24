part of 'real_states_imports.dart';

@RoutePage(name: "RealStatesRoute")
class RealStates extends StatefulWidget {
  const RealStates({super.key});

  @override
  State<RealStates> createState() => _RealStatesState();
}

class _RealStatesState extends State<RealStates> {
  late RealEStatesController controller;

  @override
  void initState() {
    controller = RealEStatesController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        onPop: () => AutoRouter.of(context).push(
           Home(initialIndex: 4),
        ),
        title: Translate.of(context).realEstate,
      ),
      body: Column(
        children: [
          Gaps.vGap10,
          CustomTabBar(
            observable: controller.observable,
            onTap: (index) => controller.onChangeTab(
              index,
            ),
            firstVal: Translate.of(context).rent,
            secondVal: Translate.of(context).ownerShip,
          ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     ObsValueConsumer<bool>(
          //       observable: controller.isFurnishedApartment,
          //       builder: (context, obsVale) => Checkbox(
          //         side: BorderSide(
          //           color: context.colors.greyWhite.withOpacity(0.5),
          //           width: 1,
          //         ),
          //         shape: RoundedRectangleBorder(
          //           borderRadius: BorderRadius.circular(4),
          //         ),
          //         value: obsVale,
          //         activeColor: context.colors.primary,
          //         checkColor: context.colors.white,
          //         onChanged: (bool? value) async {
          //           await controller.getIsFurnishedApartment(obsVale);
          //           setState(() {});
          //         },
          //       ),
          //     ),
          //     Text(
          //       Translate.of(context).furnished,
          //       style: AppTextStyle.s14_w500(
          //         color: context.colors.black,
          //       ),
          //     ),
          //     const Spacer()
          //   ],
          // ),
          Expanded(
            child: ObsValueConsumer(
              observable: controller.observable,
              builder: (context, value) => controller.getRealStateTab(),
            ),
          )
        ],
      ),
    );
  }
}
