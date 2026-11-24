part of 'my_places_w_imports.dart';
class MyPlacesErrorBuilder extends StatelessWidget {
  final String error ;
  final VoidCallback onPressed;
  const MyPlacesErrorBuilder({super.key, required this.error, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            textAlign: TextAlign.center,
            error.toString(),
            style: AppTextStyle.s14_w500(color: context.colors.ink),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              onPressed.call();
            },
            child: Text(
              Translate.of(context).retry,
              style: AppTextStyle.s14_w500(
                color: context.colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }
}
