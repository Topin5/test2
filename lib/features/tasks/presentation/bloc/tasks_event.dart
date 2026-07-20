import 'package:equatable/equatable.dart';

abstract class TasksEvent extends Equatable{
  const TasksEvent();

  @override
  List<Object?> get props =>[];
}

class GetTasksEvent extends TasksEvent{
  const GetTasksEvent();
}

class RefreshTasksEvent extends TasksEvent{
  const RefreshTasksEvent();
}

class ChangePageEvent extends TasksEvent{
  final int page;
  const ChangePageEvent(this.page);

  @override 
  List<Object?> get props => [page];
}

class TogStatusEvent extends TasksEvent{
  final int taskId;
  final bool completed;
  const TogStatusEvent({
    required this.completed,
    required this.taskId
  });

  @override
  List<Object?> get props => [taskId, completed];
}