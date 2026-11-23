part of 'intro_w_imports.dart';

class BuildLogo extends StatelessWidget {
  const BuildLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return FadeSlideIn(
      child: Container(
        margin: const EdgeInsets.only(top: 32, bottom: 20),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: colors.surface,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: colors.primary.withOpacity(0.18), blurRadius: 30, offset: const Offset(0, 12))],
        ),
        child: Hero(tag: Res.logo, child: Image.asset(Res.logo, height: 88, width: 88)),
      ),
    );
  }
}
