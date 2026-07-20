enum TasksStatus{
  completed,
  pending,
}

extension TasksStatusExtencion on TasksStatus{
  String get title{
    switch (this) {
      case TasksStatus.completed:
        return 'выполнено';
      case TasksStatus.pending:
      return 'в процесе';  
    }
  }

  bool get isCompleted => this == TasksStatus.completed;
}

extension TasksStatusMapper on bool {
  TasksStatus get toTasksStatus =>
    this ? TasksStatus.completed : TasksStatus.pending;
}