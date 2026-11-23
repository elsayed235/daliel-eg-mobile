part of 'register_widgets_imports.dart';

class BuildGenderSelect extends StatelessWidget {
  final ObsValue<int> bloc ;
  const BuildGenderSelect({super.key, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return ObsValueConsumer<int>(
      observable: bloc,
      builder: (context, value) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(Translate.of(context).gender, style: AppTextStyle.s16_w700(color: context.colors.black))),

              Row(
                children: [
                 BuildGenderItem(bloc: bloc, changeValue:1),
                  Text("male", style: AppTextStyle.s16_w700(color: context.colors.black),),
                  const Spacer(),
                  BuildGenderItem(bloc: bloc, changeValue: 2),
                  Text( "female", style: AppTextStyle.s14_w800(color: context.colors.black),),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}
