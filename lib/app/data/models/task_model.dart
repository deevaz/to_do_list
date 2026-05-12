class Task {
  int? id;
  String title;
  String description;
  String dueDate;
  int isImportant;
  int isCompleted;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.isImportant,
    this.isCompleted = 0,
  });

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      dueDate: map['due_date'],
      isImportant: map['is_important'],
      isCompleted: map['is_completed'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'due_date': dueDate,
      'is_important': isImportant,
      'is_completed': isCompleted,
    };
  }
}
