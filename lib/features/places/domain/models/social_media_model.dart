class SocialMediaModel {
  final String icon;
  final String? value;
  final void Function() onTap;

  const SocialMediaModel({
    required this.icon,
    this.value,
    required this.onTap,
  });
}
