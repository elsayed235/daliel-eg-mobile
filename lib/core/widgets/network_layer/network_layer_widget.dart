import 'dart:io';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class NetworkLayerWidget extends StatefulWidget {
  final Widget child;
  final bool isNetworkConnected;

  const NetworkLayerWidget({
    super.key,
    required this.child,
    required this.isNetworkConnected,
  });

  @override
  State<NetworkLayerWidget> createState() => _NetworkLayerWidgetState();
}

class _NetworkLayerWidgetState extends State<NetworkLayerWidget> {
   final ObsValue<bool> _visibilityObs  = ObsValue<bool>.withInit(false);

   @override
  void didUpdateWidget(covariant NetworkLayerWidget oldWidget) {
     if (!widget.isNetworkConnected) {
       _visibilityObs.setValue(true);
     }else{
       Future.delayed(const Duration(milliseconds: 1000), () {
         _visibilityObs.setValue(false);
       });
     }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: widget.child),
          ObsValueConsumer(
              observable: _visibilityObs,
              builder: (context, visible) {
                return Visibility(
                  visible: visible,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: MediaQuery.sizeOf(context).width,
                    padding: EdgeInsets.only(top: 6, bottom: 6 + (Platform.isIOS ? 4 : 0)),
                    color: widget.isNetworkConnected ? context.colors.success : const Color(0xFF1C1917),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppIcon(
                          widget.isNetworkConnected ? AppIcons.wifi : AppIcons.wifiOff,
                          size: 15,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          // Was always "no internet", even on the green "reconnected" bar.
                          widget.isNetworkConnected
                              ? Translate.of(context).back_online
                              : Translate.of(context).no_internet_connection,
                          style: const AppTextStyle.s12_w500(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                );
              }
          ),
        ],
      ),
    );
  }
}
