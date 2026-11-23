part of 'register_widgets_imports.dart';

class BuildRegisterForm extends StatelessWidget {
  final RegisterController controller;
  final VoidCallback? onRegistered;
  final VoidCallback? onLogin;

  const BuildRegisterForm({super.key, required this.controller, this.onRegistered, this.onLogin});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);

    Widget eye(ObsValue<bool> obs, bool hidden) => IconButton(
          onPressed: () {
            obs.setValue(!hidden);
            obs.refresh();
          },
          icon: Icon(hidden ? Icons.visibility_off_rounded : Icons.visibility_rounded, color: colors.grey, size: 20),
        );

    return Form(
      key: controller.formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 140),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        children: [
          AuthHeader(title: t.createAccount, subtitle: t.register_subtitle),
          const SizedBox(height: 28),
          FieldLabel(t.name),
          GenericTextField(
            fillColor: colors.surface,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.name,
            action: TextInputAction.next,
            controller: controller.name,
            // Name had no validation at all (empty names were accepted).
            validate: (value) => (value ?? '').trim().isEmpty ? t.name_required : null,
            hint: t.name,
            prefixIcon: Icon(Icons.person_outline_rounded, color: colors.grey, size: 20),
            margin: const EdgeInsets.only(bottom: 16),
          ),
          FieldLabel(t.mobile_number),
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            controller: controller.phoneNumber,
            type: TextInputType.phone,
            action: TextInputAction.next,
            validate: (value) => value!.validatePhone(),
            fillColor: colors.surface,
            hint: "01xxxxxxxxx",
            prefixIcon: Icon(Icons.phone_iphone_rounded, color: colors.grey, size: 20),
            margin: const EdgeInsets.only(bottom: 16),
          ),
          FieldLabel(t.label_password),
          ObsValueConsumer<bool>(
            observable: controller.passObs,
            builder: (context, hidden) => GenericTextField(
              fieldTypes: hidden ? FieldTypes.password : FieldTypes.normal,
              type: hidden ? TextInputType.visiblePassword : TextInputType.text,
              action: TextInputAction.next,
              validate: (value) => value?.validatePassword(),
              hint: t.label_password,
              controller: controller.password,
              fillColor: colors.surface,
              prefixIcon: Icon(Icons.lock_outline_rounded, color: colors.grey, size: 20),
              margin: const EdgeInsets.only(bottom: 16),
              suffixIcon: eye(controller.passObs, hidden),
            ),
          ),
          FieldLabel(t.label_confirm_password),
          ObsValueConsumer<bool>(
            observable: controller.confirmPassObs,
            builder: (context, hidden) => GenericTextField(
              fieldTypes: hidden ? FieldTypes.password : FieldTypes.normal,
              type: hidden ? TextInputType.visiblePassword : TextInputType.text,
              action: TextInputAction.done,
              fillColor: colors.surface,
              // Previously only length was checked; mismatching passwords
              // were accepted.
              validate: (value) => (value ?? '').isEmpty
                  ? value?.validatePassword()
                  : (value != controller.password.text ? t.passwords_not_match : null),
              hint: t.label_confirm_password,
              controller: controller.passwordConfirm,
              prefixIcon: Icon(Icons.lock_outline_rounded, color: colors.grey, size: 20),
              margin: const EdgeInsets.only(bottom: 12),
              suffixIcon: eye(controller.confirmPassObs, hidden),
            ),
          ),
          BuildRegisterBtn(controller: controller, onRegistered: onRegistered),
          const SizedBox(height: 16),
          Center(
            child: TextButton(
              onPressed: onLogin,
              style: TextButton.styleFrom(backgroundColor: Colors.transparent, minimumSize: const Size(44, 44)),
              child: Text.rich(
                TextSpan(
                  text: '${t.have_account} ',
                  style: AppTextStyle.s14_w400(color: colors.textColor),
                  children: [TextSpan(text: t.visLogin, style: AppTextStyle.s14_w700(color: colors.primaryDeep))],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
