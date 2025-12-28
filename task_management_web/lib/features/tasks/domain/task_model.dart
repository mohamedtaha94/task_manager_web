class TaskModel {
  final String? id;
  final String title;
  final String description;
  final String status;

  TaskModel({
    this.id,
    required this.title,
    this.description = '',
    this.status = 'pending',
  });

  // Convert TaskModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'status': status,
      'created_at': DateTime.now(),
    };
  }

  // Create TaskModel from Firestore document
  factory TaskModel.fromMap(String id, Map<String, dynamic> map) {
    return TaskModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      status: map['status'] ?? 'pending',
    );
  }

  // New copyWith method
  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    String? status,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
    );
  }
}
