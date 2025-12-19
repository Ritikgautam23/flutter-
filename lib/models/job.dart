class Job {
  final String id;
  final String title;
  final String company;
  final String location;
  final String? salaryRange;
  final String? description;

  Job({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    this.salaryRange,
    this.description,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'],
      title: json['title'],
      company: json['company'],
      location: json['location'],
      salaryRange: json['salary_range'],
      description: json['description'],
    );
  }
}