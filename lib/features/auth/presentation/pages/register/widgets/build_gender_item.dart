part of 'register_widgets_imports.dart';


class BuildGenderItem extends StatelessWidget {
  final ObsValue<int> bloc ;
  final int changeValue ;
  const BuildGenderItem({Key? key, required this.bloc, required this.changeValue}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: () {
        bloc.setValue(changeValue);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape:  BoxShape.circle,
          color: bloc.getValue() == changeValue ? context.colors.primary : context.colors.white,
          border: Border.all(color: context.colors.primary)
        ),
        child:  AppIcon(AppIcons.check, color: context.colors.white, size: 15),
      ),
    );
  }
}
