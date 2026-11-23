part of 'login_widgets_imports.dart';

class BuildLoginForm extends StatelessWidget {
  final LoginController loginController;

  const BuildLoginForm({super.key, required this.loginController});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Form(
      key: loginController.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FieldLabel(Translate.of(context).label_phone),
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            type: TextInputType.phone,
            action: TextInputAction.next,
            controller: loginController.phone,
            validate: (value) => value?.validatePhone(),
            hint: "01xxxxxxxxx",
            fillColor: colors.surface,
            prefixIcon: Icon(Icons.phone_iphone_rounded, color: colors.grey, size: 20),
            margin: const EdgeInsets.only(bottom: 16),
          ),
          FieldLabel(Translate.of(context).label_password),
          ObsValueConsumer(
            observable: loginController.passObs,
            builder: (context, value) => GenericTextField(
              fieldTypes: value == true ? FieldTypes.password : FieldTypes.normal,
              type: value == true ? TextInputType.visiblePassword : TextInputType.text,
              action: TextInputAction.done,
              validate: (value) => value?.validatePassword(),
              hint: Translate.of(context).label_password,
              controller: loginController.password,
              fillColor: colors.surface,
              prefixIcon: Icon(Icons.lock_outline_rounded, color: colors.grey, size: 20),
              onSubmit: () => loginController.login(context),
              suffixIcon: IconButton(
                onPressed: () {
                  loginController.passObs.setValue(!value);
                  loginController.passObs.refresh();
                },
                icon: Icon(
                  value == true ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                  color: colors.grey,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
