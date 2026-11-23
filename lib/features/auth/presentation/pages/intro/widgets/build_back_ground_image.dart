part of 'intro_w_imports.dart';

/// Warm gradient with slow ambient orbs (replaces a stretched bitmap that
/// used the old palette).
class BuildBackGroundImage extends StatelessWidget {
  const BuildBackGroundImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [colors.primarySoft, colors.background, colors.background],
              ),
            ),
          ),
          AmbientOrbs(
            colors: [
              colors.primary.withOpacity(0.14),
              colors.secondary.withOpacity(0.12),
              colors.primaryLight.withOpacity(0.45),
            ],
          ),
        ],
      ),
    );
  }
}
