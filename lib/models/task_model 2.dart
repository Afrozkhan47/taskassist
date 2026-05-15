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

  // Convert to Map for Firestore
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

  // Create TaskModel from Firestore Map
  factory TaskModel.fromMap(Map<String, dynamic> map, String id) {
    return TaskModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      date: map['date'] ?? '',
      status: map['status'] ?? 'pending',
      userId: map['userId'] ?? '',
    );
  }
}
