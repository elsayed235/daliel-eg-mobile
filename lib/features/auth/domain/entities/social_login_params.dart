class SocialLoginParams {
  String token;

  String name;

  String email;

  String deviceId;

  String deviceType;

  String projectName;

  String lang;

  SocialLoginParams({
    required this.token,
    required this.name,
    required this.email,
    required this.deviceId,
    required this.deviceType,
    required this.projectName,
    required this.lang,
  });

  Map<String, dynamic> toJson() => {
        "Token": token,
        "Name": name,
        "Email": email,
        "DeviceId": deviceId,
        "DeviceType": deviceType,
        "ProjectName": projectName,
        "Lang": lang
      };
}
