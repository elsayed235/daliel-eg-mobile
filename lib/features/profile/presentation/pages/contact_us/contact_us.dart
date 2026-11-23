part of 'contact_us_imports.dart';

@RoutePage(name: 'ContactUsRoute')
class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  final ContactUsController controller = ContactUsController();

  @override
  void initState() {
    controller.getSettings();
    // controller.getUserData(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          Translate.of(context).contact,
          style: AppTextStyle.s14_w600(color: context.colors.black),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BuildAppBarIcon(
          onTab: () {
            AutoRouter.of(context).pop();
          },
          icon: Icon(
            Icons.arrow_back,
            color: context.colors.white,
          ),
        ),
      ),
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 50,
                vertical: 20,
              ).r,
              child: Image.asset(
                Res.logo,
                width: 100,
                height: 100,
              ),
            ),
            GenericTextField(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ).r,
              margin: const EdgeInsets.symmetric(vertical: 10).r,
              controller: controller.name,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.text,
              action: TextInputAction.next,
              validate: (value) => value!.validateEmpty(),
              label: Translate.of(context).name,
            ),
            GenericTextField(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ).r,
              margin: const EdgeInsets.symmetric(vertical: 10).r,
              controller: controller.phone,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.phone,
              action: TextInputAction.next,
              validate: (value) => value?.validatePhone(),
              label: Translate.of(context).phone,
            ),
            GenericTextField(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 15,
              ).r,
              margin: const EdgeInsets.symmetric(vertical: 10).r,
              controller: controller.subject,
              fieldTypes: FieldTypes.rich,
              autoValidateMode: AutovalidateMode.disabled,
              max: 10,
              type: TextInputType.multiline,
              action: TextInputAction.newline,
              validate: (value) => value?.validateEmpty(),
              label: Translate.of(context).msg,
            ),
            LoadingButton(
              borderColor: context.colors.primary,
              title: Translate.of(context).send,
              onTap: () => controller.setContactUs(context),
              color: context.colors.primary,
              textColor: context.colors.white,
              btnKey: controller.btnKey,
              fontSize: 14,
              height: 40.h,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20).r,
            ),
            ContactNumbersWidget(controller: controller,),
          ],
        ),
      ),
    );
  }
}
