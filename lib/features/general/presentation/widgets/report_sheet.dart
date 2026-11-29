import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/features/general/domain/moderation/moderation_service.dart';

/// "Report this content": a reason, an optional note, send.
///
/// Required by both app stores for user-generated content. Deliberately
/// short — a report the user abandons halfway is a report nobody files.
Future<void> showReportSheet(
  BuildContext context, {
  required String targetType,
  required String targetId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: context.colors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    builder: (_) => _ReportSheet(targetType: targetType, targetId: targetId),
  );
}

class _ReportSheet extends StatefulWidget {
  final String targetType;
  final String targetId;

  const _ReportSheet({required this.targetType, required this.targetId});

  @override
  State<_ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<_ReportSheet> {
  final TextEditingController _note = TextEditingController();
  String? _reason;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final t = Translate.of(context);
    final result = await ModerationService.report(
      targetType: widget.targetType,
      targetId: widget.targetId,
      reason: _reason,
      note: _note.text.trim(),
    );
    if (!mounted) return;
    result.when(
      isSuccess: (_) {
        Navigator.of(context).pop();
        AppSnackBar.showSimpleToast(msg: t.report_done, type: ToastType.success);
      },
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final reasons = <String>[
      t.report_reason_spam,
      t.report_reason_scam,
      t.report_reason_offensive,
      t.report_reason_wrong,
      t.report_reason_other,
    ];
    return Padding(
      // Lifts the sheet above the keyboard while the note is being typed.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.report_title, style: AppTextStyle.s18_w700(color: colors.ink)),
            const SizedBox(height: 6),
            Text(
              t.report_subtitle,
              style: AppTextStyle.s13_w500(color: colors.textColor)
                  .copyWith(fontWeight: FontWeight.w400, height: 1.5),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final reason in reasons)
                  GestureDetector(
                    onTap: () => setState(() => _reason = reason),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                      decoration: BoxDecoration(
                        color: _reason == reason ? colors.primary : colors.offWhite,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        reason,
                        style: AppTextStyle.s13_w500(
                          color: _reason == reason ? Colors.white : colors.ink,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            GenericTextField(
              fieldTypes: FieldTypes.rich,
              type: TextInputType.multiline,
              action: TextInputAction.newline,
              max: 4,
              controller: _note,
              hint: t.report_note_hint,
              fillColor: colors.surface,
              validate: (value) => null,
            ),
            const SizedBox(height: 18),
            AppTextButton.minCustom(
              // A reason is the one thing the reviewer actually needs.
              onPressed: _reason == null ? null : _send,
              text: t.report_send,
              bgColor: _reason == null ? colors.disableGray : colors.primary,
              txtColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
