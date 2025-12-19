class NSDC {
  final String id;
  final String code;
  final String location;
  final String name;

  NSDC({
    required this.id,
    required this.code,
    required this.location,
    required this.name,
  });

  factory NSDC.fromJson(Map<String, dynamic> json) {
    return NSDC(
      id: json['id'],
      code: json['code'],
      location: json['location'],
      name: json['name'],
    );
  }
}