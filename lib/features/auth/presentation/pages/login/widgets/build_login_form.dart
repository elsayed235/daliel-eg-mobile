part of 'login_widgets_imports.dart';

class BuildLoginForm extends StatelessWidget {
  final LoginController loginController;

  const BuildLoginForm({super.key, required this.loginController});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: loginController.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              Translate.of(context).label_phone,
              style: AppTextStyle.s12_w700(
                color: context.colors.black,
              ),
            ),
          ),
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            type: TextInputType.phone,
            action: TextInputAction.next,
            controller: loginController.phone,
            validate: (value) => value?.validatePhone(),
            hint: Translate.of(context).label_phone,
            margin: const EdgeInsets.only(bottom: 10),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              Translate.of(context).label_password,
              style: AppTextStyle.s12_w700(
                color: context.colors.black,
              ),
            ),
          ),
          ObsValueConsumer(
            observable: loginController.passObs,
            builder: (context, value) => GenericTextField(
              fieldTypes:
                  value == true ? FieldTypes.password : FieldTypes.normal,
              type: value == true
                  ? TextInputType.visiblePassword
                  : TextInputType.text,
              action: TextInputAction.done,
              validate: (value) => value?.validatePassword(),
              hint: Translate.of(context).label_password,
              controller: loginController.password,
              suffixIcon: InkWell(
                onTap: () {
                  loginController.passObs.setValue(!value);
                  loginController.passObs.refresh();
                },
                child: Icon(
                  value == true ? Icons.visibility_off : Icons.visibility,
                  color: context.colors.blackOpacity,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
