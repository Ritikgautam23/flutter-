class Student {
  final String id;
  final String fullName;
  final String nsdcId;
  final String phoneNumber;
  final String registeredAt;

  Student({
    required this.id,
    required this.fullName,
    required this.nsdcId,
    required this.phoneNumber,
    required this.registeredAt,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      fullName: json['full_name'],
      nsdcId: json['nsdc_id'],
      phoneNumber: json['phone_number'],
      registeredAt: json['registered_at'],
    );
  }
}