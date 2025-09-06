class Task {
  String title;
  String category;   // ✅ add category
  bool isDone;

  Task({
    required this.title,
    required this.category,
    this.isDone = false,
  });

  // Convert Task → Map
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'isDone': isDone,
    };
  }

  // Convert Map → Task
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      title: map['title'],
      category: map['category'],
      isDone: map['isDone'],
    );
  }
}
