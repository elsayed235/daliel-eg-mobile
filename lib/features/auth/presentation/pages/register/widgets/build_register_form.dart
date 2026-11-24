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
          icon: AppIcon(hidden ? AppIcons.eyeOff : AppIcons.eye, color: colors.grey, size: 20),
        );

    return Form(
      key: controller.formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 140),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        children: [
          AuthHeader(title: t.createAccount, subtitle: t.register_subtitle),
          const SizedBox(height: 32),
          FieldLabel(t.name),
          GenericTextField(
            fillColor: AuthFieldStyle.fill(context),
            enableBorderColor: Colors.transparent,
            radius: AuthFieldStyle.radius,
            contentPadding: AuthFieldStyle.padding,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.name,
            action: TextInputAction.next,
            controller: controller.name,
            // Name had no validation at all (empty names were accepted).
            validate: (value) => (value ?? '').trim().isEmpty ? t.name_required : null,
            hint: t.name,
            margin: const EdgeInsets.only(bottom: 16),
          ),
          FieldLabel(t.mobile_number),
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            controller: controller.phoneNumber,
            type: TextInputType.phone,
            action: TextInputAction.next,
            validate: (value) => value!.validatePhone(),
            fillColor: AuthFieldStyle.fill(context),
            enableBorderColor: Colors.transparent,
            radius: AuthFieldStyle.radius,
            contentPadding: AuthFieldStyle.padding,
            hint: "01xxxxxxxxx",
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
              fillColor: AuthFieldStyle.fill(context),
              enableBorderColor: Colors.transparent,
              radius: AuthFieldStyle.radius,
              contentPadding: AuthFieldStyle.padding,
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
              fillColor: AuthFieldStyle.fill(context),
              enableBorderColor: Colors.transparent,
              radius: AuthFieldStyle.radius,
              contentPadding: AuthFieldStyle.padding,
              // Previously only length was checked; mismatching passwords
              // were accepted.
              validate: (value) => (value ?? '').isEmpty
                  ? value?.validatePassword()
                  : (value != controller.password.text ? t.passwords_not_match : null),
              hint: t.label_confirm_password,
              controller: controller.passwordConfirm,
              margin: const EdgeInsets.only(bottom: 8),
              suffixIcon: eye(controller.confirmPassObs, hidden),
            ),
          ),
          // Terms agreement (required).
          ObsValueConsumer<bool>(
            observable: controller.termsObs,
            builder: (context, agreed) => Row(
              children: [
                SizedBox(
                  width: 32,
                  height: 32,
                  child: Checkbox(
                    value: agreed,
                    onChanged: (v) => controller.termsObs.setValue(v ?? false),
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text("${t.agree_with} ", style: AppTextStyle.s13_w500(color: colors.ink)),
                      GestureDetector(
                        onTap: () => AutoRouter.of(context).push(const Terms()),
                        child: Text(
                          t.terms_conditions,
                          style: AppTextStyle.s13_w500(color: colors.primary).copyWith(
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            decorationColor: colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          BuildRegisterBtn(controller: controller, onRegistered: onRegistered),
          const SizedBox(height: 28),
          const SocialSignInSection(signUp: true),
          const SizedBox(height: 20),
          AuthFooterLink(text: t.have_account, link: t.visLogin, onTap: onLogin),
        ],
      ),
    );
  }
}
