import 'dart:io';

class UpdateProfileParams {
  final String? lang;
  final String? phone;
  final String? userName;
  final File? imgProfile;
  final String? email;

  UpdateProfileParams(
      { this.lang,
       this.userName,
       this.phone,
       this.imgProfile,
       this.email});

  Map<String, dynamic> toJson() => {
        "userName": userName,
        "phone": phone,
        "lang": lang,
        "imgProfile": imgProfile,
        "email": email
      };
}
