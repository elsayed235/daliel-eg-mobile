part of 'edit_profile_imports.dart';

@RoutePage(name: 'EditProfileRoute')
class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final EditProfileController controller = EditProfileController();

  @override
  void initState() {
    controller.initUserData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final userImage = context.watch<UserCubit>().state.model!.imgProfile;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(centerTitle: false, title: Text(t.editMyProfile)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        children: [
          // Avatar: tap anywhere on it to pick a new photo.
          Center(
            child: ObsValueConsumer<File?>(
              observable: controller.image,
              builder: (context, file) {
                const size = 96.0;
                Widget face;
                if (file != null) {
                  face = Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(fit: BoxFit.cover, image: FileImage(file)),
                    ),
                  );
                } else if (userImage.isNotEmpty) {
                  face = CachedImage(
                    url: userImage,
                    height: size,
                    width: size,
                    fit: BoxFit.cover,
                    boxShape: BoxShape.circle,
                    haveRadius: false,
                  );
                } else {
                  face = Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: AppIcon(AppIcons.person, size: 40, color: colors.primary),
                  );
                }
                return GestureDetector(
                  onTap: () => controller.pickImage(context),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      face,
                      PositionedDirectional(
                        bottom: 0,
                        end: 0,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: colors.primary,
                            border: Border.all(color: colors.background, width: 3),
                          ),
                          alignment: Alignment.center,
                          child: const AppIcon(AppIcons.camera, size: 15, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Form(
            key: controller.formKey,
            child: Column(
              children: [
                InputHeaderWidget(title: t.name),
                GenericTextField(
                  fillColor: colors.surface,
                  fieldTypes: FieldTypes.normal,
                  type: TextInputType.name,
                  action: TextInputAction.next,
                  controller: controller.name,
                  validate: (value) {},
                  hint: t.name,
                  margin: const EdgeInsets.only(bottom: 2),
                ),
                InputHeaderWidget(title: t.mobile_number),
                GenericTextField(
                  fieldTypes: FieldTypes.normal,
                  controller: controller.phoneNumber,
                  type: TextInputType.phone,
                  action: TextInputAction.next,
                  validate: (value) => value!.validatePhone(),
                  fillColor: colors.surface,
                  hint: t.mobile_number,
                  margin: const EdgeInsets.only(bottom: 2),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Password lives here now (it was in the settings sheet).
          GestureDetector(
            onTap: () => AutoRouter.of(context).push(const ChangePassRoute()),
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: 52,
              padding: const EdgeInsetsDirectional.only(start: 14, end: 12),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: colors.borderColor),
              ),
              child: Row(
                children: [
                  AppIcon(AppIcons.lock, size: 20, color: colors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(t.change_password_row, style: AppTextStyle.s14_w500(color: colors.ink)),
                  ),
                  AppIcon(AppIcons.chevronForward, size: 18, color: colors.grey),
                ],
              ),
            ),
          ),
          LoadingButton(
            title: t.saveChanges,
            onTap: () => controller.saveChanges(context),
            color: colors.primary,
            textColor: colors.white,
            btnKey: controller.btnKey,
            margin: const EdgeInsets.only(top: 28),
            fontSize: 15,
            height: 46,
            borderRadius: AppRadius.pill,
          ),
        ],
      ),
    );
  }
}
