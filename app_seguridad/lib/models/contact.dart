class Contact {
  final String id;
  String name;
  String? phone;
  bool isOnline;
  DateTime createdAt;

  Contact({
    required this.id,
    required this.name,
    this.phone,
    this.isOnline = true,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Contact copyWith({
    String? id,
    String? name,
    String? phone,
    bool? isOnline,
    DateTime? createdAt,
  }) {
    return Contact(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      isOnline: isOnline ?? this.isOnline,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
