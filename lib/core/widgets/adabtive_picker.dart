import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rounded_date_picker/flutter_rounded_date_picker.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class AdaptivePicker {
  static void datePicker(
      {required BuildContext context,
      required Function(DateTime? date) onConfirm,
      required String title,
      DateTime? initial,
      DateTime? minDate,
      required DateTime maxDate}) async {
    if (Platform.isIOS) {
      _iosDatePicker(context, onConfirm, title,
          initial: initial, minDate: minDate);
    } else {
      _androidDatePicker(context, onConfirm,
          initial: initial, minDate: minDate);
    }
  }

  static void _androidDatePicker(
      BuildContext context, Function(DateTime? date) onConfirm,
      {DateTime? initial, DateTime? minDate}) {
    showRoundedDatePicker(
        context: context,
        firstDate: DateTime(1970),
        borderRadius: 16,
        height: 300,
        theme: ThemeData.light().copyWith(
          primaryColor: context.colors.primary,
          buttonTheme: const ButtonThemeData(textTheme: ButtonTextTheme.primary),
        )).then(onConfirm);
  }

  static void _iosDatePicker(
      BuildContext context, Function(DateTime? date) onConfirm, String title,
      {DateTime? initial, DateTime? minDate}) {
    _bottomSheet(
      context: context,
      child: cupertinoDatePicker(
        context,
        onConfirm,
        title,
        initial: initial,
        minDate: minDate,
      ),
    );
  }

  static Widget cupertinoDatePicker(
      BuildContext context, Function(DateTime? date) onConfirm, String title,
      {DateTime? initial, DateTime? minDate}) {
    DateTime date = DateTime.now();
    return SizedBox(
      height: 260,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style:
                      AppTextStyle.s14_w500(color: context.colors.blackOpacity),
                ),
                ElevatedButton(
                  onPressed: () {
                    onConfirm(date);
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: context.colors.white,
                  ),
                  child: Text(
                    "Done",
                    style: AppTextStyle.s14_w400(color: context.colors.primary),
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            child: CupertinoDatePicker(
              backgroundColor: context.colors.secondary,
              initialDateTime: initial ?? DateTime.now(),
              onDateTimeChanged: (date) {
                date = date;
              },
              minimumDate:
                  minDate ?? DateTime.now().add(const Duration(days: -1)),
              mode: CupertinoDatePickerMode.date,
            ),
          ),
        ],
      ),
    );
  }

  static void timePicker(
      {required BuildContext context,
      required String title,
      required Function(DateTime? date) onConfirm}) async {
    if (Platform.isIOS) {
      _iosTimePicker(context, title, onConfirm);
    } else {
      _androidTimePicker(context, onConfirm);
    }
  }

  static void _androidTimePicker(
      BuildContext context, Function(DateTime date) onConfirm) {
    var now = DateTime.now();
    showRoundedTimePicker(
      context: context,
      locale: const Locale('en', 'US'),
      theme: ThemeData(
        primaryColor: context.colors.primary,
        buttonTheme: const ButtonThemeData(textTheme: ButtonTextTheme.primary),
      ),
      initialTime: TimeOfDay.now(),
    ).then((time) => onConfirm(
        DateTime(now.year, now.month, now.day, time!.hour, time.minute)));
  }

  static void _iosTimePicker(
      BuildContext context, String title, Function(DateTime? date) onConfirm) {
    _bottomSheet(
      context: context,
      child: cupertinoTimePicker(context, title, onConfirm),
    );
  }

  static Widget cupertinoTimePicker(
      BuildContext context, String title, Function(DateTime? date) onConfirm) {
    DateTime date = DateTime.now();
    return SizedBox(
      height: 300,
      child: Column(
        children: [
          Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: AppTextStyle.s14_w500(
                        color: context.colors.blackOpacity),
                  ),
                  SizedBox(
                    height: 30,
                    child: ElevatedButton(
                      onPressed: () {
                        onConfirm(date);
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                          elevation: 0, backgroundColor: context.colors.white),
                      child: Text(
                        "Done",
                        style: AppTextStyle.s14_w400(
                            color: context.colors.primary),
                      ),
                    ),
                  )
                ],
              )),
          Flexible(
              child: CupertinoDatePicker(
            onDateTimeChanged: (date) {
              date = date;
            },
            mode: CupertinoDatePickerMode.time,
          )),
        ],
      ),
    );
  }

  static Future _bottomSheet(
      {required BuildContext context, required Widget child}) {
    return showModalBottomSheet(
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(13), topRight: Radius.circular(13)),
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      context: context,
      builder: (context) => SizedBox(
        height: 340,
        child: child,
      ),
    );
  }
}
