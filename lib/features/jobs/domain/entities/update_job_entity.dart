class UpdateJobEntity {
  final String lat;
  final String lng;
  final String id;
  final String title;
  final String expireDate;
  final String description;
  final String location;
  final int salary;

  /// How an applicant reaches the employer. Optional, but without one the
  /// ad can be read and nothing more.
  final String? phone;
  final String? whatsapp;
  final String? companyName;

  UpdateJobEntity({
    required this.lat,
    required this.lng,
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.expireDate,
    required this.salary,
    this.phone,
    this.whatsapp,
    this.companyName,
  });

  Map<String, dynamic> toMap() {
    return {
      'Id': id,
      'Title': title,
      'Desc': description,
      'ExpireDate': expireDate,
      'Salary': salary,
      // Left out when blank so an empty box does not clear a saved value.
      if ((phone ?? '').isNotEmpty) 'Phone': phone,
      if ((whatsapp ?? '').isNotEmpty) 'Whatsapp': whatsapp,
      if ((companyName ?? '').isNotEmpty) 'CompanyName': companyName,
      'Location': location,
      'Lat': lat,
      'Lng': lng,
    };
  }
}
