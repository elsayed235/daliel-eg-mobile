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
    super.initState();
  }

  Widget _label(BuildContext context, String text) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 8),
        child: Text(text, style: AppTextStyle.s14_w500(color: context.colors.ink)),
      );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(centerTitle: false, title: Text(t.contact)),
        body: Form(
          key: controller.formKey,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            children: [
              // Intro card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
                      child: Image.asset(Res.logo, fit: BoxFit.contain),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t.contact_intro_title, style: AppTextStyle.s16_w700(color: colors.ink)),
                          const SizedBox(height: 4),
                          Text(
                            t.contact_intro_desc,
                            style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(height: 1.5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              _label(context, t.name),
              GenericTextField(
                fillColor: colors.surface,
                controller: controller.name,
                fieldTypes: FieldTypes.normal,
                type: TextInputType.text,
                action: TextInputAction.next,
                validate: (value) => value!.validateEmpty(),
                hint: t.name,
                margin: EdgeInsets.zero,
              ),
              _label(context, t.phone),
              GenericTextField(
                fillColor: colors.surface,
                controller: controller.phone,
                fieldTypes: FieldTypes.normal,
                type: TextInputType.phone,
                action: TextInputAction.next,
                validate: (value) => value?.validatePhone(),
                hint: t.phone,
                margin: EdgeInsets.zero,
              ),
              _label(context, t.msg),
              GenericTextField(
                fillColor: colors.surface,
                controller: controller.subject,
                fieldTypes: FieldTypes.rich,
                autoValidateMode: AutovalidateMode.disabled,
                max: 6,
                type: TextInputType.multiline,
                action: TextInputAction.newline,
                validate: (value) => value?.validateEmpty(),
                hint: t.msg,
                margin: EdgeInsets.zero,
              ),
              LoadingButton(
                borderColor: colors.primary,
                title: t.send,
                onTap: () => controller.setContactUs(context),
                color: colors.primary,
                textColor: colors.white,
                btnKey: controller.btnKey,
                fontSize: 15,
                height: AppRadius.buttonHeight,
                borderRadius: AppRadius.pill,
                margin: const EdgeInsets.only(top: 22, bottom: 8),
              ),
              ContactNumbersWidget(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}
