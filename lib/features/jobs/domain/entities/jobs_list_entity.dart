class JobsListEntity {
  final String lat;
  final String lng;
  bool refresh;
  final String title;
  final int minSalary;
  final int maxSalary;

  JobsListEntity( {required this.lat, required this.lng , this.refresh = false,required this.title,required this.minSalary, required this.maxSalary,});

  Map<String, dynamic> toMap() {
    return {
      'Lat': lat,
      'Lng': lng,
      'Title':title,
      'MaxSalary':maxSalary,
      'MinSalary':minSalary
    };
  }
}
