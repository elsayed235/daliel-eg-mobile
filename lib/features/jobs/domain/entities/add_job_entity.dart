class AddJobsEntity {
  final String lat;
  final String lng;
  bool refresh;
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

  AddJobsEntity({
    required this.lat,
    required this.lng,
    this.refresh = false,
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
      'Lat': lat,
      'Lng': lng,
      'Title': title,
      'Desc': description,
      'ExpireDate': expireDate,
      'Location': location,
      'Salary': salary,
      // Left out when blank so an empty box does not clear a saved value.
      if ((phone ?? '').isNotEmpty) 'Phone': phone,
      if ((whatsapp ?? '').isNotEmpty) 'Whatsapp': whatsapp,
      if ((companyName ?? '').isNotEmpty) 'CompanyName': companyName,

    };
  }
}
