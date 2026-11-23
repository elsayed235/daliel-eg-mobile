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
    var userImage = context.watch<UserCubit>().state.model!.imgProfile;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
        Translate.of(context).editMyProfile,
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
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics()),
        children: [
          Column(
            children: [
              ObsValueConsumer(
                observable: controller.image,
                builder: (BuildContext context, value) {
                  if (value == null && userImage == '') {
                    return GestureDetector(
                      onTap: () => controller.pickImage(context),
                      child: Container(
                        height: 70.h,
                        width: 70.h,
                        decoration: BoxDecoration(
                            color: context.colors.lightCyanTurquoise,
                            shape: BoxShape.circle),
                        child: Transform.scale(
                          scale: 0.5,
                          child: SvgPicture.asset(
                            Res.person,
                            height: 18,
                            width: 10,
                          ),
                        ),
                      ),
                    );
                  } else {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        if (value != null)
                          Container(
                            height: 80.h,
                            width: 80.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: FileImage(value),
                              ),
                            ),
                          )
                        else
                          CachedImage(
                            url: userImage,
                            height: 80.h,
                            width: 80.w,
                            fit: BoxFit.cover,
                            boxShape: BoxShape.circle,
                            haveRadius: false,
                          ),
                        PositionedDirectional(
                          bottom: 0,
                          end: 150,
                          child: GestureDetector(
                            onTap: () => controller.pickImage(context),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: context.colors.primary,
                              ),
                              padding: const EdgeInsets.all(5),
                              child: Icon(
                                Icons.edit,
                                size: 15,
                                color: context.colors.white,
                              ),
                            ),
                          ),
                        )
                      ],
                    );
                  }
                },
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Form(
            key: controller.formKey,
            child: Column(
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
              ],
            ),
          ),
          LoadingButton(
            title: Translate.of(context).saveChanges,
            onTap: () => controller.saveChanges(context),
            color: context.colors.primary,
            textColor: context.colors.white,
            btnKey: controller.btnKey,
            margin: const EdgeInsets.only(top: 40),
            fontSize: 16,
            height: 55,
          )
        ],
      ),
    );
  }
}
