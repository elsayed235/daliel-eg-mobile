part of 'home_w_imports.dart';

class AddLocationButton extends StatelessWidget {
  const AddLocationButton({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<DeviceCubit>().state.model.auth;
    return InkWell(
      onTap: () {
        if (auth) {
          AutoRouter.of(context).push(const AddPlace());
        } else {
          Utilities.showAuthDialog(context);
        }
      },
      child: Container(
        height: 56,
        width: 56,
        decoration: BoxDecoration(shape: BoxShape.circle, color: context.colors.primary),
        alignment: Alignment.center,
        child: SvgPicture.asset(Res.locationAdd),
      ),
    );
  }
}
