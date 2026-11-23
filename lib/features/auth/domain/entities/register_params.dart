class RegisterParams {
  String? userName;
  String? email;
  String? phone;
  String? password;
  String? deviceId;
  String? deviceType;
  String? projectName;
  String? lang;

  RegisterParams({
    this.userName,
    this.email,
    this.phone,
    this.password,
    this.deviceId,
    this.deviceType,
    this.projectName,
    this.lang,
  });

  Map<String, dynamic> toJson() =>
  {
  'userName': userName,
  'email': email,
  'phone':phone,
  'password': password,
  'deviceId': deviceId,
  'deviceType': deviceType,
  'projectName': projectName,
  'lang': lang,
  };

}
