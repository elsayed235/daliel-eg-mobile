part of 'add_place_w_imports.dart';

/// Sticky primary action: full-width pill (was a 10px-radius box).
class PlaceAdditionBtn extends StatelessWidget {
  final AddPlaceController controller;

  const PlaceAdditionBtn({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: SizedBox(
          height: AppRadius.buttonHeight,
          child: FilledButton(
            onPressed: () => controller.appPlace(context),
            child: Text(Translate.of(context).add),
          ),
        ),
      ),
    );
  }
}
