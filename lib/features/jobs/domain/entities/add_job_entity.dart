class AddJobsEntity {
  final String lat;
  final String lng;
  bool refresh;
  final String title;
  final String expireDate;
  final String description;
  final String location;
  final int salary;

  AddJobsEntity({
    required this.lat,
    required this.lng,
    this.refresh = false,
    required this.title,
    required this.description,
    required this.location,
    required this.expireDate,
    required this.salary,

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

    };
  }
}
