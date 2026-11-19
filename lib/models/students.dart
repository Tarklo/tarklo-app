class Student {
  String id;
  String name;
  String email;
  String? rollNo;
  List<String> classIds;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? isActive;

  Student({
    required this.id,
    required this.name,
    required this.email,
    this.rollNo,
    required this.classIds,
    this.createdAt,
    this.updatedAt,
    this.isActive,
  });
}
