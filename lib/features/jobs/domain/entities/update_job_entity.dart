class UpdateJobEntity {
  final String lat;
  final String lng;
  final String id;
  final String title;
  final String expireDate;
  final String description;
  final String location;
  final int salary;

  UpdateJobEntity({
    required this.lat,
    required this.lng,
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.expireDate,
    required this.salary,

  });

  Map<String, dynamic> toMap() {
    return {
      'Id': id,
      'Title': title,
      'Desc': description,
      'ExpireDate': expireDate,
      'Salary': salary,
      'Location': location,
      'Lat': lat,
      'Lng': lng,
    };
  }
}
