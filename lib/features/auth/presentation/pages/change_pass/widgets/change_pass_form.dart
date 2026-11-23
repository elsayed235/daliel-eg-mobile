part of 'change_pass_w_imports.dart';

class ChangePassForm extends StatelessWidget {
  final ChangePassController controller ;
  const ChangePassForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        children: [
          Gaps.vGap20,
           InputHeaderWidget(title: Translate.of(context).old_password),
          ObsValueConsumer(
            observable: controller.oldPassObs,
            builder: (context, value) => GenericTextField(
              fieldTypes:
              value == true ? FieldTypes.password : FieldTypes.normal,
              type: value == true
                  ? TextInputType.visiblePassword
                  : TextInputType.text,
              action: TextInputAction.done,
              validate: (value) => value?.validatePassword(),
              hint: Translate.of(context).old_password,
              controller: controller.oldPass,
              suffixIcon: InkWell(
                onTap: () {
                  controller.oldPassObs.setValue(!value);
                  controller.oldPassObs.refresh();
                },
                child: Icon(
                  value == true ? Icons.visibility : Icons.visibility_off,
                  color: context.colors.blackOpacity,
                ),
              ),
            ),
          ),
          InputHeaderWidget(title: Translate.of(context).new_password),
          ObsValueConsumer(
            observable: controller.newPassObs,
            builder: (context, value) => GenericTextField(
              fieldTypes:
              value == true ? FieldTypes.password : FieldTypes.normal,
              type: value == true
                  ? TextInputType.visiblePassword
                  : TextInputType.text,
              action: TextInputAction.done,
              validate: (value) => value?.validatePassword(),
              hint: Translate.of(context).new_password,
              controller: controller.newPass,
              suffixIcon: InkWell(
                onTap: () {
                  controller.newPassObs.setValue(!value);
                  controller.newPassObs.refresh();
                },
                child: Icon(
                  value == true ? Icons.visibility : Icons.visibility_off,
                  color: context.colors.blackOpacity,
                ),
              ),
            ),
          ),
          InputHeaderWidget(title: Translate.of(context).confirm_new_password),
          ObsValueConsumer(
            observable: controller.confirmNewPassObs,
            builder: (context, value) => GenericTextField(
              fieldTypes:
              value == true ? FieldTypes.password : FieldTypes.normal,
              type: value == true
                  ? TextInputType.visiblePassword
                  : TextInputType.text,
              action: TextInputAction.done,
              validate: (value) => value?.validatePassword(),
              hint: Translate.of(context).confirm_new_password,
              controller: controller.newPassConfirm,
              suffixIcon: InkWell(
                onTap: () {
                  controller.confirmNewPassObs.setValue(!value);
                  controller.confirmNewPassObs.refresh();
                },
                child: Icon(
                  value == true ? Icons.visibility : Icons.visibility_off,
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
