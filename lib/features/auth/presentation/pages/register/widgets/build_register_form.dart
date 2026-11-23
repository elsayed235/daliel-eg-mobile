part of 'register_widgets_imports.dart';

class BuildRegisterForm extends StatelessWidget {
  final RegisterController controller;

  const BuildRegisterForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics()),
        children: [
          InputHeaderWidget(title: Translate.of(context).name),
          GenericTextField(
            fillColor: context.colors.selectedCard,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.name,
            action: TextInputAction.next,
            controller: controller.name,
            validate: (value) {},
            hint: Translate.of(context).name,
            margin: const EdgeInsets.only(bottom: 10),
          ),
          InputHeaderWidget(title: Translate.of(context).mobile_number),
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            controller: controller.phoneNumber,
            type: TextInputType.phone,
            action: TextInputAction.next,
            validate: (value) => value!.validatePhone(),
            fillColor: context.colors.selectedCard,
            hint: Translate.of(context).mobile_number,
            margin: const EdgeInsets.only(bottom: 10),
          ),
          // InputHeaderWidget(title: Translate.of(context).email),
          // GenericTextField(
          //   fieldTypes: FieldTypes.normal,
          //   controller: controller.email,
          //   type: TextInputType.emailAddress,
          //   action: TextInputAction.next,
          //   validate: (value) => value!.validateEmail(),
          //   fillColor: context.colors.selectedCard,
          //   hint: Translate.of(context).email,
          //   margin: const EdgeInsets.only(bottom: 10),
          // ),
          InputHeaderWidget(title: Translate.of(context).label_password),
          ObsValueConsumer(
            observable: controller.passObs,
            builder: (context, value) => GenericTextField(
              fieldTypes:
              value == true ? FieldTypes.password : FieldTypes.normal,
              type: value == true
                  ? TextInputType.visiblePassword
                  : TextInputType.text,
              action: TextInputAction.done,
              validate: (value) => value?.validatePassword(),
              hint: Translate.of(context).label_password,
              controller: controller.password,
              fillColor: context.colors.selectedCard,
              margin: const EdgeInsets.only(bottom: 10),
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
          InputHeaderWidget(
            title: Translate.of(context).label_confirm_password,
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
              fillColor: context.colors.selectedCard,
              validate: (value) => value?.validatePassword(),
              hint: Translate.of(context).label_confirm_password,
              controller: controller.passwordConfirm,
              margin: const EdgeInsets.only(
                bottom: 40,
              ),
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
          BuildRegisterBtn(
            controller: controller,
          )
        ],
      ),
    );
  }
}
