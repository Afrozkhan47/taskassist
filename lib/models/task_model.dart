class TaskModel {
  String? id;
  String title;
  String description;
  String date;
  String status;
  String userId;

  TaskModel({
    this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
    required this.userId,
  });

  // Convert Map to TaskModel
  factory TaskModel.fromMap(Map<String, dynamic> map, String documentId) {
    return TaskModel(
      id: documentId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      date: map['date'] ?? '',
      status: map['status'] ?? 'pending',
      userId: map['userId'] ?? '',
    );
  }

  // Convert TaskModel to Map
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'date': date,
      'status': status,
      'userId': userId,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }
}
