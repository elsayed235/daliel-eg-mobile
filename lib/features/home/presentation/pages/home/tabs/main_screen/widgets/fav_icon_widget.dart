part of 'main_screen_w_imports.dart';

class FavIconWidget extends StatelessWidget {
  const FavIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(5).r,
      padding: const EdgeInsets.all(10).r,
      decoration: BoxDecoration(
        color: context.colors.primary.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.favorite_outlined, color: context.colors.white),
    );
  }
}
