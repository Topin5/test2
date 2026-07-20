import 'package:test2/core/error/exceptions.dart';
import 'package:test2/features/tasks/data/models/taska_model.dart';

abstract class TasksLocalDatasource {
  List<TasksModel>? getChashedTasks();
  void cashTasks(List<TasksModel> tasks);
  TasksModel togTasksStatus({
    required int taskId,
    required bool completed
     }); 
}

class TasksLocalDatasourceImpl implements TasksLocalDatasource{
  List<TasksModel>? _cashedTasks;

  @override
  List<TasksModel>? getChashedTasks() => _cashedTasks;

  @override
  void cashTasks(List<TasksModel>tasks){
    _cashedTasks = tasks;
  }

  @override
  TasksModel togTasksStatus({required int taskId, required bool completed}){
    if(_cashedTasks == null) {
      throw CashException('кэш пустой');
    }
    final index = _cashedTasks!.indexWhere((task) => task.id == taskId);
    if(index == -1){
      throw CashException('задание с id $taskId не найдено');
    }
    final updatedTasks = TasksModel.fromEntity(
      _cashedTasks![index].copyWith(completed: completed)
    );
    _cashedTasks![index] = updatedTasks;
    return updatedTasks; 
  }
}