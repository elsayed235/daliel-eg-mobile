
import 'dart:io';

class LoginParams {
  final String phone;
  final String pass;
  final String? token;
  final String? deviceId;


  LoginParams({
    required this.phone,
    required this.pass,
    required this.token,
    required this.deviceId,
  });

  Map<String, dynamic> toJson() => {
        "phone": phone,
        "password": pass,
        "deviceId": token,
        "deviceType": Platform.isIOS ? "ios" : "android",
        "projectName": "مدينتك"
      };

}
