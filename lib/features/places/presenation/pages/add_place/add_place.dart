part of 'add_place_imports.dart';

/// Add place as a 4-step flow (basic info → contact & hours → location →
/// social), with a progress header, per-step validation, and Back / Next
/// pills. Steps stay alive so nothing typed is lost when going back.
@RoutePage(name: "AddPlace")
class AddPlace extends StatefulWidget {
  const AddPlace({super.key});

  @override
  State<AddPlace> createState() => _AddPlaceState();
}

class _AddPlaceState extends State<AddPlace> {
  late AddPlaceController controller;
  final List<GlobalKey<FormState>> _keys = List.generate(4, (_) => GlobalKey<FormState>());
  int _step = 0;

  @override
  void initState() {
    controller = AddPlaceController();
    super.initState();
  }

  List<String> _titles(BuildContext context) {
    final t = Translate.of(context);
    return [t.step_basic, t.step_contact, t.step_location, t.step_social];
  }

  bool _validateStep() {
    final formOk = _keys[_step].currentState?.validate() ?? true;
    switch (_step) {
      case 0:
        if (controller.selectedCats.isEmpty) {
          AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من إختيار القسم');
          return false;
        }
        if (controller.selectedSubCatsObs.getValue().isEmpty) {
          AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من أختيار القسم الفرعى');
          return false;
        }
      case 1:
        if (controller.timeFromObs.getValue().isEmpty) {
          AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من أختيار وقت بداية العمل');
          return false;
        }
        if (controller.timeToObs.getValue().isEmpty) {
          AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من أختيار وقت نهاية العمل');
          return false;
        }
    }
    return formOk;
  }

  void _next() {
    FocusScope.of(context).unfocus();
    if (!_validateStep()) return;
    HapticFeedback.selectionClick();
    if (_step == _keys.length - 1) {
      controller.appPlace(context);
    } else {
      setState(() => _step++);
    }
  }

  void _back() {
    FocusScope.of(context).unfocus();
    if (_step == 0) {
      AutoRouter.of(context).maybePop();
    } else {
      HapticFeedback.selectionClick();
      setState(() => _step--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final total = _keys.length;
    final steps = <Widget>[
      AddPlaceStepBasic(controller: controller),
      AddPlaceStepContact(controller: controller),
      AddPlaceStepLocation(controller: controller),
      AddPlaceStepSocial(controller: controller),
    ];
    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: const AddPLaceAppBar(),
        body: Column(
          children: [
            // ---- progress header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.step_of(_step + 1, total),
                    style: AppTextStyle.s12_w500(color: colors.textColor),
                  ),
                  const SizedBox(height: 2),
                  Text(_titles(context)[_step], style: AppTextStyle.s18_w700(color: colors.ink)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (var i = 0; i < total; i++)
                        Expanded(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOutQuint,
                            height: 5,
                            margin: EdgeInsetsDirectional.only(end: i == total - 1 ? 0 : 6),
                            decoration: BoxDecoration(
                              color: i <= _step ? colors.primary : colors.greyWhite,
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            // ---- steps (kept alive, slide between)
            Expanded(
              child: FadeIndexedStack(
                index: _step,
                children: [
                  for (var i = 0; i < total; i++)
                    Form(
                      key: _keys[i],
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                        children: [steps[i]],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                if (_step > 0) ...[
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 52,
                      child: OutlinedButton(onPressed: _back, child: Text(t.previous)),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  flex: 3,
                  child: SizedBox(
                    height: 52,
                    child: FilledButton(
                      onPressed: _next,
                      child: Text(_step == total - 1 ? t.add : t.next),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
