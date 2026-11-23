import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

class BuildAppBarIcon extends StatelessWidget {
  final Widget icon ;
  final void Function()? onTab ;
  const BuildAppBarIcon({super.key, required this.icon, this.onTab});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Container(
        padding: const EdgeInsets.all(5),
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
          decoration:  BoxDecoration(
              color: context.colors.cardPrimary,
              shape: BoxShape.circle
          ),
          child: icon
      ),
    );
  }
}
