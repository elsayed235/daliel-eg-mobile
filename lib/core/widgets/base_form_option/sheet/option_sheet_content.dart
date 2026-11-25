import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/extensions/common_extension.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/base_form_option/options_requester/option_controller.dart';
import 'package:flutter_tdd/core/widgets/base_form_option/sheet/option_sheet_button.dart';
import 'package:flutter_tdd/core/widgets/bottom_sheet_views/bottom_sheet_button_widget.dart';
import 'package:flutter_tdd/core/widgets/search_form_field/search_form_field.dart';
class OptionSheetContent<T> extends StatefulWidget {
  final String? bottomSheetTitle;
  final bool showSearch;
  final void Function(String v)? onSearch;
  final VoidCallback onSaveTextPressed;
  final String? customSaveText;
  final OptionController<T> controller;
  final WidgetBuilder contentBuilder;
  final double? height;
  final EdgeInsets? contentPadding;
  final bool Function()? allowLeaveConfirmation;
  final VoidCallback? onCancelPressed;
  final bool? addNewOptionEnabled;
  final String? addNewOptionButtonText;
  final VoidCallback? onAddNewOptionPressed;
  final OptionSheetMode optionSheetMode;

  /// When this param is true the buttons will be hidden
  final bool isViewMode;

  const OptionSheetContent(
      {Key? key,
      required this.bottomSheetTitle,
      required this.showSearch,
      this.onSearch,
      required this.onSaveTextPressed,
      this.customSaveText,
      this.allowLeaveConfirmation,
      required this.controller,
      required this.contentBuilder,
      required this.height,
      this.contentPadding,
      this.onCancelPressed,
      this.addNewOptionEnabled,
      this.addNewOptionButtonText,
      this.onAddNewOptionPressed,
      this.isViewMode = false,
      this.optionSheetMode = OptionSheetMode.saveButton})
      : super(key: key);

  @override
  State<OptionSheetContent<T>> createState() => _OptionSheetContentState<T>();
}

class _OptionSheetContentState<T> extends State<OptionSheetContent<T>> {
  final ObsValue<bool> _titleObs = ObsValue.withInit(false);
  bool _isSaveAction = false;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return await _onWillPop(context);
      },
      child: Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: SizedBox(
            height: widget.height ?? context.bodyHeightWithoutAppBar * .6,
            child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Grab handle, then title + search on one compact row.
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        margin: const EdgeInsets.only(top: 10),
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.of(context).disableGray,
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                    if (!widget.bottomSheetTitle.isNullEmptyOrWhitespace || widget.showSearch)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                        child: ObsValueConsumer<bool>(
                          observable: _titleObs,
                          builder: (context, focused) => LayoutBuilder(
                            builder: (context, box) {
                              final hasTitle = !widget.bottomSheetTitle.isNullEmptyOrWhitespace;
                              final canSearch = widget.showSearch && !widget.isViewMode;
                              // Search is a compact field next to the title and
                              // grows to the full row while it has focus.
                              final searchWidth = !canSearch
                                  ? 0.0
                                  : (focused || !hasTitle ? box.maxWidth : box.maxWidth * 0.58);
                              return Row(
                                children: [
                                  if (hasTitle)
                                    Expanded(
                                      child: AnimatedOpacity(
                                        duration: const Duration(milliseconds: 150),
                                        opacity: focused ? 0 : 1,
                                        child: Text(
                                          widget.bottomSheetTitle!,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTextStyle.s16_w700(color: AppColors.of(context).ink),
                                        ),
                                      ),
                                    ),
                                  if (canSearch)
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 240),
                                      curve: Curves.easeOutCubic,
                                      width: searchWidth,
                                      child: SearchFormField(
                                        onChange: widget.onSearch,
                                        onSubmit: widget.onSearch,
                                        onFocus: (val) => _titleObs.setValue(val),
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    Expanded(
                      child: IgnorePointer(
                        /// Prevents interacting if view mode is true
                        ignoring: widget.isViewMode,
                        child: Container(
                          alignment: Alignment.topCenter,
                          margin: widget.contentPadding ??
                              const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                          child: BlocBuilder(
                              bloc: widget.controller,
                              builder: (context, __) {
                                return widget.contentBuilder(context);
                              }),
                        ),
                      ),
                    ),

                    /// Buttons
                    _sheetButtons(),
                    const SizedBox(height: 16)
                  ],
                )),
          ),
        ),
      ),
    );
  }

  Widget _sheetButtons() {
    if (widget.isViewMode) {
      /// Done button
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            AppTextButton.minPrimary(
              text: Translate.s.done,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      );
    } else {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Add new option button
          widget.addNewOptionEnabled ?? false
              ? Flexible(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 18),
                    child: AppTextButton.maxWhite(
                      onPressed: () {
                        widget.onAddNewOptionPressed?.call();
                      },
                      text: "+ ${widget.addNewOptionButtonText ?? Translate.s.add_new_item}",
                    ),
                  ),
                )
              : const Spacer(),

          /// Save and cancel buttons
          if (widget.optionSheetMode == OptionSheetMode.saveButton)
            BottomSheetButtonWidget(
              onSaveTextPressed: () {
                _isSaveAction = true;
                widget.onSaveTextPressed();
              },
              onCancelPressed: widget.onCancelPressed,
              customSaveText: widget.customSaveText,
              // allowLeaveConfirmation: widget.allowLeaveConfirmation,
            )
        ],
      );
    }
  }

  Future<bool> _onWillPop(BuildContext context) async {
    if (_isSaveAction) {
      return true;
    }
    // if (widget.allowLeaveConfirmation != null) {
    //   if (widget.allowLeaveConfirmation!.call()) {
    //     var result = await AppBottomSheets.showLeavePageConfirm(context);
    //     if (result) {
    //       return true;
    //     }
    //   } else {
    //     return true;
    //   }
    // } else {
    //   return false;
    // }
    return false;
  }
}

extension MediaQueryExtension on BuildContext {
  double get height => MediaQuery.of(this).size.height;

  double get bodyHeight =>
      MediaQuery.of(this).size.height -
          MediaQuery.of(this).viewPadding.top -
          MediaQuery.of(this).viewInsets.top;

  double get bodyHeightWithoutAppBar => bodyHeight - 53;

  double get width => MediaQuery.of(this).size.width;

  double get px => MediaQuery.of(this).devicePixelRatio;

  double get keyBoardHeight => MediaQuery.of(this).viewInsets.bottom;

  bool get isRTLDirection {
    final TextDirection currentDirection = Directionality.of(this);
    return currentDirection == TextDirection.rtl;
  }
}