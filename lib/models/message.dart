class Message {
  final String id;
  final String createdAt;
  final String fromId;
  final String fromType;
  final String text;
  final String toId;
  final String toType;

  Message({
    required this.id,
    required this.createdAt,
    required this.fromId,
    required this.fromType,
    required this.text,
    required this.toId,
    required this.toType,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      createdAt: json['created_at'],
      fromId: json['from_id'],
      fromType: json['from_type'],
      text: json['text'],
      toId: json['to_id'],
      toType: json['to_type'],
    );
  }
}