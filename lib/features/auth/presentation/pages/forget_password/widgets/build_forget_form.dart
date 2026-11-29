part of'forget_password_widgets_imports.dart';

class BuildForgetForm extends StatelessWidget {
  final ForgetPasswordController controller;

  const BuildForgetForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FieldLabel(Translate.of(context).label_phone),
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            type: TextInputType.phone,
            action: TextInputAction.done,
            controller: controller.phone,
            validate: (value) => value?.validatePhone(),
            hint: "01xxxxxxxxx",
            // Same field treatment as sign in / create account.
            fillColor: AuthFieldStyle.fill(context),
            enableBorderColor: Colors.transparent,
            radius: AuthFieldStyle.radius,
            contentPadding: AuthFieldStyle.padding,
            onChange: controller.onChangePhone,
            onSubmit: () => controller.forgetPass(context),
          ),
        ],
      ),
    );
  }
}
