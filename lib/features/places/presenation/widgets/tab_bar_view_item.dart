
import 'package:flutter/material.dart';

class BuildTabBarViewItem extends StatelessWidget {
  final int v ;
  final Widget child;
  final int state ;
  const BuildTabBarViewItem({super.key, required this.v, required this.child, required this.state});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      maintainState: true,
      visible: state == v,
      child:  child
    );
  }
}
