part of 'home_w_imports.dart';

class AddLocationButton extends StatelessWidget {
  const AddLocationButton({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.select<DeviceCubit, bool>((c) => c.state.model.auth);
    final colors = context.colors;
    return Semantics(
      button: true,
      label: Translate.of(context).add_business_cta,
      child: Material(
        color: colors.primary,
        shape: const CircleBorder(),
        elevation: 0,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () {
            HapticFeedback.lightImpact();
            if (auth) {
              AutoRouter.of(context).push(const AddPlace());
            } else {
              Utilities.showAuthDialog(context);
            }
          },
          child: Ink(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [colors.primary, colors.primaryDeep],
              ),
              boxShadow: [
                BoxShadow(color: colors.primary.withOpacity(0.35), blurRadius: 14, offset: const Offset(0, 6)),
              ],
            ),
            child: const Icon(Icons.add_location_alt_rounded, color: Colors.white, size: 28),
          ),
        ),
      ),
    );
  }
}
