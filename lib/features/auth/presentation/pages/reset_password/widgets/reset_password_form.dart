part of 'reset_password_widgets_imports.dart';

class ResetPasswordForm extends StatelessWidget {
  final ResetPasswordController controller;

  const ResetPasswordForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        children: [
          ObsValueConsumer(
            observable: controller.passObs,
            builder: (context, value) => GenericTextField(
              fieldTypes:
              value == true ? FieldTypes.password : FieldTypes.normal,
              type: value == true
                  ? TextInputType.visiblePassword
                  : TextInputType.text,
              action: TextInputAction.next,
              validate: (value) => value?.validatePassword(),
              hint: Translate.of(context).new_password,
              controller: controller.password,
              suffixIcon: InkWell(
                onTap: () {
                  controller.passObs.setValue(!value);
                  controller.passObs.refresh();
                },
                child: Icon(
                  value == true ? Icons.visibility_off : Icons.visibility,
                  color: context.colors.blackOpacity,
                ),
              ),
            ),
          ),
          ObsValueConsumer(
            observable: controller.confirmPassObs,
            builder: (context, value) => GenericTextField(
              fieldTypes:
              value == true ? FieldTypes.password : FieldTypes.normal,
              type: value == true
                  ? TextInputType.visiblePassword
                  : TextInputType.text,
              action: TextInputAction.done,
              validate: (value) => value?.validatePassword(),
              hint: Translate.of(context).repeatNewPass,
              controller: controller.confirmPassword,
              margin: const EdgeInsets.only(top: 20),
              suffixIcon: InkWell(
                onTap: () {
                  controller.confirmPassObs.setValue(!value);
                  controller.confirmPassObs.refresh();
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
