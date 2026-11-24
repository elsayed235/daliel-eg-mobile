part of 'my_places_w_imports.dart';

/// Load error for "my places": the shared animated error state with Try again.
class MyPlacesErrorBuilder extends StatelessWidget {
  final String error;
  final VoidCallback onPressed;

  const MyPlacesErrorBuilder({super.key, required this.error, required this.onPressed});

  @override
  Widget build(BuildContext context) => EmptyStateView.error(onRetry: onPressed);
}
