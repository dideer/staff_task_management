class Task {
  final int id;
  final String title;
  bool isDone;
  final int userId;
  final String? ownerName;

  Task({
    required this.id,
    required this.title,
    required this.isDone,
    required this.userId,
    this.ownerName,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      isDone: json['is_done'] == 1 || json['is_done'] == true,
      userId: json['user_id'],
      ownerName: json['name'],
    );
  }
}