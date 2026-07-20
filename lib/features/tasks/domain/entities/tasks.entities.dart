class TasksEntities{
  final int userId;
  final int id;
  final String title;
  final bool completed;

  TasksEntities({
    required this.completed,
    required this.id,
    required this.title,
    required this.userId
  });

  TasksEntities copyWith({
    int? userId,
    int? id,
    String? title,
    bool? completed
  }){
    return TasksEntities(
      completed: completed ?? this.completed,
      id: id ?? this.id, 
      title: title ?? this.title, 
      userId: userId ?? this.userId);
  }
}