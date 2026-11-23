part of 'more_w_imports.dart';

class ConfirmDialog extends StatelessWidget {
  final VoidCallback onPressed;
  final String confirmText;

  const ConfirmDialog(
      {super.key, required this.onPressed, required this.confirmText});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        dialogBackgroundColor: Colors.white,
        dialogTheme: const DialogTheme(
          backgroundColor: Colors.white,
        ),
      ),
      child: CupertinoAlertDialog(
        title: Text(
          confirmText,
          style: TextStyle(
            color: context.colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: GoogleFonts.cairo().fontFamily,
          ),
        ),
        actions: [
          CupertinoDialogAction(
            child: Text(
              Translate.of(context).no,
              style:  TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontFamily: GoogleFonts.cairo().fontFamily,
              ),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            child: Text(
              Translate.of(context).yes,
              style:  TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontFamily: GoogleFonts.cairo().fontFamily,

              ),
            ),
            onPressed: () {
              onPressed.call();
            },
          ),
        ],
      ),
    );
  }
}
